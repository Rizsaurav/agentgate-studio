# Status

Last updated: 2026-12-08. Keep this file short; it is read at the start of every session.

## Right now

Phase 7, [cleanup and docs](phases/7-cleanup/README.md). `main` holds everything as of 8 December: the Mac app cleanup (#180), grounded retrieval and `./start` for the web app (#152), and the project docs and README (#182), released through `dev` in #183.

## Next

1. Go through the remaining open PRs (`gh pr list`). Many are older stacked web-app and Mac feature branches; close or rebase each one rather than leaving them open.
2. Close phase 7 once that is complete: fill in its README and start the next phase folder.

## Known debt

- `main` has no branch protection.
- The app builds for Apple Silicon only (the bundled engine and harness are arm64).
- The app is ad-hoc signed, so macOS asks on first launch.
- Chat in the Mac app needs a supervising-agent key (OpenRouter) to start.

## Log

Newest first. One line per session. Keep ten.

- 2026-12-08: Merged #180, #182 and #152 into `dev` and released to `main` (#183). README restructured; class diagram now shows all ten repair operations.
- 2026-12-08: Moved `AGENTS.md` back to the root as the single entry point, added this file and `docs/phases/`, removed stale phase-1 plan docs.
- 2026-12-01: Added `docs/mac/` topic docs, each linked to its source files.
- 2026-11-30: Removed dead code from the Mac app (PR #180); README test count updated to 212.
- 2026-11-30: One command to set up and start the web app (`./start`, on the PR #152 branch).
- 2026-11-27: Grounded retrieval for the web app (PR #152): hybrid search, a relevance gate, answer checking.
- 2026-11-24: Goals in rounds and the repo overview merged (PR #173, #174).
