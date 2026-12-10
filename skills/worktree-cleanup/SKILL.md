---
name: worktree-cleanup
description: Reclaim disk by removing git worktrees that are merged, closed or abandoned, with gates that keep uncommitted work and in-use worktrees safe. Use when disk is filling up, when the user asks to clean up worktrees, or at the end of a run that created worktrees.
---

# Worktree cleanup

This skill deletes the user's files with no code review to catch a slip, so the gates below are the review.

## 1. Measure and audit

Record free space first: `df -h` on the disk that holds the worktrees (on Windows, `Get-PSDrive <letter>`). Then run the read-only audit from this skill's folder, once per repo:

```bash
bash scripts/worktree-audit.sh [-b origin/<pr-base>] [repo-path]
```

It reads worktree paths from `git worktree list`, never from names you type, so it finds worktrees wherever a harness put them. Pass `-b` when PRs target a branch other than the default. It prints each worktree's size, age, merge state, uncommitted work, push state, PR state, days since its last git activity, and a suggested bucket:

| Bucket | Meaning | Action |
| --- | --- | --- |
| `safe` | Merged or has a closed PR, no tracked edits, no recent git activity | Remove |
| `check-in-use` | Git activity in the last few days | Remove only after step 2 confirms nothing uses it |
| `review` | Not merged, no PR, not recent | Show the user; remove only on their word |
| `hold-open-pr` | Its PR is open or draft | Keep |
| `hold-wip` | Has tracked, uncommitted edits | Keep unless the user decides after seeing the diff |
| `prunable` | Its folder is already gone | `git worktree prune` |

## 2. The bucket is advice, not permission

Before removing anything, find what is still in use:

- Worktrees this run or another live agent session is working in. Ask the user which sessions are active, or check the harness's session list if it has one.
- Worktrees a live session created for arena, interrogate or swarm runs. They are in use even if no branch name says so.
- Any path the user names to keep. The user's word beats the bucket.

## 3. Pause on irreversible loss

- `wip:N` means N tracked files with uncommitted edits. Show the diff and get the user's decision. Removing a clean worktree is recoverable from its branch; uncommitted edits are not.
- `scratch:N` means N untracked files. Name them; they go with the worktree.
- `ahead<N>` in REMOTE means N commits exist only locally. The branch ref survives removal, so they are not lost, but say so.

Clean, merged or closed, and not in use proceeds without asking, per the router's autonomy rules. Everything else waits for the user.

## 4. Remove the confirmed set

For each confirmed path:

```bash
git worktree remove --force <path>
```

If the folder survives because of ignored build output, delete the folder, then run `git worktree prune`. Branches stay, so no commit is lost. Delete a branch only when the user asks.

## 5. Other space, only when asked

When the user wants more space back, report the size of each before clearing any of it, and clear only what they agree to:

- Package caches: `pnpm store prune`, `npm cache clean --force`, `uv cache prune`, `yarn cache clean`.
- Docker: `docker system df -v` to see it, `docker builder prune` and `docker image prune` to clear it.
- Browser test downloads, such as Playwright's browser cache.

## Rule for runs that create worktrees

A run that creates a worktree records its path. When the run ends, it removes each worktree it created whose result is merged into the chosen branch or discarded, as long as it holds no uncommitted edits. It keeps the rest and lists them. **pause** keeps them all.

**Reply:** free space before and after, the worktrees removed, and one line for each one kept (in use by what, open PR, or uncommitted work).
