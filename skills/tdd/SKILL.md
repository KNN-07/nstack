---
name: tdd
description: Fix a bug test-first when there is a cheap local test path, with a focused regression test that fails before the fix and passes after. Use when the user asks for TDD or a regression test, or the bug has an obvious cheap test target. Skip when the test path is unclear, expensive or integration-heavy.
---

# TDD bug fix

Make the broken behavior executable before changing production code.

1. **Understand the bug:** intended behavior, current behavior, the affected path, the smallest observable reproduction.
2. **Choose the narrowest check** already used for that code path: unit, component, integration or regression test. With no practical test path, do not build one from scratch; go to the fallback below.
3. **Write the failing test first.** The smallest test that would have caught the bug, encoding intended behavior, not the current implementation.
4. **Run it before fixing.** Confirm it fails for the intended reason. If it passes or fails for another reason, fix the test first.
5. **Fix** with the smallest production change that meets the intended behavior.
6. **Rerun it** and confirm it passes. Run nearby checks.

Commit the failing test before the fix so history shows the order. Keep the test only if it clears the repo's testing bar.

## When a failing test is impractical

Use the closest executable check: a script, a manual repro command, browser automation, a snapshot comparison, a log assertion. Prefer no new test over a bad one: a test of mocks, of implementation details, of timing or global state, or one that would be deleted right after proving the fix.

## Guardrails

- Never change a test to match a wrong implementation.
- Never weaken an assertion unless the expected behavior really changed, and say why.
- Keep the test on the bug. No broad fixture churn.
- For a flaky bug, make the test deterministic and name the signal it locks down.

**Reply:** the failing-before check and its failure, the passing-after run, and nearby validation. If you could not show failing-before evidence, say why and what you used instead.
