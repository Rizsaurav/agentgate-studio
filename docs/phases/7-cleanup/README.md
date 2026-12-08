# Phase 7: cleanup and docs

**Status:** active, from 30 November. Update this file as the phase moves.

With the features complete, this phase removes unused code and makes the repository straightforward for the next developer or agent to pick up.

## Done

- Released to `main` on 8 December (#183), with the README restructured.
- Removed code the Mac app never ran: project memory, traces, an unused approval store, and dead members (PR #180).
- `AGENTS.md` at the root as the single entry point, [status.md](../../status.md) for session-to-session context, these phase folders, and short topic docs in [docs/mac/](../../mac/).
- Removed the old phase-1 plan documents; their content is summarised in [phase 1](../1-web-app/README.md).

## Left

- Close or rebase the stacked open PRs.

## Done when

`main` builds and tests clean, no pull requests are left open without a decision, and status.md lists the remaining technical debt.
