# Phase 2: the Mac app and one-click install

**Status:** done, 4 November.

Setting up a local model was the most difficult step for users, so the project moved to a native Mac app that performs it for them.

## What we built

- A Swift package: `AgentGateCore` (logic, no UI) and `AgentGateStudio` (SwiftUI).
- Hardware detection and a memory budget measured on each Mac.
- A model catalog generated from the Hugging Face API, and a planner that picks quantization and context per Mac.
- A bundled, pinned llama.cpp in place of Ollama, so every user runs the same tested engine.
- Resumable downloads checked by SHA-256, and an install pipeline with eight visible steps.
- An install failure matrix: every way an install can break, with a test. Writing it found four download bugs and an engine output spin, all fixed.

**Where:** [docs/mac/planning.md](../../mac/planning.md), [docs/mac/install.md](../../mac/install.md), [docs/INSTALL_TEST_MATRIX.md](../../INSTALL_TEST_MATRIX.md).
