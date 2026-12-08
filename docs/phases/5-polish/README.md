# Phase 5: polish, speed and goals

**Status:** done, 7 to 24 November.

With the core features working, this phase improved usability and speed, and enabled the agent to take on longer tasks.

## What we built

- Checksum verification on demand and after a load failure.
- A token counter per model, and a context budget with compaction for small local models.
- A plan review before anything downloads, and risk tiers including Hands-off with a size limit.
- Every agent step shown live in the chat.
- A leaner harness setup: first answer in 4.5 s instead of 27.5 s on a 4B model.
- Goals: the agent improves a repo over several rounds with hard stop conditions, plus a repo overview on every project.
- The README, with screenshots, diagrams and measured performance.

**Where:** [docs/mac/goals.md](../../mac/goals.md), [docs/PERFORMANCE.md](../../PERFORMANCE.md).
