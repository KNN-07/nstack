---
name: catch-up
description: Get the user back into an old thread of their own work with minimal effort, or clear it out if it is no longer needed. Decides DROP or CONTINUE from live evidence. Use when the user says "catch up" or "catch me up" about older work.
---

# Catch up

A "catch up" request authorizes: closing this thread's own PRs and issues, posting the handoff comment on a teammate's PR, rebasing this thread's branch with `--force-with-lease`, and cleaning up resources this thread started. Never merge or close a teammate's PR. Use **leaving-pr-comments** for every GitHub comment.

If the user wants a summary of what happened in this conversation since their last message, use **ketchup** instead.

## 1. Is the work still needed?

Fetch `origin` and check live GitHub and the current default branch:

- Was our PR merged or closed?
- Does the problem still exist on the default branch, or was it fixed, removed or made obsolete?
- Is a teammate further along, with a merged fix or a further-along open PR?
- Does it still deserve the user's attention?

Choose **DROP** only when the evidence is clear. Choose **CONTINUE** when the work is needed or the call is borderline.

## 2A. DROP

1. **Close** this thread's open PRs and the obsolete issues we opened, each with a one-line reason. When closing in favor of a teammate's open PR, leave the shared issue open for their PR to close.
2. **Notify:** if closed in favor of a teammate's open PR, comment on theirs that ours (linked) was closed in its favor, and ask them to tell the user directly if theirs will not merge.
3. **Clean up** processes and resources this thread started (dev servers, watchers, tunnels, temp databases and branches) strictly by recorded handle: a task id, a PID whose command line you checked, a named branch or database. Never by port, process name or pattern. Leave shared data, unrecorded items and the user's dirty files alone, and list them.
4. **Settle:** if every close and comment succeeded, mark the thread done with the harness's thread tool if it has one (see "Mark a thread done" in `../nstack/references/harness.md`), as your last tool call, then post a short receipt. On any failure, report the blocker and leave the thread open.

## 2B. CONTINUE

1. **Modernize** per **modernize**, steps 2 to 4: check base changes for conceptual conflicts, and if the goal holds but the shape no longer fits, stop before pushing and note the smallest rewrite. With no PR yet, rebase a clean local branch onto the latest base and leave dirty edits alone.
2. **Explain it simply,** so the user can scan it in 15 seconds. No commit logs or diff play-by-play.
   - **What this is:** one sentence on the problem and why it still matters.
   - **Where it is:** PR or issue link, what is built, rebase or rework status, live CI and review state.
   - **What is left:** one to three bullets of real blockers or work.
   - **Next step:** one concrete action or one decision, your pick first.
