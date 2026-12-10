---
name: swarm
description: Fan out N parallel workers across slices or races, collect them, and return one aggregated report. Use for "swarm this", parallel coverage, audits across many packages, races between approaches, or verification gauntlets.
---

# Swarm

Put these phases in the todo list first: Frame, Fan out, Aggregate, Report.

## A. Frame

1. State the done condition and the report the swarm returns.
2. Choose the shape: partition into slices, race N workers on identical briefs, or both. For a race, declare the rule before starting: `first pass`, `rank all`, or `best-of`.
3. Workers run on the `worker` role unless the task needs judgment. For a model race, name each arm's model up front.
4. Give each writing worker its own worktree or output path. When workers verify or measure commits, each brief names the exact SHAs; a measurement brief also names the method (sample count, what one sample is, order).

## B. Fan out

Start all workers at once. Each brief stands alone: goal, scope, its exact slice or race arm, how to verify, and what to report. Reports use `PASS`, `ISSUES` or `BLOCKED` with evidence. A worker that can prove a defect lists every defect it can prove, not only the first. If one drops out, continue and note it. On a harness without subagents, run the slices one after another and keep each result in its own file.

## C. Aggregate

Read the results. Drop a result that does not record the SHAs and method its brief named, and rerun that worker once; after a second miss, record a gap. A gap is not a pass. For coverage, every slice needs a result. For a race, apply the declared rule. Never paste raw worker output.

## D. Report

One report: a results table, one line per issue, gaps and dropouts, and the race rule when one was used.
