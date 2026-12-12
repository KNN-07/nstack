---
name: eval-loop
description: Raise the quality of a running app or UI by looping a generator agent against a separate, strict evaluator that uses the live product, scores it on a rubric and writes feedback, until the score clears a threshold or plateaus. Use for "polish this", "make it not look AI-generated", an MVP whose demo path must hold up, or when the user asks for a generator and evaluator loop.
---

# Eval loop

Agents grade their own work too kindly. A separate evaluator, told to be strict and made to use the real product, is easier to build than a builder that critiques itself. This loop separates the two roles.

It costs many more agent runs than one build. Use it when quality on a running surface matters: a demo path, a landing page, a product's first screen. Use **review-loop** for code review of a diff and **prove-it** for whether a change works at all.

## Frame

1. **Spec.** Write `.nstack/eval/spec.md`: what the product must do, the user flows to test step by step, and the design direction from **design-direction** if there is UI. Reuse an existing design doc instead of rewriting it.
2. **Rubric.** Copy `rubric.md` from this folder to `.nstack/eval/rubric.md` and adapt the criteria and weights to this product. Three to five criteria, each with what a 3, a 6 and a 9 look like here.
3. **Mode.** `live` drives the running app through a browser (see "Drive a browser" in `../nstack/references/harness.md`). `screenshot` captures pages without driving them. `code` runs the build, tests and lint for a product with no UI. Record the mode the evaluator actually reached, not the one you asked for.
4. **Limits.** Threshold (default 7.0 of 10), max iterations (default 5, 3 under **hackathon**), and the plateau rule: stop after two iterations that each gain under 0.3.
5. Add `.nstack/eval/` to `.git/info/exclude`.

## Loop

Each iteration:

1. **Generate.** A builder subagent with `generator.md` reads the spec and the newest feedback file, fixes the issues in order of severity, commits, and leaves the app running at a known URL.
2. **Evaluate.** A fresh read-only subagent with `evaluator.md`, on the `reviewer` role, from another provider when you can, uses the app, scores it and writes `.nstack/eval/feedback-NNN.md`. It never fixes anything, and it never judges fixes it suggested itself.
3. **Decide.** Pass when the weighted score meets the threshold and no Critical issue is open. Stop at the plateau or the iteration cap and report what is left. A score that jumps to a pass on the first iteration means the rubric is too lenient: tighten it and evaluate again.

On a harness without subagents, run each role as its own pass and keep the roles apart in separate files. Label the evaluation `self-review`; it is weaker and the report says so.

## Finish

The last passing state is the result. Its proof for **prove-it** is the final feedback file plus the screenshots it names. Delete `.nstack/eval/` after the work lands, or keep the final feedback file if the PR needs it.

**Reply:** the score per iteration, the final verdict, the evaluation mode reached, open issues, and the path to the last feedback file.

Adapted from ECC's gan-style-harness skill and its gan-planner, gan-generator and gan-evaluator agents by Affaan Mustafa, MIT. ECC credits the design to Anthropic's post on harness design for long-running application development.
