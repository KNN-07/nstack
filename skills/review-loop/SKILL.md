---
name: review-loop
description: Review a finished change with independent models in a loop until they approve, with a findings ledger, a round budget, and a hard line against scope creep. One reviewer (solo) or one per provider (council). Use for "review loop", "sol loop", "council", "get a second opinion", or before filing a PR when the nstack profile includes review.
---

# Review loop

Make the change more correct with the fewest extra lines. Reviewers find bugs; you decide what is real. Fight scope creep: never add tests or helpers only to satisfy an optional nit or chase a higher score once real bugs are fixed.

## Seats

- **solo** (Standard and Deep profiles, or "sol loop"): one reviewer on the `reviewer` role. If the user names a model, use it.
- **council** (Exhaustive profile, or "council"): one reviewer per seat on the `panel` role, each from a different provider when the harness allows.

The user's words beat the profile: "council" on a Standard run gets a council. See `../nstack/references/profiles.md`.

Label the run with the independence level from `../nstack/references/harness.md`. If the user named a seat that is unreachable, report it and stop. Do not substitute.

## Budget

- Default 3 rounds. Round 1 reviews the whole change. Later rounds check only changed code and open findings.
- Up to 5 rounds for security, permissions, auth, data loss or concurrency while a `blocker` or `should` stays open with evidence, or when the user asks.
- Stop early when a round returns only nits. Declined nits and comment, doc or format fixes need no new round.
- Reviewers never start their own subagents or reviewers.

## 1. Scope

Run `git status --short`. Do not stash, discard or include unrelated changes. If the change's paths do not separate cleanly from unrelated work, stop and ask.

Find the base after `git fetch origin`: for a PR, `git merge-base HEAD origin/<baseRefName>`; locally, the merge base with the default branch. The change is base to working tree in those paths, untracked files included. Use one diff command every round.

Before round 1, address known issues: outstanding PR comments, failing checks, fixes you already know about. Run the covering checks. Never send code this change breaks.

## 2. Brief

Start each reviewer read-only, through the harness's subagent tool. Its brief:

```text
Review only. Do not edit, commit, push, comment on PRs, or start subagents.
Repo: <abs path>  Base: <sha>  Intent: <1-2 sentences>  Out of scope: <list>  Checks: <results>
See: git diff <base> [-- <paths>]; git status --short (read untracked files).
Read the surrounding code. Find bugs, broken callers, and mismatches with the intent.
Skip style unless it hides a bug. Hold to the smallest change. Flag code, guards, or
low-value or redundant tests the intent does not need, and name the fix: delete, trim, or fold.
Ask for a test only when you name the realistic future regression and why existing checks miss it.
Severity: blocker = the intended case is wrong. should = a real bug callers will hit, in scope.
nit = everything else, including other paths, rare cases, small perf, and extra compatibility.
Reply:
VERDICT: APPROVE or CHANGES
SCORE: <n>/10        (council only)
S1 [blocker|should|nit] <file>:<line> <claim>. Fix: <suggestion>
```

Do not edit the scoped files while a reviewer runs. Do not wait idle: when one council result arrives, check its findings against the code while the others run. A timeout, error or empty reply is not approval.

## 3. Answer findings

Check each finding and its severity yourself. Another path, a rare case, a small cost, or a bare "add a test" is a nit, whatever label it came with.

- **Agree:** make the smallest fix. Prefer deleting or narrowing over a new lock, cache, helper or option. Prove the fix with **prove-it**. Keep a permanent test only if it clears the repo's testing bar.
- **Disagree:** say why with evidence: `file:line`, a test, output.
- **Out of scope or nit:** decline in one line and list it as a follow-up.

Keep a ledger: id, severity, outcome, evidence. Re-run the checks and `git diff --shortstat <base>`. If review grew the diff, cut first. Never agree only to end the loop.

## 4. Next round

Start one only if budget remains and a `blocker` or `should` is open, or behavior code changed since the last approval. Send a fresh reviewer the round 1 brief, the ledger (`fixed:`, `disagree:`, `declined:` with evidence), the same base diff, and what changed since the last round. Tell it: open ids and changed code only, and mark each old id `resolved` or `still open: <reason>`.

## 5. Stop

- **Agreed:** every seat approves the current behavior diff, nothing `blocker` or `should` is open, and you have no concern of your own.
- **Stuck:** an item stays disputed after two replies, or the budget ends. Show both sides in two or three lines each. The user decides. The end of the budget is not approval.

Do not push during the loop. If the work ends in a PR, add this above the model line of the description (edit the description; do not post a comment):

```markdown
## Review

<solo|council>, <independence level>, <N> rounds

| Reviewer | Round 1 | Round 2 |
| --- | --- | --- |
| <model> | CHANGES 7/10 | APPROVE 9/10 |
```

Scores appear only for council. A reviewer that gave no score gets `no score`. Never invent one.

**Reply:** seats and models, independence level, rounds, what changed because of review, diff size before and after, fixed and declined findings with reasons, and whether you pushed.
