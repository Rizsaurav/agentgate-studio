# Goals in rounds

A goal is a long task worked as one agent turn per round.

- States: Active, Paused, Blocked, Complete.
- Each round asks for one verified improvement and a last line: `GOAL COMPLETE`, `GOAL BLOCKED` or `GOAL CONTINUE`.
- Blocked when: the agent says so, 3 rounds in a row change no file, a round fails, or the budget runs out.
- Budget: 8 rounds by default, at most 50. Resume can add rounds.
- Pause, Resume and Clear are user controls. A goal running at quit is paused at next launch.
- Counters are `private(set)`: state changes only through `startRound`, `finishRound`, `pause`, `resume`.

**Source:** [Goal.swift](../../mac/Sources/AgentGateCore/Goal.swift), [GoalViews.swift](../../mac/Sources/AgentGateStudio/GoalViews.swift), [RepoScan.swift](../../mac/Sources/AgentGateCore/RepoScan.swift)
