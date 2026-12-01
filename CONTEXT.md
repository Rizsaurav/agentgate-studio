# Context

AGENTGATE Studio is a native macOS app (Swift 6, SwiftUI) that installs an open-weight model sized for the Mac and runs a coding agent on it, with every tool call checked.

- Code: `mac/` (SwiftPM). Model library: `mac/Sources/AgentGateCore`. App, controllers and views: `mac/Sources/AgentGateStudio`.
- Run: `open "mac/dist/AGENTGATE Studio.app"`. Build: `cd mac && ./scripts/build_app.sh`. Test: `cd mac && swift test`.
- Rule: fixed, tested code decides anything that can harm the machine; models act only inside limits that code sets; the user approves anything risky.

## Read by topic

Each file is short and ends with the source files it describes.

1. [Layout and MVC](docs/mac/01-layout.md)
2. [Hardware and model planning](docs/mac/02-planning.md)
3. [Install and download](docs/mac/03-install.md)
4. [Repair](docs/mac/04-repair.md)
5. [Engine and harness](docs/mac/05-engine-harness.md)
6. [Tool-call checks and sandbox](docs/mac/06-safety.md)
7. [Goals in rounds](docs/mac/07-goals.md)
8. [CI/CD tab](docs/mac/08-ci.md)
9. [Storage and keys](docs/mac/09-storage.md)
10. [Build and tests](docs/mac/10-build-test.md)

The web app in `apps/` and `packages/` is documented separately in [docs/WEB_APP.md](docs/WEB_APP.md).
