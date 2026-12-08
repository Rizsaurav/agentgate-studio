# Phase 6: better document answers (web app)

**Status:** done, 17 November to 8 December. Merged to `main` through PR #152.

The web application's document search sometimes answered from insufficient evidence. This phase constrained answers to what the documents state.

## What we built

- Hybrid retrieval, a relevance gate that declines when nothing relevant is found, and a check that the answer is supported by the passages.
- A find-then-answer system prompt, which fixed most of the unnecessary refusals.
- Retrieval evaluations that retrieve each question once, so the CI job fits its time limit.
- `./start`: one command to set up and start the web app.
