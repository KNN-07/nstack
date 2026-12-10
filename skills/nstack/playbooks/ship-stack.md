# Ship a stack

**You own what lands.** For a stack of PRs that build on each other. One PR on its own goes through **full-send** or **full-stop** instead. Landing needs a "full send" grant or an explicit request to merge.

1. **Verify each PR independently.** One verifier per PR, at the `independence` level from `references/harness.md`, never the agent that wrote it. It runs the change the way a user would, parent against head, and posts `PASS`, `PASS+NOTES` or `FAIL` on the PR through **leaving-pr-comments**. Green CI and an approving bot are not verdicts, because neither runs the change as a user would.
2. **Land only the verified run from the bottom.** Walk up from the lowest unmerged PR and stop at the first without `PASS` or `PASS+NOTES`. The PRs below it are the run; the top one is the ceiling. A verified PR above an unverified one waits.
3. **Check the verdicts still describe the code.** A rebase moves every PR above it to a new SHA without failing any check. Compare `git patch-id` at the verdict SHA with the current head. If the patch changed beyond tests, docs or lint config, the verdict is stale: verify again.
4. **Land bottom-up, one PR at a time,** with the repo's merge method. Read the PR back (`gh pr view <n> --json state,mergedAt,baseRefName`) because a queued merge can report success. After a merge, retarget the next PR to trunk, move its patch onto the merge result, push with `--force-with-lease`, apply step 3, and merge once checks pass.
5. **Leave the stack alone while it lands.** Step 4 is the only change to a branch or base. If a merge stalls, find out why before you change anything.
6. **Stop at the ceiling.** Extending the run takes new verdicts.

Never use `--admin` or any other bypass.

**Reply:** the verified run and its ceiling, each PR's verdict and who produced it, what landed and how you confirmed it, and what the next gap needs.
