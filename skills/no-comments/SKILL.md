---
name: no-comments
description: Strip narration, banners, dead code and workaround comments from a diff before review, using a fresh read-only reviewer, then fix what the comments were hiding. Use before review, before filing a PR, or when the user asks to remove comments.
---

# No comments

## Scope

The caller's files or diff. Otherwise the current diff against the base branch, working tree included.

## Steps

1. **Start the comment reviewer.** Start a read-only subagent whose brief is `Read <abs path>/references/comment-sicko.md and follow it.`, plus the scope. On a harness without subagents, read that file and apply it yourself in a separate pass.
2. **Check its report.** Reject flags on application code it should not touch, flags outside the scope, deletions of comments the keep list protects, and `MUST KILL` reasons it misstated. A keep survives only with proof it is about something we cannot change. Before accepting a thin `IMPORTANT` or `do not remove` call, trace the symbol or run **why** on it. A kill that stays ambiguous after that stands. Audit scoped lint and type suppressions it missed; suppressions that protect correctness or safety become `MUST KILL`.
3. **Delete the accepted comments.**
4. **Fix trivial flags directly:** delete a dead path, drop a parameter, use the real API. If a fix needs a shape, run **architect** once for the whole set and stop at the sketch.
5. **Fix the root cause** of each `MUST KILL` inside the scope with the smallest change. Remove every named workaround. Never add a symptom guard. If the root cause is outside the scope, land the in-scope part and report the rest open.
6. **Constraint comments** (`do not remove`, `talk to X before changing`): keep those about things we cannot change. For the rest, offer the cheapest in-scope encoding: a type, a runtime check, a test or a lint. Under an unattended run, encode it if the grant covers it; otherwise delete the comment and report the constraint open.

**Reply:** the deletion count, comments kept and why, fixes made, encodings added or offered, and open constraints.
