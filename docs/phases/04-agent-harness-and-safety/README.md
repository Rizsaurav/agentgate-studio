# 04 Agent harness and safety

**Status:** done, 4 to 5 November.

With a model running, the next job was the coding agent itself, and making sure it can't damage the machine.

## What we built

- OpenCode bundled as the agent harness, shown in the chat with a step for every action.
- Rules checked before every command and edit, a security log, and a self-test page.
- A macOS sandbox for the harness: writes only inside the project, key folders unreadable.
- A permission prompt for risky actions; destructive ones ask every time. Every tool call is checked before it runs, and refusals tell the model what to fix.
- Projects as folders, a real terminal in the project (SwiftTerm), and a Profile page for provider keys.
- A CI/CD tab reading GitHub Actions through `gh`: runs, steps, failure excerpts, rerun, cancel, and Fix with agent.

## Later changes

Project memory and per-turn traces were also added in this phase. The app never ended up using them, so they were removed in [phase 07](../07-cleanup-and-docs/README.md).

**Where:** [docs/mac/05-engine-harness.md](../../mac/05-engine-harness.md), [docs/mac/06-safety.md](../../mac/06-safety.md), [docs/mac/08-ci.md](../../mac/08-ci.md).
