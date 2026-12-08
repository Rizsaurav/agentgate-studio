# Phase 3: repair and the supervising agent

**Status:** done, 4 November.

Installs fail for ordinary reasons: interrupted connections, full disks and models that do not fit. The goal of this phase was for the app to recover from these failures itself, without giving an AI model unrestricted control.

## What we built

- A failure report, a closed list of repair operations, validated assistant answers, and an audit log.
- A supervising agent on OpenRouter (one pinned, low-cost model: DeepSeek V4.1 Flash), with its key in the Keychain. Other OpenAI-compatible providers can be added.
- The agent can investigate with read-only probes, search the web with cited sources, switch to a mirror, and ask to run a command (checked by the rules, then approved).
- Approval tiers and an autonomy setting (Careful, Balanced, later Hands-off). Repairs that delete or change the model always ask.
- A fix that failed twice cannot be repeated. Installs are saved as they run, so a quit or crash offers Resume or Discard.
- A model advisor that recommends three models for this Mac from a description of the task.

**Where:** [docs/mac/repair.md](../../mac/repair.md).
