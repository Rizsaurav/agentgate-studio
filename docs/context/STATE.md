# State

Last updated: 2026-12-08. Keep this short; it's read at the start of every session.

## Right now

Phase 7, [cleanup and documentation](../phases/07-cleanup-and-docs/README.md). The app works end to end; this phase is about removing dead code and making the repo easy to pick up.

- `chore/mac-debloat` (PR #180 into `dev`) removes code the app never ran: the memory and trace features, an unused permission store, and a few dead members. Tests went from 245 to 212 as a result. Not merged yet.
- `docs/mac-context` (this work) adds this file, the phase folders, and short topic docs in `docs/mac/`. Branched from `chore/mac-debloat`, so merge that first.
- `test/e5-retrieval-baseline` (PR #152 into `dev`) is the web app's grounded document search. Not merged yet.

## Next

1. Merge PR #180, then this branch, into `dev`; then a release merge into `main`.
2. Go through the stacked open PRs (`gh pr list`). Many are older web-app and Mac feature branches; close or rebase each one rather than leaving them open.
3. The class diagram in the deck shows six repair operations; the code has ten. Update the diagram if it's used again.

## Known debt

- `main` has no branch protection.
- The app builds for Apple Silicon only (the bundled engine and harness are arm64).
- The app is ad-hoc signed, so macOS asks on first launch.
- Chat in the Mac app needs a supervising-agent key (OpenRouter) to start.

## Log

Newest first. One line per session. Keep ten.

- 2026-12-08: Moved `AGENTS.md` back to the root as the single entry point, added this file and `docs/phases/`, removed stale phase-1 plan docs.
- 2026-12-01: Added `docs/mac/` topic docs, each linked to its source files.
- 2026-11-30: Removed dead code from the Mac app (PR #180); README test count updated to 212.
- 2026-11-30: One command to set up and start the web app (`./start`, on the PR #152 branch).
- 2026-11-27: Grounded retrieval for the web app (PR #152): hybrid search, a relevance gate, answer checking.
- 2026-11-24: Goals in rounds and the repo overview merged (PR #173, #174).
