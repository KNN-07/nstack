---
name: interrogate
description: Have several models try to break a change or design, keeping only findings a run proves. Reports findings and applies no fixes. Use for "interrogate", "adversarial review", "stress test this", "find blind spots", or a contested design before shipping.
---

# Interrogate

Adversaries try to break a change or a design. A finding survives only when a run proves it. This skill finds; **review-loop** fixes and loops.

## Frame

The scope is what the user names. Otherwise it is the branch diff from its merge base with the base branch, through the working tree. Restate the intent in your own words from the user's message, the commits and the PR description. Ask the user only when the intent is unclear.

## Fan out

Pick adversaries from the `panel` role, one per seat, each in its own worktree with the scope's uncommitted changes copied in. Give each the scope, the intent, and this brief:

> Break this change. Prove each finding with a run against the real code: a failing test, a repro script, or command output that shows the wrong behavior. For a design or plan, run a prototype or probe the current tree. Keep repros in your own worktree. Report each finding with a title, the exact command, the output it printed, and the output the intent requires. Leave out anything you did not run, including style, naming, structure, and risks that need a future change to matter. No findings is a valid result.

Label the run with its independence level from `../nstack/references/harness.md`.

## Verify

Rerun each finding's command yourself. Keep a finding when the output shows the failure and the failure breaks the intent. Drop the rest. Merge findings that share a root cause. Adversaries find different failures, so keep every verified finding, not one adversary's list.

## Output

- **Intent:** the restatement.
- **Findings:** for each verified finding, the command, its output, how it breaks the intent, and which adversaries found it. "No verified findings" when none survive.
- **Dropped:** per adversary, how many findings were dropped and why.
