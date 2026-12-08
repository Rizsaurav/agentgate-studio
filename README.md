<div align="center">

# AGENTGATE Studio

### A private, sandboxed coding agent that runs entirely on your Mac.

**Developed for CS 4398, Software Engineering Project.**

Select a model, install it in one click, open a project, and work with an agent whose every command and edit is checked before it runs.

[![CI](https://github.com/Rizsaurav/agentgate-studio/actions/workflows/verify.yml/badge.svg)](https://github.com/Rizsaurav/agentgate-studio/actions/workflows/verify.yml)
[![E2E](https://github.com/Rizsaurav/agentgate-studio/actions/workflows/e2e.yml/badge.svg)](https://github.com/Rizsaurav/agentgate-studio/actions/workflows/e2e.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![macOS 14+](https://img.shields.io/badge/macOS-14%2B-000000?logo=apple&logoColor=white)
![Apple Silicon](https://img.shields.io/badge/Apple%20Silicon-native-1D4ED8)
![llama.cpp](https://img.shields.io/badge/engine-llama.cpp%20b11765-374151)
![Tests](https://img.shields.io/badge/Swift%20tests-212-2EA44F)

[Overview](#overview) · [Capabilities](#capabilities) · [Quick start](#quick-start) · [Architecture](#architecture) · [Security model](#security-model) · [Performance](#performance) · [Documentation](#documentation) · [Team](#team)

<br>

<img src="docs/images/agent-run.gif" alt="The agent finds a bug in cart.py, asks before editing, recovers from a failed command and proves the fix with the tests" width="900">

<sub>Unedited recording, sped up. Qwen3 4B on a MacBook Air (Apple M5, 24 GB) reads the code, asks before editing, recovers when <code>python</code> is missing, and verifies the fix with the project's tests. 44 seconds end to end; no data left the machine.</sub>

</div>

---

## Overview

Coding agents raise two problems that most tools leave to the user.

**Privacy and control.** Cloud agents send source code to third-party servers, and local agents typically give a language model a shell with the user's full permissions.

**Setup cost.** Running a model locally means choosing a model that fits the hardware, a quantization, a context length and an inference engine, then diagnosing failures such as out-of-memory errors.

AGENTGATE Studio addresses both in a single native application:

- **Local models install like an application.** The app measures the Mac's memory and GPU limits, selects the quantization and context that fit, downloads with resume and SHA-256 verification, loads the model, and confirms it can answer and call tools before marking it ready.
- **The agent operates inside fixed boundaries.** It runs in a macOS Seatbelt sandbox, every tool call is checked by deterministic rules before the user is asked, and every command, output, edit and refusal is visible in the conversation.

> **Design principle.** Fixed, tested code decides everything that can affect the machine. Language models act only within limits that code sets, and the user approves anything with risk.

## Capabilities

| Capability                             | Description                                                                                                                                                                                                             |
| -------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **One-click local models**             | A deterministic planner sizes each model to the Mac. An eight-step install (Hardware, Compatibility, Quantization, Download, Configure, Load, Test, Ready) is visible as it runs and resumes after a quit or crash.     |
| **Self-repairing installs**            | When a step fails, a supervising agent may propose fixes, restricted to a closed set of repair operations. Each proposal is validated, risky operations require approval, and every action is recorded in an audit log. |
| **Four-layer gate on every tool call** | Call validation, policy rules, user approval and the OS sandbox. A refused call returns its reason to the model, which corrects itself rather than stopping.                                                            |
| **Transparent agent orchestration**    | The app supervises the model engine and the agent harness, and renders the harness's event stream as a live transcript: reasoning, commands, output, diffs, approvals and refusals, in order.                           |
| **Goals worked in rounds**             | "Optimize this repo", or any objective, runs as a series of verified rounds with hard stop conditions: a round cap, three rounds without change, or a failed round.                                                     |
| **Integrated CI/CD**                   | GitHub Actions runs, jobs and steps are read live through `gh`, with failure excerpts and a direct path to "Fix with agent".                                                                                            |
| **Fast on a laptop**                   | A lean harness configuration reduced the initial prompt from 14.6K to 3.7K tokens: first answer in **4.5 s instead of 27.5 s** on a 4B model.                                                                           |

## Screenshots

<table>
<tr>
<td width="50%"><img src="docs/images/models.png" alt="Models page with a system check and Fast, Balanced and Smart picks for this Mac"><br><sub><b>Models sized to the machine.</b> A system check, then Fast, Balanced and Smart recommendations with quantization, context and size already chosen.</sub></td>
<td width="50%"><img src="docs/images/agent-approval.png" alt="The agent asks before editing cart.py, inline in the conversation"><br><sub><b>Approval in context.</b> The question appears on the step it concerns. Nothing runs until the user answers.</sub></td>
</tr>
<tr>
<td width="50%"><img src="docs/images/agent-self-correct.png" alt="An edit shown as a diff, then a failed command with exit code 127"><br><sub><b>Every step as it happened.</b> An edit shown as a diff, then a command that failed with exit code 127; the model reads the error and retries with <code>python3</code>.</sub></td>
<td width="50%"><img src="docs/images/security.png" alt="Security page with the rule self-test and the agent activity log"><br><sub><b>Verifiable rules.</b> A 28-case self-test of the policy rules, and a log of every agent request with its verdict.</sub></td>
</tr>
<tr>
<td width="50%"><img src="docs/images/repo-overview.png" alt="Project page with the repository overview"><br><sub><b>Repository overview.</b> Languages, size, uncommitted files, the detected test command and a single entry point for optimization.</sub></td>
<td width="50%"><img src="docs/images/goal-complete.png" alt="A completed goal at round 3 of 8 with the agent's summary"><br><sub><b>Goal progress.</b> A round track, the current phase, rounds used and the agent's own summary.</sub></td>
</tr>
</table>

## Quick start

### Native Mac app

**Requirements:** Apple Silicon Mac, macOS 14 or later, Swift 6 toolchain (Xcode 16 or later).

```sh
git clone https://github.com/Rizsaurav/agentgate-studio
cd agentgate-studio/mac
./scripts/build_app.sh               # fetches pinned, checksum-verified llama.cpp and OpenCode, then builds
open "dist/AGENTGATE Studio.app"
```

Within the app:

1. **Models.** Select Install on the recommendation for this Mac and follow the eight steps. The model is tested before it is offered.
2. **Workspace.** Open a project folder; a git repository works best.
3. **Ask.** For example: _"The tests fail. Find the bug, fix it, and run the tests."_ Approve or deny each command and edit as it arrives.

The build is ad-hoc signed for local use; on first launch, right-click the app and choose **Open**.

### Companion web app

A cross-platform web app with agent sessions on Ollama or cloud models, grounded retrieval over project documents, an LLM Guard prompt-injection scanner that fails closed, and Promptfoo security evaluations.

```sh
./start          # installs dependencies, sets up Ollama and the scanner (asks first), then starts
```

Docker and source instructions are in [docs/WEB_APP.md](docs/WEB_APP.md).

## Architecture

The application is the orchestrator. It owns the model engine and the agent harness as child processes, communicates with both over loopback HTTP using a fresh secret per launch, and decides every tool call itself.

```mermaid
flowchart LR
  subgraph App["AGENTGATE Studio (SwiftUI)"]
    direction TB
    V["Views<br/>Session, Models, Security, CI/CD"]
    C["AppModel<br/>controller, @Observable"]
    G["Gate<br/>ToolCallCheck, ToolPolicy"]
    T["Transcript<br/>event stream to visible steps"]
    V <--> C
    C --> G
    C --> T
  end

  subgraph Sandbox["macOS sandbox (sandbox-exec)"]
    H["OpenCode harness<br/>127.0.0.1, password per launch"]
    S["Shell, tests, edits<br/>writes: project, agent state, temp"]
    H --> S
  end

  E["llama-server (llama.cpp)<br/>127.0.0.1, API key per launch<br/>Metal, flash attention, q8_0 KV cache"]
  P[("Project folder")]
  K[("Keychain")]
  HF(["Hugging Face<br/>model downloads only"])

  C -- "start, prompt, answer questions" --> H
  H -- "events: steps, output, permission.asked" --> C
  H -- "OpenAI-compatible chat" --> E
  C -- "plan, download, load, verify" --> E
  S --> P
  C -.->|keys, never shown or logged| K
  C -.->|resumable, SHA-256 verified| HF
```

### Model-View-Controller

`AgentGateCore` is the Model: a library with no UI imports, in which every rule and algorithm is a plain value type tested directly. The `AgentGateStudio` target holds the SwiftUI Views and two observable Controllers, `AppModel` and `CIModel`.

```mermaid
classDiagram
  direction LR
  class AppModel {
    <<Controller>>
    +Route route
    +Transcript transcript
    +send(text, session)
    +answerPermission(allow)
    +requestInstall(model)
  }
  class CIModel {
    <<Controller>>
    +WorkflowRun[] runs
    +refresh()
  }
  class SessionPage { <<View>> }
  class ModelsPage { <<View>> }
  class SecurityPage { <<View>> }
  class CIPanel { <<View>> }
  class ModelPlanner {
    <<Model>>
    +plan(model, profile, limits) Compatibility
  }
  class RepairRunner {
    <<Model>>
    +install(model)
  }
  class InstallPipeline {
    <<Model>>
    +install(model, limits) LlamaRuntime
  }
  class AgentServer {
    <<Model>>
    +start(folder, engine)
  }
  class ToolPolicy {
    <<Model>>
    +evaluate(tool, detail, folder) Verdict
  }
  class Goal {
    <<Model>>
    +startRound() String
    +finishRound(answer, edits)
  }

  SessionPage --> AppModel
  ModelsPage --> AppModel
  SecurityPage --> AppModel
  CIPanel --> CIModel
  AppModel --> ModelPlanner
  AppModel --> RepairRunner
  RepairRunner --> InstallPipeline
  AppModel --> AgentServer
  AppModel --> ToolPolicy
  AppModel --> Goal
```

### One tool call, end to end

```mermaid
sequenceDiagram
  autonumber
  participant M as Local model
  participant H as Harness (sandboxed)
  participant A as AppModel
  participant U as User
  M->>H: tool call: edit cart.py
  H->>A: permission.asked (tool, path, callID)
  A->>A: ToolCallCheck: inside the project? valid arguments? known tool?
  A->>A: ToolPolicy: escalation, disk tools, uploads, secrets, outside paths
  alt a rule blocks it
    A-->>H: deny, with a reason written for the model
  else a read that passed the checks
    A-->>H: allow without prompting
  else a command or an edit
    A->>U: the question, on the step it concerns
    U->>A: Allow once
    A-->>H: allow
    H->>H: runs it inside the OS sandbox
  end
  H-->>A: live output, exit code, diff
  A-->>U: the step updates in place
```

### Fitting a model to the machine

The planner is a pure function, `plan(model, for: profile) -> Compatibility`: the same catalog entry and the same Mac always produce the same plan, so it is unit-tested without a GPU.

1. **Budget.** `min(RAM - system reserve, GPU working-set limit) - harness reserve`. The system reserve scales with the machine; a 24 GB M5 receives 16.3 GB for a model.
2. **Memory per candidate.** `weights + KV cache + overhead`, where the KV cache is `2 x layers x kv_heads x head_dim x context x bytes per element`.
3. **Selection.** The highest-quality quantization that fits at a 16K context is chosen (8K if none fits), and the context grows to 32K when memory allows. Each plan states its reason in plain language.

### State machines

<table>
<tr>
<td width="50%">

**Model install**

```mermaid
stateDiagram-v2
  [*] --> Hardware
  Hardware --> Compatibility
  Compatibility --> Quantization
  Quantization --> Download
  Download --> Configure
  Configure --> Load
  Load --> Test
  Test --> Ready
  Ready --> [*]
  Download --> Failed: stall, checksum, disk
  Load --> Failed: out of memory
  Test --> Failed: no reply or tool call
  Failed --> Repairing: allowed operation
  Repairing --> Quantization: lower quant or context
  Repairing --> Download: mirror, free disk
  Failed --> [*]: nothing safe to try
```

</td>
<td width="50%">

**Goal rounds**

```mermaid
stateDiagram-v2
  [*] --> Active: Optimize, or Goal
  Active --> Active: GOAL CONTINUE, rounds left
  Active --> Complete: GOAL COMPLETE
  Active --> Blocked: GOAL BLOCKED
  Active --> Blocked: 3 rounds without change
  Active --> Blocked: round failed or cap reached
  Active --> Paused: Pause or Stop
  Paused --> Active: Resume
  Blocked --> Active: add rounds
  Complete --> [*]
```

</td>
</tr>
</table>

## Security model

No single layer is trusted alone; each catches what the others cannot see.

| Layer                                    | Scope              | What it prevents                                                                                                                                                     |
| ---------------------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1. Call validation** (`ToolCallCheck`) | Every call         | Unknown tools, malformed or oversized arguments, NUL bytes, and paths or globs that leave the project.                                                               |
| **2. Policy rules** (`ToolPolicy`)       | Commands and edits | Privilege escalation, disk and process tools, remote shells, `eval`-style execution, uploads, secrets such as `.ssh`, `.aws` and `.pem`, writes outside the project. |
| **3. User approval**                     | Commands and edits | Each command and edit waits for an explicit answer on its own step, and an edit is checked again at the moment of approval.                                          |
| **4. OS sandbox** (`AgentSandbox`)       | Kernel             | Every process the harness starts may write only to the project, its own state and temporary folders, and cannot read credential folders.                             |
| **Prompt-injection stop**                | Tool output        | A tool result that reads as instructions to the model stops the turn and explains why.                                                                               |

Every decision is written to a private, redacted security log. These controls reduce risk; they do not guarantee protection against every attack.

**Data that leaves the Mac.** By default, only model downloads. Everything else is enabled or approved by the user.

| Action                                   | Data sent                                                                                 | Destination                                 |
| ---------------------------------------- | ----------------------------------------------------------------------------------------- | ------------------------------------------- |
| Install a model                          | A request for the model file                                                              | Hugging Face                                |
| Chat with the agent                      | None from the app; approved commands may use the network, and uploads are blocked by rule | Whatever an approved command contacts       |
| Enable the supervising agent             | A failure report with keys and private paths removed, plus any web searches it performs   | The chosen provider (OpenRouter by default) |
| Allow a repair to switch download source | A request for the model file                                                              | hf-mirror.com                               |
| Open a project's CI/CD tab               | Requests for that repository's workflow runs, using the local `gh` login                  | GitHub                                      |

Provider keys are stored in the macOS Keychain and are never displayed again or logged.

## Performance

Measured on a MacBook Air (Apple M5, 24 GB) with Qwen3 4B Instruct, Q8_0, 32K context.

| Metric                                             |        Before |            After |
| -------------------------------------------------- | ------------: | ---------------: |
| Prompt read before the first answer                | 14,634 tokens | **3,735 tokens** |
| Time to first token                                |        27.5 s |        **4.5 s** |
| Recorded bug-fix task (5 steps, 1 self-correction) |               |       **43.9 s** |

The gains come from a lean agent prompt in place of about 11K tokens of unused harness tooling, no background language servers or per-step snapshots, and an engine tuned for a single user: full Metal offload, flash attention, a q8_0 KV cache and one slot so the prompt prefix stays cached within a turn.

## Quality

- **212 Swift tests in 38 suites** covering the planner, goal rounds, repository scan, downloads (resume, stalls, checksums), the install failure matrix, repair policy, every gate rule, the sandbox profile and the transcript.
- **Fault injection.** A purpose-built HTTP server cuts, stalls and corrupts downloads on purpose; the [install test matrix](docs/INSTALL_TEST_MATRIX.md) maps every failure to its test.
- **Recorded fixtures.** Transcript tests replay real harness event streams, so a harness update that changes its events fails a test rather than the app.
- **Continuous integration** on every pull request: the Mac build and tests on macOS, web app type checking, linting, unit tests and production build, security evaluations, a Docker smoke test and browser end-to-end tests.
- **Pinned dependencies.** llama.cpp `b11765` and OpenCode `v1.19.5` are fetched by tag and verified against SHA-256 before use.

## Repository layout

```text
mac/                       Native Mac app
  Sources/AgentGateCore/     Model: planner, installer, repair, engine, harness, gate, goals
  Sources/AgentGateStudio/   Views and controllers (SwiftUI)
  Tests/AgentGateCoreTests/  Swift Testing suites and recorded harness fixtures
  scripts/                   build_app.sh, pinned runtime fetchers, catalog builder
apps/web/                  Web app (Next.js)
packages/controller/       Web app controller: runs, documents, retrieval, protection pipeline, SQLite
scanner/                   LLM Guard prompt-injection scanner (Python)
evals/                     Promptfoo security evaluations
desktop/                   Electron shell for the web app
docs/                      Status, project phases, topic guides, web app guide
AGENTS.md                  Project context and engineering rules
```

## Documentation

| Topic                     | Link                                                                                                                                                                                                                                                                                                            |
| ------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Project context and rules | [AGENTS.md](AGENTS.md)                                                                                                                                                                                                                                                                                          |
| Current status            | [docs/status.md](docs/status.md)                                                                                                                                                                                                                                                                                |
| Development phases        | [docs/phases](docs/phases/README.md)                                                                                                                                                                                                                                                                            |
| Requirements              | [docs/REQUIREMENTS.md](docs/REQUIREMENTS.md)                                                                                                                                                                                                                                                                    |
| Mac app internals         | [Layout](docs/mac/layout.md) · [Planning](docs/mac/planning.md) · [Install](docs/mac/install.md) · [Repair](docs/mac/repair.md) · [Engine](docs/mac/engine.md) · [Safety](docs/mac/safety.md) · [Goals](docs/mac/goals.md) · [CI](docs/mac/ci.md) · [Storage](docs/mac/storage.md) · [Build](docs/mac/build.md) |
| Web app                   | [Guide](docs/WEB_APP.md) · [Architecture](docs/ARCHITECTURE.md) · [Performance](docs/PERFORMANCE.md)                                                                                                                                                                                                            |
| Contributing              | [CONTRIBUTING.md](CONTRIBUTING.md) · [Process](docs/PROCESS.md)                                                                                                                                                                                                                                                 |

## Roadmap

- [x] Local models sized per Mac, with a visible, resumable, self-repairing install
- [x] Sandboxed agent with a four-layer gate and every step visible in the conversation
- [x] Lean harness: first answer in 4.5 s on a 4B model
- [x] Goals: optimize a repository in rounds, with a repository overview on every project
- [ ] Instant first answer: load the model at launch and keep the prompt cache on disk
- [ ] Speculative decoding with a small draft model
- [ ] A native Swift agent loop in place of the bundled harness
- [ ] Universal build for Intel Macs
- [ ] Signed and notarized DMG with automatic updates

## Team

| Name                | GitHub                                               |
| ------------------- | ---------------------------------------------------- |
| **Saurav Rijal**    | [@Rizsaurav](https://github.com/Rizsaurav)           |
| **Prakriti Gautam** | [@0205prakriti](https://github.com/0205prakriti)     |
| **Saroj Gautam**    | [@gautamsaroj220](https://github.com/gautamsaroj220) |

## Acknowledgements

AGENTGATE Studio builds on [llama.cpp](https://github.com/ggml-org/llama.cpp) (inference), [OpenCode](https://github.com/anomalyco/opencode) (agent harness), [SwiftTerm](https://github.com/migueldeicaza/SwiftTerm) (terminal), and the goal-round design of [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness). Models are open-weight GGUF builds distributed through [Hugging Face](https://huggingface.co).
