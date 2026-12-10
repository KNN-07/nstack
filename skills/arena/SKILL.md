---
name: arena
description: Run N independent attempts at the same task, score them against a rubric with a cross-judge, pick the best base, and graft the strongest parts of the others into it. Use for "arena this", or when one attempt at a non-trivial artifact would lock in the wrong shape.
---

# Arena

Put these phases in the todo list before launching anything: Frame, Fan out, Cross-judge, Pick, Graft, Verify.

## A. Frame

Every candidate gets the same prompt, so the prompt is the contract.

1. State the artifact each candidate produces.
2. Write a rubric of 3 to 6 concrete, gradable criteria for this task. Only the judge and you see it.
3. Pick runners from the `panel` role, one per seat. More seats for more design directions; repeat one model when the work is generation-bound rather than judgment-sensitive. Keep at least two runners. Say which models ran.
4. Give each candidate its own output: a git worktree where possible, else its own folder.

## B. Fan out

Start all runners at once, each with the task, pointers to the shared context, its own output path, and an instruction to produce the artifact plus a short rationale naming the alternatives it considered and rejected. If one produces nothing, continue with the rest and note the dropout. On a harness without subagents, run them one after another, each in its own worktree, and finish each before reading the next.

## C. Cross-judge

Start one read-only judge, from a different provider than you when the harness allows (see the independence levels in `../nstack/references/harness.md`). It scores each candidate, by path label, against each rubric criterion, and recommends a base. Say which level the judge reached, or that it was skipped.

## D. Pick a base

Read every candidate end to end. Score each criterion by criterion, not by feel, and compare with the judge. Agreement confirms the pick. Disagreement means a bias or an ambiguous rubric: read both rationales before deciding. Pick the base a maintainer can extend most easily without breaking invariants. On a tie, take the cleaner boundary or smaller API.

## E. Graft

Walk each losing candidate once for what is worth porting, usually one or two things each. Fold each graft in by hand so the result keeps one mental model. If candidates converge, that is strong agreement: ship the consensus. If they wildly diverge, the frame was underspecified: reframe and rerun rather than averaging.

## F. Verify

Verify the result with **prove-it**. If verification finds a problem the arena missed, either the frame was wrong (rerun) or a candidate caught it and you missed the graft (go back to E).

**Reply:** the artifact, the base and why, the judge's verdict and level, each graft and its source, what was rejected, dropouts, and the verification result.
