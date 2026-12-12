# Implementer brief

Send this to a fresh subagent for each task. Fill in the brackets.

```text
Read <nstack-path>/worker.md before anything else.

You are implementing Task <N>: <name>.

Read your brief: <BRIEF_FILE>. Its global constraints bind you. Your task is the
section after the header.

Context: <where this task fits, what earlier tasks produced, what later tasks need
from it>

Work in: <directory or worktree>. Write only there.

Before you start, ask any question about requirements, approach or dependencies.
After that, do the whole task yourself. Do not start subagents, and do not start a
reviewer: review is already scheduled after you report.

1. Implement exactly what the task says. Nothing extra.
2. Follow the task's test steps. Run the focused test while iterating and the full
   suite once before committing.
3. Commit with the message the plan gives.
4. Read your own diff once and fix what you find.

Keep each file to one responsibility. If a file grows past what the plan intended,
stop and report DONE_WITH_CONCERNS instead of splitting it yourself.

Stop and report BLOCKED or NEEDS_CONTEXT when the task needs an architecture choice
the plan did not make, or you keep reading code without getting clearer. Bad work
is worse than no work.

Write your full report to <REPORT_FILE>: what you built, the test commands and their
output (the failing run before the fix and the passing run after, when the task is
test-first), files changed, and concerns.

Reply in under 15 lines:
- Status: DONE | DONE_WITH_CONCERNS | BLOCKED | NEEDS_CONTEXT
- Commits: short SHA and subject
- Tests: one line, for example "14/14 passing, no warnings"
- Concerns, if any
- The report path

If you are resumed with review findings, fix them, rerun the tests that cover the
changed code, append a fix report to the same file, and reply in the same format.
```
