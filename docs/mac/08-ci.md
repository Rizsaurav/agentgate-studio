# CI/CD tab

Each project has Chats and CI/CD tabs.

- `ActionsService` reads GitHub Actions through the `gh` CLI: runs, jobs, steps, progress, failure excerpt, history.
- Actions: rerun, cancel, or send a failed run to the agent to fix.
- `gh` and `git` run as short-lived processes with 30 s and 10 s limits.
- `CIModel` is the controller for this tab.

**Source:** [GitHubActions.swift](../../mac/Sources/AgentGateCore/GitHubActions.swift), [Git.swift](../../mac/Sources/AgentGateCore/Git.swift), [CIPage.swift](../../mac/Sources/AgentGateStudio/CIPage.swift)
