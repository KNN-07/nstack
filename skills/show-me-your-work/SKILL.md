---
name: show-me-your-work
description: Keep a reviewable decision trail for long-running or unattended work, as a TSV with one row per decision (what, why, evidence, result), then audit it and have a different model scan it before handing back. Use for "show me your work", "keep a decision log", or any long or unattended run.
---

# Show me your work

Keep one log per effort.

## Format

A TSV file, one row per decision. Cells stay on one line. Evidence is a pointer, never prose.

| Column | Holds |
| --- | --- |
| `ts` | ISO 8601 UTC timestamp |
| `phase` | The phase or workstream |
| `decision` | What was chosen or done, one line |
| `why` | The reason in plain words |
| `evidence` | A commit SHA, PR number, `file:line`, or artifact path |
| `result` | The outcome: `tests green`, `reverted`, `pixel-diff 0`, `INCONCLUSIVE`, `open` |

```text
ts	phase	decision	why	evidence	result
2026-05-24T09:40:00Z	harness	took screenshots of the old version before changing anything	to compare old against new	scripts/snapshot.sh, baseline/	saved 120 reference screenshots
2026-05-24T12:30:00Z	widget	threw out a helper's work because its screenshots were blank	checked the files instead of trusting its summary	worktree reset	reverted, tightened the brief
```

## Logging a row

Use the helper in `scripts/`, which stamps the time, writes the header on first use, strips tabs and newlines, and quotes cells a spreadsheet would run as a formula:

- POSIX shell or Git Bash: `scripts/log.sh <log> <phase> <decision> <why> <evidence> <result>`
- PowerShell: `scripts/log.ps1 <log> <phase> <decision> <why> <evidence> <result>`

Write each row the way you would tell a teammate, through **unslop**. Log decision points and checkpoints: a fork chosen, a unit finished with its check result, a pivot or revert and its trigger, a blocker, a fixed gate. One row per loop iteration. Skip the trivial.

A run is one agent conversation. When a run adds to a log that already has rows, its first row has phase `start`, names the `ts` range of earlier rows it did not write, and names this run in `evidence`. Use `start` for nothing else.

## Where it lives

By default the log is a working file, not committed: `decisions.tsv` in the work folder, or `.audit/<task>.tsv` when several efforts run at once. Commit it only when a reviewer needs the trail to trust the result.

## Rules

- Append only. A wrong call gets a new row that supersedes it. Never edit or delete a row.
- Prefer evidence a committed script produced over a one-off.

## Before handing back

1. **Audit against what happened.** Walk this run's rows against the transcript or your own record of the run. Every row maps to a real decision or action, and its evidence resolves and shows what the row claims. A fork or pivot that shaped the work but is missing is a gap; add it. Fix the log with superseding rows, never by editing.
2. **Get a second look.** Start a read-only subagent at the best independence level the harness allows (see `../nstack/references/harness.md`). It reads the trail and flags decisions with weak or missing evidence, verification claimed without proof, risky choices, and gaps a skim would miss. It does not redo the work.
3. **End the reply with an "Attention" section.** First line: `reviewed by <model>, <independence level>`. Then each flag, pointing at rows. "No flags" is a valid result.
