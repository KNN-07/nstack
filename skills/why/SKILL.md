---
name: why
description: Explain why code or a decision is the way it is, from the record rather than the code, meaning the commits, PRs and discussions that introduced it and each later change. Use for "why does X work this way", "why did we pick Y", regressions, and postmortems.
---

# Why

Answer from the record, not the code.

1. Find where the target came from: `git log -S` or `-G` for the symbol, `git blame` on the lines, then `git log --follow` through renames.
2. Read the commits and the PRs that introduced it and each later change that shifted it: descriptions, review threads, linked issues (`gh pr view <n> --comments`, `gh issue view <n>`).
3. When that trail is thin, check other sources the repo points to: design docs, changelogs, ADRs.
4. Write the answer. Quote or cite what the authors wrote, with the commit or PR. Mark your own inferences as inferences. Say plainly what the record does not answer.

For how it works at runtime, use **how**.
