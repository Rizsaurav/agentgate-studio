# Tool-call checks and sandbox

Two layers, so one failing does not expose the machine.

App rules:

- `ToolCallCheck` validates every permission request from the harness before the user sees it.
- `ToolPolicy` splits shell commands safely (quotes included), refuses rule-breaking commands and paths, and flags tool output that reads like instructions (prompt injection).
- Writes, deletions, installs, network use and shell commands wait for the user. Refusals go to the `SecurityLog`.

OS sandbox:

- The harness runs under `sandbox-exec` with a Seatbelt profile.
- Writes allowed only in the project and temp folders.
- Reads of `.ssh`, `.gnupg`, `.aws`, `.kube`, `.docker`, `Library/Keychains`, `.config/gh`, `.netrc` are denied.

**Source:** [ToolCalls.swift](../../mac/Sources/AgentGateCore/ToolCalls.swift), [ToolPolicy.swift](../../mac/Sources/AgentGateCore/ToolPolicy.swift), [Permissions.swift](../../mac/Sources/AgentGateCore/Permissions.swift), [AgentSandbox.swift](../../mac/Sources/AgentGateCore/AgentSandbox.swift)
