# Phase 3: repair and the supervising agent

**Status:** done, 4 November.

Installs fail in boring ways: cut connections, full disks, models that don't fit. We wanted the app to fix those itself, without giving an AI free rein.

## What we built

- A failure report, a closed list of repair operations, validated assistant answers, and an audit log.
- A supervising agent on OpenRouter (one pinned, cheap model: DeepSeek V4.1 Flash), with its key in the Keychain. Other OpenAI-compatible providers can be added.
- The agent can investigate with read-only probes, search the web with cited sources, switch to a mirror, and ask to run a command (checked by the rules, then approved).
- Approval tiers and an autonomy setting (Careful, Balanced, later Hands-off). Repairs that delete or change the model always ask.
- A fix that failed twice can't be repeated. Installs are saved as they run, so a quit or crash offers Resume or Discard.
- A model advisor: describe the task, get three models for this Mac.

**Where:** [docs/mac/repair.md](../../mac/repair.md).
