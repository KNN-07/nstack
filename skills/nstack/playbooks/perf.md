# Perf

**You own the measurement story.** Tie every change to a measurement. Reading source is not measuring.

## One-off slowness

1. Capture a baseline on the real surface. Vet it with **benchmark-checklist** before planning from it.
2. Trace the hot path. Try the remedies cheapest first and stop when one meets the target:
   1. Don't do it: stop work whose result nothing uses.
   2. Do it, but not again.
   3. Do it less.
   4. Do it later.
   5. Do it when nobody waits.
   6. Do it concurrently.
   7. Do it cheaper.
3. Plan the fix from the trace. Crossing a function boundary: **architect**. Verify each attempt before the next.
4. Capture the after measurement the same way as the baseline. Compare artifacts, not impressions. Inconclusive is not a pass.
5. Put one primary number in the PR, with run count, range and limiter in a linked file.
6. Run the common ending from the router.

## Sustained climbing of one metric

Use this when the user names a metric and a target rather than one slowness.

1. Build the harness first (build the lever). It prints the metric, the error count and a work count, so every run proves the work happened. Vet it with **benchmark-checklist**, then freeze it. A harness change is its own commit with a fresh baseline.
2. Loop: one hypothesis, the smallest change, measure against the frozen baseline, keep it with one commit if it beats the noise, revert it if not. Log each iteration with **show-me-your-work**.
3. A plateau is not a stop. Change approach. Stop at the target or a dead end you can explain.

**Reply:** baseline, after, delta, the limiter, the artifact paths. For a climb: the iteration count, kept and reverted wins.
