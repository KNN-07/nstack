---
name: full-stop
description: Do everything full-send does, but stop with the PR ready for the user to merge, and never merge it. Use when the user says "full stop", even as a closing "Full stop." that reads like emphasis.
---

# Full stop

Read **full-send** and follow its steps, proof rules, review and babysitting. A "full stop" request authorizes that work on its own, including full-send's testing permission. Its merge permission does not apply. The rules below win.

## Never merge

You may commit, push, rebase, fix conflicts, and use `--force-with-lease` on this task's branch. Never merge, enable auto-merge, enter a merge queue, push to the default branch, bypass branch protection, or ask a subagent to do any of those.

Before work begins, disable existing auto-merge on the PR and remove it from any merge queue. Check again before each push. Report what you changed. If you cannot prevent an automatic merge, report that before going on.

## Stop at the gate

Use full-send's merge gate as the readiness check, and replace its merge and report steps with a handoff. Proof and review cover the final diff; recheck behavior changes and real conflict fixes before handing off.

Fetch the base and check the live PR's head, base, checks, reviews and mergeability. Confirm it is open, not a draft, and not set to merge on its own. If someone else merged it, report that instead.

- **Ready to merge:** the gate passes. Leave it open and unmerged.
- **Waiting for approval:** only a required human approval remains. Confirm that is the real blocker.
- **Blocked:** what prevents readiness, what you tried, what is needed. Ask per full-send's rules.

Stop the watcher before the handoff or a question.

**Report:** the PR link, the final head, the verdict, the proof, the review result, remaining risks, and that the PR is still open and unmerged.
