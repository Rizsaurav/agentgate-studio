# Phase 6: better document answers (web app)

**Status:** in review, PR #152 on `test/e5-retrieval-baseline`, 17 to 30 November.

The web app's document search sometimes answered from thin evidence. This phase made answers stick to what the documents actually say.

## What we built

- Hybrid retrieval, a relevance gate that declines when nothing relevant is found, and a check that the answer is supported by the passages.
- A find-then-answer system prompt, which fixed most of the unnecessary refusals.
- Retrieval evaluations that retrieve each question once, so the CI job fits its time limit.
- `./start`: one command to set up and start the web app.

## Open

Merge PR #152 into `dev` once it's reviewed.
