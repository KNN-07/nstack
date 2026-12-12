---
name: write-plan
description: Turn an approved design or spec into a task-by-task implementation plan that a builder who has never seen the code can follow, with exact files, interfaces, tests and a dependency graph showing which tasks can run in parallel. Use when there is a design doc or spec for a multi-step build, before writing code, and for "write the plan".
---

# Write a plan

A plan is the set of decisions the implementer cannot make alone: which files, which names and signatures, which values from the spec, which tests prove each task. It is not the code. Write for a capable engineer who has not seen this repo or the conversation.

This skill plans one build. To split a large change into several PRs, use the `plan` playbook in **nstack**, then write one of these per PR or slice.

## Before the tasks

1. **Scope check.** If the spec covers independent subsystems, write one plan per subsystem. Each plan must produce working, testable software on its own.
2. **File map.** List the files to create or change and what each is responsible for. One responsibility per file. Files that change together live together. In an existing repo, follow its patterns.
3. **Vertical slices.** Order the work as thin end-to-end paths, not layer by layer. The first slice is the smallest path a user could walk from start to finish.

## The header

```markdown
# <Name> implementation plan

**Goal:** <one sentence>
**Spec:** <path to the design doc this plan argues from>
**Architecture:** <two or three sentences>
**Stack:** <key languages, frameworks, libraries>

## Global constraints
<one line each, values copied exactly from the spec: versions, limits, naming, copy>

## Review focus
<up to five inputs or failure modes the spec implies but no task tests would catch,
most likely first, each with the behavior a reasonable person expects. Each line
gets a test in the task that owns the code.>

## Dependency graph
<which tasks wait for which, and which can run in parallel because they touch
disjoint files>
```

## Each task

````markdown
### Task N: <component>

**Files:** create `path`, modify `path`, test `path`
**Consumes:** <exact names and signatures from earlier tasks>
**Produces:** <exact names and signatures later tasks rely on>

- [ ] Write the failing test: <test name and its assertions, with the spec's values>
- [ ] Run it and see it fail: `<command>`, expected `<failure>`
- [ ] Implement `<signature>` in `<file>`. <one line on the approach when the test leaves a real choice>
- [ ] Run it and see it pass: `<command>`
- [ ] Commit: `<message>`
````

A task is the smallest unit that carries its own test cycle and could be rejected on its own. Fold setup, config and docs into the task that needs them. A step is done when the implementer can write exactly one reasonable thing from it. Give a function body only for an algorithm the signature and tests do not determine.

Under **hackathon**, tasks keep the files, interfaces and a check command, and drop the test-first steps unless a test is the fastest check.

## Self-review

Run this yourself after writing:

1. **Coverage.** Point to a task for every requirement in the spec. Add tasks for gaps.
2. **Step scan.** Remove lines that decide nothing ("handle edge cases", "add validation", "TBD") and function bodies the tests already determine.
3. **Names.** Every name and signature used in a later task matches where an earlier task defined it.
4. **Review focus.** Each line has a test in the owning task.
5. **Proportion.** A plan longer than the code it describes has written the code. Replace bodies with signatures and assertions.

## Hand off

Save it to config `plan-dir` (default `docs/plans/`) as `YYYY-MM-DD-<name>.md`. Execute it with **run-plan**, which picks subagents per task or inline execution from the dependency graph.

**Reply:** the plan path, the task count, which tasks can run in parallel, and anything the spec left open that you decided.

Adapted from the writing-plans skill in [superpowers](https://github.com/obra/superpowers) by Jesse Vincent, MIT, and the dependency graph from ECC's blueprint skill by Affaan Mustafa, MIT.
