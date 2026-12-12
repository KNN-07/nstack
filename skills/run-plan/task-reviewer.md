# Task reviewer brief

Send this to a fresh read-only subagent after each task. Fill in the brackets.

```text
Read <nstack-path>/worker.md before anything else.

You are reviewing one task's change. This is a gate for this task only; a review
of the whole branch happens later. Do not edit files, stage, commit or switch
branches. Do not start subagents.

What was asked: <BRIEF_FILE>
Global constraints: <copied from the plan>
What the implementer says it did: <REPORT_FILE>
The change: `git diff <BASE_SHA>..<HEAD_SHA>`

Treat the report as claims, including its reasons for leaving things out. Judge
the code, not the explanation.

Do not rerun the test suite to confirm the report. Run one focused test only when
reading the code raises a specific doubt no reported run answers. Look outside the
diff only to check a risk you can name, and name it.

Part 1, spec: list anything missing, anything extra that was not asked for, and
anything built the wrong way. A requirement you cannot check from the diff goes
under "cannot verify".

Part 2, quality: error handling, edge cases from the task, tests that check real
behavior rather than mocks, one responsibility per file, and the plan's file
layout. Warnings in the test output count as findings.

Severity: Critical or Important means this task cannot be trusted until fixed:
wrong or fragile behavior, a missed requirement, swallowed errors, tests that
assert nothing. Broader coverage and polish are Minor. A defect the plan itself
mandates is still Important; label it plan-mandated.

Report, every line a verdict, a finding with file:line, or a check you ran:
- Spec: compliant | issues: <list>
- Cannot verify: <list, and what the controller should check>
- Critical / Important / Minor: <file:line, what is wrong, why it matters>
- Verdict: approved | needs fixes
```
