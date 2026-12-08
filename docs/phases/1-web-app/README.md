# Phase 1: the web app

**Status:** done, 2 to 3 November.

The project began as a local web application for running an AI agent on the user's own projects, with safety checks designed in from the start rather than added afterwards.

## What we built

- Next.js UI and a local Node controller with SQLite and a bounded run queue.
- Agent sessions on Ollama (local) or cloud providers, with keys in the OS keychain.
- Shared project context and document search (SQLite FTS5).
- A prompt-injection scanner (LLM Guard) that fails closed, plus fixed rules and a quarantine for flagged passages.
- Promptfoo security evaluations in CI, including a deliberately weak configuration that has to fail, so we know the suite catches regressions.
- Docker setup, Playwright end-to-end tests, and an Electron shell for the web app.

## What we decided

- Retrieved text is data, never instructions. Flagged passages are withheld, not whole documents.
- If the scanner is down, nothing goes through.

**Where:** `apps/web`, `packages/controller`, `scanner`, `evals`, `desktop`. Guide: [docs/WEB_APP.md](../../WEB_APP.md).
