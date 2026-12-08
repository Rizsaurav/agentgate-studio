# Phase 7: cleanup and docs

**Status:** active, from 30 November. Update this file as the phase moves.

The features are in. This phase removes what isn't used and makes the repo easy for the next person, or agent, to pick up.

## Done

- Removed code the Mac app never ran: project memory, traces, an unused approval store, and dead members (PR #180).
- `AGENTS.md` at the root as the single entry point, [status.md](../../status.md) for session-to-session context, these phase folders, and short topic docs in [docs/mac/](../../mac/).
- Removed the old phase-1 plan documents; their content is summarised in [phase 1](../1-web-app/README.md).

## Left

- Merge PR #180 and this documentation branch into `dev`, then release to `main`.
- Close or rebase the stacked open PRs.

## Done when

`main` builds and tests clean, no open PRs left hanging, and status.md lists any debt we're leaving.
