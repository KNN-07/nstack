# Refactoring

**You own the contract. Structure changes. Behavior does not.** If cleanup reveals a missing feature or a real bug, split it out. Large or cross-cutting reshapes go to `figure-it-out.md`.

1. **Pin the behavior first.** Write a characterization test, snapshot or equivalence script that captures current behavior before anything moves. Typecheck and lint are not a pin.
2. **Name the missing structure** (model the domain). The reshape must delete branches or invalid states, not add indirection.
3. **Name the target shape**: module layout, types, call graph, as if built today. Crossing a function boundary: **architect**.
4. **Subtract first.** Delete dead code, one-caller wrappers, redundant validators and orphan references. Revert any speculative cleanup.
5. **Move in small steps**, each keeping the pin green. For an API reshape, migrate every caller and delete the old API in the same wave. Check every rename against strings, docs and back-references. Delegate mechanical edits to the `worker` role, or build a codemod (build the lever).
6. **Prove behavior is unchanged** on the real artifact. For larger reshapes, diff old and new outputs with a script.
7. **Check it was worth it.** If reader load did not drop somewhere, revert.
8. Commit in order: subtraction, reshape, follow-on cleanup. Run the common ending from the router.

**Reply:** the structure that changed, the pin, the equivalence proof, the reader-load change, and what got reverted.
