---
name: benchmark-checklist
description: Vet a performance number (limiter, tuning, limits, errors, repeatability, relevance, and whether the work happened) before you report or act on it. Use when you run a benchmark or report a speedup or regression you measured.
---

# Benchmark checklist

Answer each question with evidence from a run, not a guess about the code. For a quick ballpark the user asked for, one run is enough: still check questions 4 and 7, and say it is one run. A choice between options is never a ballpark.

## Before running anything

- Write the claim you expect to make in shipping words: "export is 30% faster at p50 on the 60k-row dataset". The questions test that sentence.
- Read the measurement script. Note what it times, counts and ignores.
- Check machine load (`uptime` and `nproc` on Linux and macOS; Task Manager or `Get-CimInstance Win32_Processor` on Windows). If the machine is busy and you cannot stop the load, interleave the sides and say so.

## The questions

1. **Why not double?** Name the limiter. Profile in a run you do not report, because profilers slow the work. Use per-process CPU, a runtime profiler, I/O wait and syscall counts, then map the hot spot to source. Watch the load generator: if it saturates first, you measured the load generator.
2. **Was it tuned?** Run every side the way production runs it: release builds, production flags, pools, caches, the same versions and data. If one side runs on defaults, you compared configurations. Tune and remeasure before picking a winner.
3. **Did it break limits?** Do the arithmetic against disk, network and core limits, and against the share of time the changed piece took. Removing 10% of the work makes the run at most about 11% faster. A result past a limit measured something else.
4. **Did it error?** Count failures and non-success responses, and check outputs are correct, not just present. Rejections are fast; timeouts and retries are slow.
5. **Does it reproduce?** At least 5 runs per side, alternating A, B, A, B. Report the median and range. A gap smaller than the run-to-run spread is no measurable difference.
6. **Does it matter?** Next to a micro result, measure the end-to-end path a user waits on, with realistic sizes and concurrency, and report the micro result as a share of it.
7. **Did it even happen?** Confirm the work ran inside the timed region: the request arrived, the rows were written, the result was used. Lazy code and timeouts produce numbers for work that never happened.

## Report

- Lead with the verdict: faster, slower, no measurable difference, or inconclusive.
- Give the number with its unit, run count, range and limiter: "p50 41 ms to 33 ms, median of 7 runs per side, range 32 to 35 ms after, bound by JSON parsing on one core."
- Call it inconclusive when you cannot name the limiter, a side ran untuned, or you could not check questions 4 and 7. Name the gap.
- A PR gets one primary number. Put runs, range and limiter evidence in a linked file.
