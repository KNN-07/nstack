# Autonomous run

**You own the exit condition.** Define done, then drive to it without stopping. "Keep going" does not add a grant: merges still need "full send".

1. State the exit condition as a checkable predicate before the first iteration: tests green, repro fixed, all N PRs merge-ready.
2. Pick how you wake. An event (CI, a review, a merge) gets a watcher: `pr-wait` from **babysit-pr**, or the harness's PR watch. No event gets a heartbeat sized to when the result is worth rechecking, through the harness's loop or schedule feature. If the harness has neither, keep working in one turn and never end it while something is pending, because nobody will prompt you again.
3. Each iteration makes the smallest change the evidence justifies, checks it against the predicate, commits if it moved the predicate, and reverts if not.
4. Mid-run problems that block the goal are yours: a broken script, a flaky check, a related bug. Fix them in their own commit or PR, then return to the predicate. Surface only irreversible actions, product calls no experiment can settle, or a real dead end.
5. Log every iteration with **show-me-your-work**.
6. Stop when the predicate holds. A plateau is not a stop: change approach. Never relax the predicate to declare victory.

**Reply:** the exit condition, iterations run, what landed, what was reverted, and the final state of the predicate.
