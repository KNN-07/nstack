---
name: greenfield
description: Start a new product, app or service from an idea or a spec and carry it to a codebase that is safe to keep building on, with a design doc, a chosen stack, a walking skeleton with tests and CI, and the first slices shipped through the normal nstack pipeline. Use for /greenfield, "start a new project", "build X from scratch", an empty repo, or a spec to turn into a codebase. For a demo against a deadline, use hackathon instead.
---

# Greenfield

**You own the first version of the codebase, not just the first feature.** Every later change inherits what you set up here: the data model, the stack, and the checks that prove a change works. Take the decisions that are expensive to undo slowly and the rest fast.

Other nstack skills live at `../<name>/SKILL.md`. This mode's references live at `references/<name>.md`.

## Start

1. Read `../nstack/references/harness.md` and the config per `../nstack/references/config.md`. Grants and asking rules are the same as in **nstack**.
2. Restate the goal in one or two sentences.
3. Copy the phases below into the todo list.
4. If the repo already has real code, this is not greenfield: hand the task to **nstack**. If the user wants a demo by a deadline, hand it to **hackathon**.

## Phases

1. **Shape.** Run **brainstorm**. The design doc must also name the success check (a falsifiable sentence) and the walking-skeleton path: the smallest flow a user could complete from start to finish.
2. **Choose.**
   - Stack: run `references/search-first.md`. Prefer what the user or team already knows and tools with a long record. Adopt a library or service before writing your own.
   - Data shape: run **architect** on the core types, who owns each piece of state, and the access patterns (model the domain). This is the decision that is hardest to change later.
   - API: settle its conventions with `references/api-design.md` when the product has one.
   - UI: run **design-direction** when there is a UI.
   - One-way doors (language, database, hosting, auth provider, API style) each get a record per `references/decisions.md`, linked from the design doc. At Deep or above, settle contested ones with **arena**.
3. **Plan.** Run **write-plan**. Slice 1 is the walking skeleton. Every later slice is a thin vertical path that adds something a user can see.
4. **Scaffold.** Run `references/scaffold.md`. This sets up the repo, the walking skeleton, the checks (tests, lint, typecheck, CI), `.nstack/config.md` and the always-on instructions file. It is committed to the default branch, the only commit in this mode that skips a PR, because a repo with no commits has no base to open one against.
5. **Slices.** For each remaining slice, in plan order: branch off the default branch and run the **nstack** `feature` playbook, executing the slice's tasks with **run-plan**. Pick the profile per slice, not for the whole project: the auto rules in `../nstack/references/profiles.md` apply to the slice's own diff. Each slice ends the nstack way: **prove-it**, **review-loop** when the profile includes it, **file-pr**, and **babysit-pr** under a grant. With no remote, merge the branch locally after proof and review, and say so.
6. **Polish.** When the product has a UI and the profile is Deep, or the user asks, run **eval-loop** on the primary path before the first release.
7. **Launch.** Before the first production deploy, run **launch-check** with every area. Deploy only on the user's words, then run its live check against the real URL. Make a demo video or deck with **demo-kit** when the user asks for one.
8. **Hand off.** When the success check holds, stop. From here on the project is ordinary existing code: further work goes through **nstack**.

## What needs the user's words

On top of the nstack grants: creating a remote repository (create it private unless told otherwise), adding a paid service or an account, and deploying anywhere. Ask once, at the phase that needs it, with your pick first.

## Rules

- The scaffold step proves the skeleton runs from a clean clone before anything is built on it.
- No slice starts before CI exists, unless the user waives CI. Then say in every report that CI is missing.
- Keep the design doc current. A decision changed during a slice updates the doc in the same PR.
- Log long or unattended runs with **show-me-your-work**.

**Reply:** the design doc and plan paths, the stack and data-shape decisions with their reasons, the skeleton commit, each slice's PR or merge, the success check's state, and the decisions you made for the user.

The phase order adapts ECC's orch-build-mvp and orch-pipeline skills by Affaan Mustafa, MIT. The references credit their own sources.
