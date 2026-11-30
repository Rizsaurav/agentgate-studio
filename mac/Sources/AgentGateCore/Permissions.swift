import Foundation

/// What an agent action would do, in the terms the user approves.
public enum ActionKind: String, Codable, Sendable, CaseIterable {
  case read, write, delete, install, network, shell
}

/// One thing the agent asks to do: the engine's tool name and its command or comma-separated paths.
public struct ActionRequest: Sendable, Equatable {
  public var tool: String
  public var detail: String

  public init(tool: String, detail: String) {
    self.tool = tool
    self.detail = detail
  }
}

/// What a request does, how to say it, and what an approval for it covers.
public struct Classification: Sendable, Equatable {
  public var kinds: Set<ActionKind>
  /// Deletes, force pushes and history rewrites: these ask every time, whatever was approved before.
  public var destructive: Bool
  /// One or two plain sentences for the approval prompt.
  public var summary: String
  /// What "for this session", "always" and "never" apply to. Same key, same kind of action.
  public var key: String
}

/// Sorts agent actions into reads, writes, deletes, installs, network use and shell commands.
public enum PermissionClassifier {
  static let readTools: Set<String> = ["read", "list", "glob", "grep", "ls", "lsp", "todoread"]
  static let writeTools: Set<String> = ["edit", "write", "patch", "multiedit", "todowrite"]

  static let deletePrograms: Set<String> = ["rm", "rmdir", "unlink", "shred", "trash", "srm"]
  static let writePrograms: Set<String> = ["touch", "mkdir", "cp", "mv", "tee", "ln", "install", "chmod", "truncate"]
  static let networkPrograms: Set<String> = [
    "curl", "wget", "http", "https", "ping", "dig", "nslookup", "host", "gh", "scp", "rsync", "ssh",
  ]
  /// Package managers and the subcommands that fetch from the network and change the project.
  static let installCommands: [String: Set<String>] = [
    "npm": ["install", "i", "ci", "add", "update", "upgrade", "exec", "x"],
    "npx": ["*"], "pnpm": ["install", "i", "add", "update", "up", "dlx"], "pnpx": ["*"],
    "yarn": ["install", "add", "upgrade", "up", "dlx", ""], "bun": ["install", "i", "add", "update", "x"], "bunx": ["*"],
    "pip": ["install", "download"], "pip3": ["install", "download"], "uv": ["add", "sync", "pip", "tool", "run"],
    "uvx": ["*"], "poetry": ["install", "add", "update"], "pipx": ["install", "run"],
    "brew": ["install", "upgrade", "reinstall", "tap", "update"], "gem": ["install", "update"],
    "bundle": ["install", "update", "add"], "cargo": ["install", "add", "update", "fetch"],
    "go": ["get", "install"], "composer": ["install", "require", "update"], "pod": ["install", "update"],
    "swift": ["package"],
  ]
  static let gitNetwork: Set<String> = ["clone", "fetch", "pull", "push", "ls-remote", "submodule"]
  static let gitWrite: Set<String> = [
    "add", "commit", "checkout", "switch", "merge", "rebase", "stash", "reset", "restore", "apply", "am",
    "cherry-pick", "revert", "tag", "branch", "mv", "init", "pull", "clone",
  ]

  public static func classify(_ request: ActionRequest) -> Classification {
    let tool = request.tool.lowercased()
    if readTools.contains(tool) {
      return Classification(
        kinds: [.read], destructive: false, summary: "Read \(short(request.detail)) in the project.", key: "read")
    }
    if writeTools.contains(tool) {
      let files = request.detail.components(separatedBy: ", ").filter { !$0.isEmpty }
      let what = files.count == 1 ? short(files[0]) : "\(files.count) files"
      return Classification(
        kinds: [.write], destructive: false, summary: "Change \(what) in the project.", key: "write:project")
    }
    if tool == "webfetch" || tool == "websearch" {
      return Classification(
        kinds: [.network], destructive: false, summary: "Fetch \(short(request.detail)) from the internet.",
        key: "network:\(tool)")
    }
    if tool == "bash" { return classifyCommand(request.detail) }
    // An unknown tool is treated as the most powerful kind: it asks, and approvals are kept separate.
    return Classification(
      kinds: [.shell], destructive: false, summary: "Use the tool \(short(tool)): \(short(request.detail)).",
      key: "tool:\(tool)")
  }

