---
name: run-plan
description: Execute a written implementation plan task by task without stopping to check in, with a fresh implementer subagent and a fresh task reviewer per task, a ledger file that survives context compaction, and rulings recorded instead of questions. Use for "run the plan", "execute docs/plans/...", or after write-plan when the user approved the plan.
---

# Run a plan

You are the controller. You hand out tasks, check the work and keep the ledger. You do not write the code yourself, because a controller that fixes code skips review and fills its own context.

## Don't stall

Do not pause between tasks to ask whether to continue. Conflicts, ambiguities and plan defects are yours to decide: the spec is the authority, the plan argues from it, and your judgment settles what neither answers. Record each decision in the ledger as `Ruling: <what> | <why> | <cost if wrong>` and keep going.

Stop only for an irreversible or destructive action, a security-sensitive action, an action outside the grant (see **nstack**), or a plan so broken that every path forward is a guess.

## Setup

1. Read the plan and the spec it names. A plan with no reachable spec gets a ledger note: rulings made without one are provisional.
2. Work on a branch, never the default branch, unless the calling mode says otherwise (**greenfield** commits its walking skeleton to the default branch, **hackathon** commits to it throughout).
3. Open the ledger at `.nstack/runs/<plan-file-name>/ledger.md`. Add `.nstack/runs/` to `.git/info/exclude` so it is never committed. If the ledger exists, you are resuming: trust it and `git log` over your memory, and skip tasks it marks done.
4. Before Task 1, scan the plan for conflicts: two tasks that define the same name differently, a task that consumes something no task produces, a global constraint a task breaks. Rule on each and log it.
5. Read the dependency graph. Tasks that touch disjoint files and do not consume each other's output can run in parallel, each writer in its own worktree. Everything else runs in order.

## Per task

1. **Brief.** Write `.nstack/runs/<plan>/task-N.md`: the plan header with its global constraints, then the task's full text. Start an implementer on the `builder` role with `implementer.md` from this folder. Use the `worker` role for mechanical tasks (one or two files, exact signatures given).
2. **Answer** any question it asks before it starts.
3. **Review.** When it reports DONE, start a fresh read-only reviewer on the `reviewer` role with `task-reviewer.md`, the brief, the implementer's report, and the base and head commits. On a harness without subagents, review the diff yourself in a separate pass and label it `self-review`.
4. **Fix loop.** Spec gaps and Critical or Important findings go back to the implementer with the findings word for word. Minor findings go to the ledger as `deferred`. After each fix, a scoped re-review checks only those findings and the fix diff. Three rounds at most, then one round with a fresh implementer on a stronger model, then you rule on what is left and log it.
5. **Log** `Task N: done | <commits> | <test summary>`.

Under **hackathon**, step 3 and step 4 drop out: you check the diff and the check command's output yourself, then move on.

## Finish

1. Run every check the plan's closing sections name.
2. Hand back to the calling playbook's ending. In **nstack** that is **prove-it**, then **review-loop** when the profile includes it, then **file-pr**. Point the reviewer at the ledger's deferred and ruling lines.
3. In the final message, list every `Ruling:` line under "Rulings I made" and every deferred minor under "Deferred". These lists are how the user learns what you decided for them, so leave none out.
4. Delete `.nstack/runs/<plan>/` once the work is merged or handed off. Git history is the record from then on.

**Reply:** tasks done, commits, rulings, deferred minors, and what is unverified.

Adapted from the subagent-driven-development and executing-plans skills in [superpowers](https://github.com/obra/superpowers) by Jesse Vincent, MIT.
