---
name: architect
description: Settle types, signatures and module boundaries before writing code that crosses a function boundary, then stay in the loop while the implementation fills in. Use for "architect this", "design this", or non-trivial work where jumping to code would lock in the wrong shape.
---

# Architect

1. Trace every system the change touches: callers, data it reads and writes, the boundaries it crosses.
2. Name the data shape first. What are the core types, who owns each piece of state, what are the access patterns?
3. Sketch two different shapes: types, signatures, module boundaries, and the caller's code as it would read. Write each as stub code, not prose.
4. Pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know least. When two tie, take the smaller API.
5. Hand the chosen sketch to the implementer as the contract. Review the implementation against it. If workarounds start repeating, redesign instead of patching.

For a large or contested design, run **arena** instead of sketching alone. To stress a chosen design, run **interrogate**.

**Reply:** both sketches, the pick, and the reason in one or two lines.
