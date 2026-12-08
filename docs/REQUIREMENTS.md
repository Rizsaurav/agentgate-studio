# Requirements

Requirements for the AGENTGATE Studio Mac app. Each one lists where it is implemented and how it is verified: by automated tests in `mac/Tests/AgentGateCoreTests`, and by a manual acceptance test (AT-1 to AT-7) run in the built app.

## Functional requirements

| ID   | Requirement                                                                                               | Implemented in                             | Verified by                                                                           |
| ---- | --------------------------------------------------------------------------------------------------------- | ------------------------------------------ | ------------------------------------------------------------------------------------- |
| FR-1 | Detect the Mac's chip, memory, GPU working-set limit and free disk.                                       | `HardwareProbe`, `MemoryBudget`            | `HardwareProbeTests`, `MemoryBudgetTests`; AT-1                                       |
| FR-2 | Recommend one model per tier (Fast, Balanced, Smart) that fits the memory budget.                         | `ModelPlanner`, `Catalog`                  | `PlannerTests`, `TierTests`; AT-1                                                     |
| FR-3 | Install a model in observable steps and resume an interrupted install.                                    | `InstallPipeline`, `RepairRunner`          | `InstallRunTests`, `InstallMatrixTests`, `RepairTests`; AT-2                          |
| FR-4 | Verify every download by size and SHA-256 before it is used.                                              | `Downloader`, `ModelVerifier`              | `DownloaderTests`, `FileIntegrityTests`; AT-2                                         |
| FR-5 | Run a coding agent in a chosen project folder and stream each step.                                       | `AgentServer`, `AgentClient`, `Transcript` | `AgentTests`, `TranscriptTests`; AT-3, AT-5                                           |
| FR-6 | Check every tool call; ask before writes, deletions, installs, network use and shell commands.            | `ToolCallCheck`, `ToolPolicy`              | `ToolCallsTests`, `ToolPolicyTests`, `PermissionsTests`, `RiskTiersTests`; AT-4, AT-5 |
| FR-7 | Work toward a goal over several rounds and stop on completion, a blocker, no progress or the round limit. | `Goal`                                     | `GoalTests`; AT-6                                                                     |

## Non-functional requirements

| ID    | Category    | Requirement                                                                                              | Verified by                                                    |
| ----- | ----------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| NFR-1 | Portability | Runs on any Apple Silicon Mac with macOS 14 or later; every machine value is measured at run time.       | `HardwareProbeTests`, `MemoryBudgetTests`                      |
| NFR-2 | Security    | The agent is confined to the project by app rules and a macOS sandbox; secrets are kept in the Keychain. | `AgentSandboxTests`, `ToolPolicyTests`, `ProvidersTests`; AT-7 |
| NFR-3 | Reliability | Retries are bounded (3 download attempts, 8 repair operations) and every wait has a timeout.             | `DownloaderTests`, `RepairTests`, `InstallMatrixTests`         |
| NFR-4 | Performance | First answer within 5 s on a 4B model (measured: 4.5 s on Apple M5, 32K context).                        | Measurement in the [README](../README.md#performance)          |

## Out of scope

- Intel Macs (the bundled engine and harness are arm64 only).
- Training or fine-tuning models.
- Running the agent outside the chosen project folder.
