# 07 Cleanup and documentation

**Status:** active, from 30 November. Update this file as the phase moves.

The features are in. This phase removes what isn't used and makes the repo easy for the next person, or agent, to pick up.

## Done so far

- Removed code the Mac app never ran: project memory, traces, an unused approval store, and dead members (PR #180).
- `AGENTS.md` at the root as the single entry point, [STATE.md](../../context/STATE.md) for session-to-session context, these phase folders, and short topic docs in [docs/mac/](../../mac/).
- Removed the old phase-1 plan documents; their content is summarised in [phase 01](../01-web-harness/README.md).

## Still to do

- Merge PR #180 and this documentation branch into `dev`, then release to `main`.
- Close or rebase the stacked open PRs.

## Exit criteria

`main` builds and tests clean, no open PRs left hanging, and STATE.md lists any debt we're leaving.
