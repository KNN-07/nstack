---
name: prove-it
description: Get direct proof that a change works before calling it done, using the strongest evidence the change allows, and record it for the PR. Use before declaring any task done, before filing a PR, or when the user says "prove it".
---

# Prove it

Proof is evidence you observed yourself in this task: command output, a reproduction, a screenshot, a measured value. A self-report, a cached result, a green mocked test, or "it compiles" is not proof.

## How sure are you

For each change in the diff, and for the one fact its safety rests on, get as far down this ladder as the change allows. Record where you stopped.

1. **Said so.** Worth nothing on its own.
2. **Pointed at it.** A real `file:line`, or the dependency's own source at its pinned version.
3. **Walked it.** You traced the failure step by step and showed it cannot happen.
4. **Ran it.** A script or test that calls the real code and fails loudly if you are wrong.
5. **Saw it in the product.** You reproduced the behavior in the running app, CLI or service.

Behavior changes need 4 or 5. UI and runtime behavior need 5: run the app and look. Refactors need an equivalence check at 4.

## Methods, strongest first

- Reproduce the original failure, apply the fix, and watch the same reproduction pass.
- Run the checks the repo's CI runs: typecheck, lint, tests for the touched paths.
- A temporary test that fails before the fix and passes after is valid proof. Delete it before committing unless it clears the repo's testing bar, or, if the repo has none, guards a realistic user-facing regression that types, lint and existing tests miss.
- For a measured claim, run **benchmark-checklist**.
- For a change whose blast radius worries you, run **blast-radius**.

When a check passes too easily, suspect the observation method before the system. If you cannot find a way to prove a change, you do not have full confidence: say so, and under a "full send" or "full stop" grant ask the user per the router's rules.

## Testing permission

A "full send" or "full stop" request is permission for the test methods proof needs, even where a project file says to ask first: browser automation, computer use, simulators, devices, running the app or a dev server, screenshots. Rules about how to test still apply, and so does the repo's bar for keeping permanent tests. The grant covers only tests this task needs. It never covers production changes, deleting data, or a harness approval prompt.

## Record it

Write the proof where the PR can use it:

```text
Verification
Profile: <name> (<why>; any step up and its reason)
- <change>: <method>, <level reached>. <command or artifact>: <result>
Tests kept: <names, or "none">
```

Proof does not scale with the profile. Fast needs the same ladder level as Exhaustive.

Attach screenshots when they help and you have a way to upload them. Put long logs in a file and link it.

**Reply:** each change, the level reached, and the evidence. Name anything left unproven.
