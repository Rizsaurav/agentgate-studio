# Engine and harness

Two local servers, both started and stopped by the app:

| Process                           | Role                                                                                      | Talks to    |
| --------------------------------- | ----------------------------------------------------------------------------------------- | ----------- |
| `llama-server` (llama.cpp b11765) | Engine: loads the GGUF, all layers on the GPU (`-ngl 999`), serves `/v1/chat/completions` | Harness     |
| `opencode serve` (1.19.5)         | Harness: runs the agent loop in the project folder, inside the sandbox                    | App, engine |

- Both listen on loopback, on OS-assigned ports, with a new secret per launch.
- The app writes OpenCode's config to point at the engine, sends prompts and permission replies over HTTP, and reads steps from a server-sent event stream.
- Ready means `/health` passes. Stop is SIGTERM, then SIGKILL. Recorded PIDs let the next launch clean up after a crash.
- The model is loaded only while a model is selected; quitting the app frees it. The file stays on disk.

**Source:** [LlamaRuntime.swift](../../mac/Sources/AgentGateCore/LlamaRuntime.swift), [OpenCode.swift](../../mac/Sources/AgentGateCore/OpenCode.swift), [ChatClient.swift](../../mac/Sources/AgentGateCore/ChatClient.swift), [AgentGateStudioApp.swift](../../mac/Sources/AgentGateStudio/AgentGateStudioApp.swift)
