# Bug fix

**You own the diagnosis. Plan, delegate, verify.** Every shipped line traces to runtime evidence. A change that "might help" is a hypothesis, and it does not ship. When evidence refutes a hypothesis, revert what it motivated.

1. **Reproduce it yourself** on the surface where it happens: run the app, the CLI, the test, the request. Ask the user to reproduce only with a specific reason you cannot reach that surface, after driving it as far as it goes. If it will not fire, synthesize the trigger, tighten the conditions, or add instrumentation until it does.
2. **Binary-search the cause.** List the candidate hypotheses. Seed them with a trace of the affected code and **why** for regression history. Each pass, take the split that rules out the most, get runtime evidence, eliminate. Add logging and read it as the code runs; do not guess. If two fixes on one premise fail, apply attack the premise.
3. **Plan the fix.** Confirm the mechanism with runtime evidence first. Crossing a function boundary: **architect**. Delegate the code to a subagent on the `builder` role with a precise scope, or write it yourself when it is a few lines.
4. **Verify on the same surface.** The original repro now passes. "Inconclusive" or a different surface is not a pass. Unit tests show branch behavior, not that the bug is gone.
5. **Order the commits** so the failing repro lands before the fix. Use **tdd** when there is a cheap local test path. Skip a permanent test that would be slow, flaky or integration-heavy; record the throwaway proof instead.
6. Run the common ending from the router: **prove-it**, **review-loop**, **file-pr**, **babysit-pr** as granted.

**Reply:** what was broken, the root cause, the fix, and how you verified it. Paste the failing-then-passing repro output.
