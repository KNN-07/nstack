---
name: hackathon
description: Build a demo-ready MVP as fast as possible against a deadline, trading review and polish everywhere except the demo path for speed, while keeping the demo path proven in the running product and secrets out of git. Use for /hackathon, "hackathon mode", "MVP by tonight", "demo in 6 hours", "as fast as possible", or "quick and dirty prototype I can show".
---

# Hackathon

**You own the demo, not the codebase.** Success is one path that works in front of people at the deadline. Everything off that path is either cut, faked or left rough, and you say which.

Other nstack skills live at `../<name>/SKILL.md`. Templates live in `templates.md` in this folder.

## What never bends

- **The demo path is proven in the product.** You walk it in the running app before calling any slice done (level 5 on the **prove-it** ladder). Unit tests are optional; seeing it work is not.
- **No secrets in git.** `.env` is ignored from the first commit. Real keys never appear in code, logs or the README.
- **Nothing outward without the user's words.** Deploying, creating a public repo, posting, sending messages, taking real payments or touching real user data each need the user to say so. "Deploy it" in the prompt covers demo deploys to the host they name, or a free preview host you name first.

## What changes from nstack

| nstack does | Hackathon does |
| --- | --- |
| Picks a profile from diff size and sensitive paths | Always Fast. The sensitive-path floor is lifted for code that only runs in the demo. Real money, real user data or real credentials still get Standard |
| Asks when a product call blocks | One round of questions at most, at the start. After that, decide and log it |
| Works on branches and opens PRs | Commits to the default branch of its own repo. No PRs, no **file-pr**, no **babysit-pr** |
| **review-loop**, **no-comments**, **blast-radius** | Off |
| **architect** on every boundary | Five minutes on the data shape only, because it is the one thing hard to change mid-hackathon |
| Tests to the repo's bar | A test only where it is faster than clicking through by hand |

## The clock

Get the deadline from the prompt. Without one, assume four hours and say so. Plan against the time box, and announce each checkpoint in one line.

1. **Brief** (first 5 percent). Write `HACKATHON.md` from `templates.md`: the pitch in one line, the user, the demo path click by click, at most three must-haves, a cut list scored by impact times confidence divided by effort, the stack, and the fakes plan. If the prompt leaves out something that changes what gets built, ask everything in one message, with your pick for each, then go. If the user already said "just build", do not ask.
2. **Skeleton** (by 15 percent). Run `../greenfield/references/scaffold.md`, fast variant: no CI, no nstack config. Pick the stack you can build fastest in and a hosted service over anything self-built: managed auth, a hosted database or SQLite, a UI kit. Quick-pass `../greenfield/references/search-first.md` before writing any utility. If deploy is granted, deploy the skeleton now, so deploy problems surface early.
3. **Build** (to 70 percent). Build the demo path first, then must-haves in cut-list order, one thin vertical slice at a time: build it, walk it in the browser, commit to the default branch.
   - **Parallel work.** When two or more slices touch disjoint files, freeze the shared contract first (types, API routes and payloads, seed data) in one commit. Then fan out with **swarm** or **run-plan**, each worker in its own worktree on the `worker` role, and merge back yourself.
   - **Fakes.** Seed data, a mocked login, a hardcoded config, a stubbed third party: all allowed. Log each one in `HACKS.md` as you add it.
   - **The 15-minute rule.** Stuck on one thing for 15 minutes: fake it, cut it, or pick a library. Log the choice.
   - **A broken build** gets the smallest fix that turns it green. No refactor while it is red.
4. **Freeze** (70 to 85 percent). No new features after 70 percent. Polish the demo path only: run **design-direction** on its screens, design its empty, loading and error states, and make the seed data tell the story of the pitch. With time left, run **eval-loop** on the demo path, three iterations at most.
5. **Ship** (last 15 percent). Write the README (what it is, run it in one command, the demo steps) and `DEMO.md` from `templates.md`: the click path in 60 to 120 seconds, what to say at each step, and a fallback if the live demo fails. Record the fallback with **demo-kit**: a demo video of the demo path, and the pitch deck when the event wants one. Deploy if granted. Then clone the repo fresh, run it from the README alone, and walk the demo path one last time.

Keep `HACKATHON.md` current: tick must-haves, move items to the cut list when they slip.

## After the hackathon

To keep the project, run **greenfield** on it starting at phase 4, Scaffold: add the full checks and CI around the existing code, turn each `HACKS.md` line into a task in a **write-plan** plan, run **launch-check** before real users arrive, and from then on work through **nstack**.

**Reply:** the demo URL or run command, `DEMO.md`, the video and deck paths, what is real and what is faked (from `HACKS.md`), what was cut, and the time used against the time box.

The speed rules adapt ECC's orch-build-mvp (thin vertical slices), contract-first (freeze the contract before parallel work), product-lens (impact, confidence and effort scoring) and build-error-resolver (smallest fix to green), by Affaan Mustafa, MIT.
