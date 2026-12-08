# Storage and keys

Everything lives under `~/Library/Application Support/AGENTGATE`:

| Path             | Contents                                                  | Owner             |
| ---------------- | --------------------------------------------------------- | ----------------- |
| `models/<id>/`   | GGUF file and `manifest.json` (quant, SHA-256, readiness) | `ModelStore`      |
| `workspace.json` | Projects, sessions, goals                                 | `WorkspaceStore`  |
| `runs/`          | Install run records, for resume                           | `InstallRunStore` |
| `engines/`       | PIDs of running servers, for crash cleanup                | `LlamaRuntime`    |
| `agents.json`    | Agent profiles                                            | `AgentStore`      |

Provider and agent keys are entered in a secure field and stored in the macOS Keychain, never in a file.

**Source:** [AppPaths.swift](../../mac/Sources/AgentGateCore/AppPaths.swift), [ModelStore.swift](../../mac/Sources/AgentGateCore/ModelStore.swift), [WorkspaceStore.swift](../../mac/Sources/AgentGateCore/WorkspaceStore.swift), [InstallRun.swift](../../mac/Sources/AgentGateCore/InstallRun.swift), [Keychain.swift](../../mac/Sources/AgentGateCore/Keychain.swift)
