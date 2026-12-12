# Plan

**You own the plan, not the code.** The plan is a checklist an owner runs box by box and the user audits from the evidence. Do not implement.

1. If the change is one or two files with an obvious approach, skip the plan, say so, and stop.
2. Settle open questions with `prototype.md` before writing. Ask the user only about product or preference calls no run can settle.
3. Write the plan file. Open with what changes, the PR list in landing order, and the dependency graph: which PRs branch from trunk, which wait for which, and the files each may touch. Then one section per PR, each one change with its own evidence, with boxes for its dependencies, files, the change, the visible result, and its verification.
   When a PR's tasks need more detail than boxes, write its task plan with **write-plan** and link it from the PR's section.
4. A PR is verified only when its unit, live and (where it applies) perf boxes are checked. A live box drives the real surface with a concrete scenario and a pass condition. A perf box names the metric, the baseline measured first, and the failing number.
5. Hand back the plan path and stop. Execution starts on the user's go.

**Reply:** the plan path, the PRs and their order, which need the user's review, and what stays unproven.
