# 05 Polish, performance and goals

**Status:** done, 7 to 24 November.

The app worked; this phase made it pleasant and fast, and gave the agent longer jobs.

## What we built

- Checksum verification on demand and after a load failure.
- A token counter per model, and a context budget with compaction for small local models.
- A plan review before anything downloads, and risk tiers including Hands-off with a size limit.
- Every agent step shown live in the chat.
- A leaner harness setup: first answer in 4.5 s instead of 27.5 s on a 4B model.
- Goals: the agent improves a repo over several rounds with hard stop conditions, plus a repo overview on every project.
- The README, with screenshots, diagrams and measured performance.

**Where:** [docs/mac/07-goals.md](../../mac/07-goals.md), [docs/PERFORMANCE.md](../../PERFORMANCE.md).
