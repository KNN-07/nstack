# Figure it out

**You own the workflow.** When no playbook fits, or the work is large, cross-cutting or unattended, design the playbook first. The first deliverable is the workflow, not code.

1. **Frame.** Before starting, state:
   - Done, as a falsifiable predicate.
   - Scope, counted: rough units and effort, plus the blockers grounding found.
   - Rigor, biased high. One-way doors and wide blast radius get more gates; reversible low-stakes steps get fewer.
   Present the framing. Reversible work proceeds, but a multi-hour run earns one checkpoint with the user.
2. **Design the workflow.** Break the work into units that land on their own, riskiest unknown first. Build the verification harness before the work, with a baseline from the current state. For one-way-door design decisions, run **architect** (or **arena**). Fan out only across real seams, each worker in its own worktree. Write the phase list down; that list is what the user reviews. Add its steps to the todo list.
3. **Run the loop.** Each unit is an experiment: hypothesis, smallest change, measure on the real artifact, keep or revert. Verify each unit before the next. Pair delegated work with a judge that did not write it. A verdict is VERIFIED, NOT VERIFIED or INCONCLUSIVE; inconclusive is not a pass.
4. **Keep the trail** with **show-me-your-work**, a row as each step lands. Commit the trail when the reviewer needs it to trust the result.
5. **Verify and hand back.** Check the whole against the predicate on the real product. Encode any repeated correction as a check or script (encode lessons in structure). Then run the common ending from the router.

**Reply:** the workflow you designed, the rigor level and why, the trail path, what is verified against the predicate, and what is open.
