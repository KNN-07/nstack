---
name: file-pr
description: Open a focused, ready-for-review pull request whose description leads with the problem in plain words, shows the proof, and stays under 40 lines. Use when the user asks to file, open or create a PR, and at the end of every nstack code playbook.
---

# File a PR

## Before filing

1. Check whether a PR for this branch already exists. If it does, update it instead.
2. Work from a branch off the default branch, never on the default branch itself. Keep unrelated work out.
3. Rebase onto the latest default branch. Shape the history into small ordered commits that each stand alone: the failing test before the fix, the subtraction before the reshape.
4. Review the diff against the base and confirm it matches the goal and nothing else.
5. Run **no-comments** if it has not run on this diff.
6. Check the title, description, quotes and attachments for secrets and private details.

## Title

PR titles usually become commit messages. Follow the repo's convention: look at recently merged PRs. With no convention, or config `pr-title: conventional`, use `type(scope): subject`. Make the subject say why the change matters, not how.

> Weak: `perf(server): negotiate permessage-deflate on the websocket`
>
> Strong: `perf(server): cut websocket frame size by 70% with compression`

## Description

At most 40 lines. Use these headings in this order and drop any that would be empty:

- `## Why` opens with the problem in plain words, from the user's original request. One short paragraph. Lead with what was wrong for a person, not an inventory of edits.
- `## What changed` is a few bullets on the solution. Name a real symbol when one carries the change.
- `## Tradeoffs` lists only rejected alternatives a reviewer would otherwise ask about.
- `## Blast radius` says what else this could affect and why it is safe, when that is not obvious.
- `## Verification` is the record from **prove-it**, ending with `Tests kept: <names, or "none">`.
- `## Review` is the table from **review-loop**, when it ran.

> Weak opening: "Removed implicit workspace carry-over from every new-thread entry point. Deleted buildContextualThreadOptions and the seed-context machinery."
>
> Strong opening: "My 'new worktree' default was ignored when starting a thread from an existing worktree. Now your default always applies."

Run the description through **unslop**. Put evidence logs, run histories and long tables in a file or a PR comment and link them.

End with one line naming the model and harness that made the change: `Created with <model> in <harness>.` Include subagent models that wrote part of it. Use the human-readable model name the harness reports. Never substitute another model's name or drop one because it is unfamiliar. Use the harness name alone only when it exposes no model.

## Open it

Open it ready for review, never as a draft, so review bots run: `gh pr create --title ... --body-file <file>`. If the GraphQL rate limit is used up, open it through REST: `gh api repos/<owner>/<repo>/pulls -f title=... -f head=... -f base=... -F body=@<file>`. Stack follow-ups by base branch.

Opening a PR does not start babysitting. Continue with **babysit-pr** when the user asked for it or a "full send" or "full stop" grant covers it. Post no follow-up comment unless it serves the user's request; when one is needed, use **leaving-pr-comments**.

**Reply:** the PR link, its title, and anything you left out of it on purpose.
