# Feature

**You own the design. Plan, delegate, verify.**

1. Trace the affected code.
2. Run **architect** for the shape. Name the data shape and its organizing structure (model the domain): a state machine over booleans, a table over branches, a typed model over repeated shape assumptions.
3. Write the throughput checkpoint as four todo items. A dimension that does not apply keeps its item as `n/a: <reason>`.
   - **Blocking first steps.** What must land before anything fans out.
   - **Independent workstreams.** Disjoint files or layers that can run in parallel.
   - **Shared mutable state.** Split the target by default (separate before serializing shared state).
   - **Smallest safe decomposition.** If one worker is best, say why.
4. Delegate the code to a subagent on the `builder` role with file paths, the named data shape, and success criteria. When the code admits several valid shapes, run **arena** instead. A subagent that writes code never reviews its own diff; you review it.
5. Verify on the surface the user touches. Inconclusive or the wrong surface is not a pass.
6. Rebase into small ordered commits, each green on its own (sequence verifiable units).
7. If the design is contested, run **interrogate** before shipping.
8. Run the common ending from the router.

Code-coupled work goes to one owner who fans out after the blocking phase. Parent-level fan-out is for slices that produce independent artifacts.

**Reply:** what you built, what you chose and why, the throughput checkpoint, open decisions. Use a table for design alternatives.
