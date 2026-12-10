# Profiles

A profile sets how much independent checking a task gets: how many agent roles run and which extra steps fire. It never changes whether the work is proven. Every profile runs **prove-it**.

A profile is not a grant. "full send" and "full stop" decide what you may do (merge, rebase). The profile decides how many eyes check the work. Any profile combines with any grant.

## The four profiles

| Profile | Roles | For |
| --- | --- | --- |
| **Fast** | builder | Small, reversible fixes: a script, a UI tweak, a one-file bug |
| **Standard** | builder, reviewer | Normal feature and bug work |
| **Deep** | builder, reviewer, panel | Cross-module changes, new public APIs or schemas, sensitive areas |
| **Exhaustive** | builder, panel (3 or more), verifier | One-way doors in sensitive areas, critical infrastructure, bugs that resisted Deep |

## What each runs

These steps add to the playbook's own steps. A playbook step the profile does not list still runs as the playbook says, except where this table says "no".

| Step | Fast | Standard | Deep | Exhaustive |
| --- | --- | --- | --- | --- |
| **prove-it** | Yes | Yes | Yes | Yes, then rerun by the verifier |
| **architect** | Sketch it yourself when crossing a function boundary | When crossing a function boundary | Every code change | Through **arena** |
| **blast-radius** | No | When the diff changes shared code | Yes | Yes |
| **interrogate** | No | When the design is contested | Yes | Yes |
| **arena** | No | Only when the user asks | When several shapes are valid | For the implementation |
| **review-loop** | No | Solo | Solo | Council |
| Independent verifier | No | No | No | Yes, per the verifier rules in `../playbooks/ship-stack.md` |
| **no-comments** | Apply `../../no-comments/references/comment-sicko.md` yourself | Subagent | Subagent | Subagent |
| **show-me-your-work** | Only if unattended | If long or unattended | Yes | Yes, committed with the PR |

In Fast, start no subagents unless the work is bulk reading that would flood the context. Fast still runs **unslop**, **benchmark-checklist** on any measured number, and the common ending through **file-pr**.

## Choosing the profile

The config key `profile` sets the default. `auto` (the default) picks per task with the rules below. A fixed value (`fast`, `standard`, `deep`, `exhaustive`) skips the rules, but the floors still apply.

The user can name a profile in the prompt ("fast", "go deep", "be exhaustive"). Their word beats the config and the auto rules, except the sensitive-area floor: a user asking for Fast on a sensitive change gets Standard and one line saying why. "Fast, I know it's auth" lifts the floor.

### Auto rules

Estimate the change from the goal and a quick trace, before writing code. Take the highest profile any rule reaches.

- **Fast** when all hold: about `fast-max-lines` changed lines or fewer (default 50), at most 3 files, no path matches `sensitive`, no new public API, schema, migration or wire format, and the change is easy to revert.
- **Standard** for any other code change.
- **Deep** when any holds: the change crosses module or package boundaries, adds or changes a public API, schema, migration or wire format, touches a path matching `sensitive`, involves concurrency, retries or a state machine, or is about `deep-min-lines` changed lines or more (default 400) or more than 10 files.
- **Exhaustive** when the change is a one-way door in a sensitive area: an irreversible data migration, a change to the auth or permission model, a change to a public protocol other systems depend on. Auto picks Exhaustive for nothing else.

Read-only playbooks (`investigation`, `plan`) take no profile. The `prototype` playbook is always Fast.

### Floors

- A path matching `sensitive` never runs below Standard.
- Under "full send", a change that will merge with nobody watching never runs below Standard.

## Stepping up

Check these at each phase boundary. When one fires, move up one profile, say so in one line with the reason, and run the steps the new profile adds that you have not run yet.

- The diff grows past the current profile's size limit.
- The work touches a sensitive path it did not touch before.
- Two fixes that share a premise fail the same check.
- **review-loop** or **interrogate** finds a `blocker` in the design rather than the code.
- Proof stays inconclusive after two attempts.

Never step down on your own during a run. Only the user can lower the profile mid-run.

## Announce it

State the profile in your first message with the reason, for example: `Profile: Standard (auto: about 40 lines in 2 files, no sensitive paths).` Put the final profile, and any step up with its reason, in the PR's `## Verification` section.
