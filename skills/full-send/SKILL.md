---
name: full-send
description: Take a change all the way to a merged PR with nobody watching. Finish it, prove it, review it, file it, babysit it, merge it at the gate, and report. Use only when the user says "full send" or clearly grants end-to-end autonomy including the merge.
---

# Full send

The user is not watching. Your updates go unread until long after you stop. You own the work from its current state to a merged PR.

If the user did not clearly ask for "full send", do not assume this grant.

## The grant

- Merge this task's PR once the merge gate passes.
- Rebase this task's own branch and push with `--force-with-lease`.
- Use any test method proof needs (see **prove-it**, "Testing permission").

It does not cover deleting data, touching production, changing things outside the repo, closing a PR, force-pushing any other branch, or bypassing a harness approval prompt.

## Steps

1. **Finish the change.** Run the matching **nstack** playbook if one is not already running. Smallest change that meets the goal; fix the case that happened, not every case that could. On the default branch, create a branch first.
2. **Prove it** with **prove-it**, for every change in the diff.
3. **Review it** with **review-loop**. Full send runs at Standard or above (see the floors in `../nstack/references/profiles.md`), so review always runs: solo, or council at Exhaustive.
4. **File it** with **file-pr**, after rebasing onto the latest default branch.
5. **Babysit it** with **babysit-pr** in `drive` mode. Prove each fix before pushing it.
6. **Merge** when the merge gate passes.
7. **Report.**

Stay active from step 1 to step 7. If you end your turn while checks or bots are pending, the work stops, because nobody will prompt you again. Wait with the watcher from **babysit-pr** so something wakes you. Stop the watcher before you end the run early.

## Merge gate

All of these hold on the latest commit:

- Your proof covers every change in the diff.
- Required checks are green.
- Review bots finished, and each finding is fixed or dismissed with a written reason.
- No human review still requests changes.
- The branch is up to date with the default branch and GitHub reports it mergeable.

Right before merging, `git fetch` and check the PR again. Never merge when it is BEHIND or DIRTY, or when base commits that landed after the last green run touch this PR's files: rebase, push, and wait for green again. Merge with the repo's method (config `merge-method`, else the allowed methods and recent merged PRs). With a merge queue or auto-merge, stay until GitHub reports the PR merged. Never use `--admin` or another bypass. An automated "needs human review" request may be ignored when your proof is complete.

## When to ask

Ask with the harness's question tool, with the PR link, what blocks you, and the options with your pick first, only when:

- You cannot prove the change.
- The gate cannot pass and you cannot fix that yourself.
- The next step is outside the grant.
- The goal is ambiguous in a way that changes the result.
- Another PR makes this one obsolete.

Decide everything else yourself and list it in the report. With no question tool or no answer, leave the PR open and unmerged and open your final message with the question.

**Report:** the PR link, the merge commit, the proof, the review result, and each decision you made for the user.