  static func classifyCommand(_ command: String) -> Classification {
    var kinds: Set<ActionKind> = [.shell]
    var destructive = false
    var programs: [String] = []
    let segments = ToolPolicy.split(command) ?? [command.split(separator: " ").map(String.init)]
    for words in segments {
      guard let first = words.first else { continue }
      let name = (first as NSString).lastPathComponent
      let args = Array(words.dropFirst())
      // "2>&1" splits into a word "1": a file descriptor, not a program.
      if name.allSatisfy(\.isNumber) { continue }
      if !programs.contains(name) { programs.append(name) }
      let sub = args.first(where: { !$0.hasPrefix("-") }) ?? ""
      if deletePrograms.contains(name) {
        kinds.insert(.delete)
        destructive = true
      }
      if writePrograms.contains(name) { kinds.insert(.write) }
      if name == "sed" && args.contains(where: { $0 == "-i" || $0.hasPrefix("-i") }) { kinds.insert(.write) }
      if networkPrograms.contains(name) { kinds.insert(.network) }
      if let subs = installCommands[name], subs.contains("*") || subs.contains(sub) {
        kinds.formUnion([.install, .network, .write])
      }
      if name == "find" && args.contains(where: { $0 == "-delete" || $0 == "-exec" || $0 == "-execdir" }) {
        kinds.insert(.delete)
        destructive = true
      }
      if name == "git" {
        if gitNetwork.contains(sub) { kinds.insert(.network) }
        if gitWrite.contains(sub) { kinds.insert(.write) }
        if isDestructiveGit(sub: sub, args: args) {
          kinds.insert(.delete)
          destructive = true
        }
      }
    }
    // A redirect into a file writes (or overwrites) it; "2>&1" and "> /dev/null" do not.
    let redirects = command.replacingOccurrences(
      of: #"[0-9]*>{1,2}\s*(/dev/null|&[0-9-])"#, with: "", options: .regularExpression)
    if redirects.range(of: #">{1,2}\s*[^\s]"#, options: .regularExpression) != nil {
      kinds.insert(.write)
    }
    var effects: [String] = []
    if kinds.contains(.delete) { effects.append("deletes files or history") }
    if kinds.contains(.install) { effects.append("installs packages") }
    if kinds.contains(.network) && !kinds.contains(.install) { effects.append("uses the internet") }
    if kinds.contains(.write) && !kinds.contains(.delete) && !kinds.contains(.install) {
      effects.append("changes files")
    }
    var summary = "Run “\(short(command, limit: 160))” in the project."
    if !effects.isEmpty { summary += " It \(join(effects))." }
    if destructive { summary += " This cannot be undone." }
    let key = "shell:" + programs.sorted().joined(separator: "+")
    return Classification(kinds: kinds, destructive: destructive, summary: summary, key: key)
  }

  static func isDestructiveGit(sub: String, args: [String]) -> Bool {
    switch sub {
    case "push":
      return args.contains(where: { $0 == "-f" || $0.hasPrefix("--force") || $0 == "--delete" || $0 == "-d" || $0.hasPrefix("+") || $0.hasPrefix(":") })
    case "reset": return args.contains("--hard")
    case "clean": return args.contains(where: { $0.hasPrefix("-") && $0.contains("f") })
    case "branch": return args.contains(where: { $0 == "-D" || $0 == "--delete" || $0 == "-d" })
    case "checkout", "restore": return args.contains("--") || args.contains(".") || args.contains("--staged")
    case "rm", "filter-branch", "filter-repo": return true
    case "stash": return args.contains("drop") || args.contains("clear")
    case "rebase": return args.contains("-i") || args.contains("--interactive") || args.contains("--onto")
    default: return false
    }
  }

  static func short(_ text: String, limit: Int = 80) -> String {
    let flat = text.replacingOccurrences(of: "\n", with: " ")
    return flat.count > limit ? String(flat.prefix(limit - 1)) + "…" : flat
  }

  static func join(_ parts: [String]) -> String {
    parts.count <= 1 ? parts.joined() : parts.dropLast().joined(separator: ", ") + " and " + parts.last!
  }
}
