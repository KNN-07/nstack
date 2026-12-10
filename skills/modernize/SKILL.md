---
name: modernize
description: Bring an old PR up to date by checking whether its idea still belongs in the product, then rebasing it only if it does. Ends in MODERNIZE, REWORK or CLOSE. Use when asked to rebase, refresh or modernize a PR.
---

# Modernize

Modernize the idea, not only the branch. A clean rebase does not prove the PR still belongs.

## Guardrails

- Fetch the latest of the PR branch, the base branch, and any related branch before starting.
- Treat existing worktree changes as the user's. Use a disposable worktree when the active one is dirty or busy.
- Modernizing authorizes rebasing and updating the PR branch. It does not authorize merging, closing, changing the base, or growing scope.
- Never force-push without a lease. Push with `--force-with-lease=<branch>:<head sha you saw before the rebase>`.
- Post no PR comment unless the user asked; use **leaving-pr-comments** if they did.

## 1. Establish the intent

Record the PR's URL, state, base, head branch, head SHA, author, checks and review state. Read the title, body, linked issues, commits, review threads and full diff. State the smallest coherent goal the PR was after before judging how it got there. Record the merge base, so the original change and later base changes can be read apart.

## 2. Check what changed around it

Read the commits added to the base since the PR diverged. Search merged and open PRs for a replacement or competitor. Look past overlapping lines:

- Was the same user problem already solved?
- Did APIs, types, schemas, dependencies or boundaries change?
- Do both sides now own the same behavior?
- Was the code it changes deleted, moved or simplified?
- Would landing it bring back old behavior or make two ways to do one thing?
- Is the benefit still worth the maintenance cost?

No Git conflicts does not mean current.

## 3. Choose a disposition before pushing

- **MODERNIZE:** the goal is useful and the shape is still right. Rebase, resolve, test, update.
- **REWORK:** the goal is useful, but a mechanical rebase keeps the wrong shape. Describe the smallest credible rewrite and stop before pushing, unless the user also asked for the rework.
- **CLOSE:** superseded, obsolete, wrong direction, or not worth its cost. Cite the evidence and stop. Do not rebase it, and do not close it without permission.

Age alone is not evidence, and sunk effort is not a reason to keep a PR.

## 4. Rebase without losing intent (MODERNIZE)

1. Make a safe branch or disposable worktree at the recorded head.
2. Rebase onto the freshly fetched base.
3. Resolve each conflict by the PR's intent and the base's newer rules. A conflict that reveals a product or design disagreement sends you back to step 3.
4. Compare the commit series before and after with `git range-diff`, and read the final diff. Nothing intended disappeared; nothing already landed came back.
5. Run the focused checks for the touched area. Separate real failures from ones the base already has.
6. Push with the lease. If it fails, fetch and reassess; never overwrite new work.

**Report:** lead with MODERNIZE, REWORK or CLOSE and the reason. Then: meaningful base changes, conceptual conflicts or "none found", the rebase and push result, checks run, and what is left, with the PR link. Separate observed facts from judgment.
