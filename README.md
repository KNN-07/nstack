<p align="center"><a href="https://knn-07.github.io/nstack/"><img src="docs/banner.svg" alt="nstack: rigorous agent work, from first read to merged PR" width="100%"></a></p>

<p align="center">
<a href="https://knn-07.github.io/nstack/"><img alt="Guide" src="https://img.shields.io/badge/guide-knn--07.github.io%2Fnstack-c26157?style=flat-square&labelColor=1a2127"></a>
<a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/github/license/KNN-07/nstack?style=flat-square&color=c26157&labelColor=1a2127"></a>
<img alt="28 skills" src="https://img.shields.io/badge/skills-28-eef0f2?style=flat-square&labelColor=1a2127">
<img alt="12 playbooks" src="https://img.shields.io/badge/playbooks-12-eef0f2?style=flat-square&labelColor=1a2127">
<img alt="4 profiles" src="https://img.shields.io/badge/profiles-4-eef0f2?style=flat-square&labelColor=1a2127">
<a href="https://github.com/KNN-07/nstack/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/KNN-07/nstack?style=flat-square&color=eef0f2&labelColor=1a2127"></a>
</p>

<p align="center">
<img alt="Claude Code" src="https://img.shields.io/badge/Claude_Code-supported-283336?style=flat-square&logo=claude&logoColor=D97757&labelColor=1a2127">
<img alt="Codex" src="https://img.shields.io/badge/Codex-supported-283336?style=flat-square&labelColor=1a2127">
<img alt="Cursor" src="https://img.shields.io/badge/Cursor-supported-283336?style=flat-square&logo=cursor&logoColor=eef0f2&labelColor=1a2127">
<img alt="T3 Code" src="https://img.shields.io/badge/T3_Code-supported-283336?style=flat-square&labelColor=1a2127">
</p>

# nstack

Agent skills for rigorous engineering, from the first read of the code to a merged pull request. nstack merges two skill sets:

- [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan: a router that picks a playbook, 24 engineering principles, and deep skills for understanding, designing, building and verifying a change.
- [tstack](https://github.com/t3dotgg/tstack) by Theo Browne: proof, outside-model review loops, and the pull request pipeline through filing, babysitting and merging.

pstack is strongest before the PR. tstack is strongest after it. nstack joins them into one pipeline and removes every harness-specific tool name, so the same files run in Claude Code, Codex, Cursor, T3 Code, or any agent that reads `SKILL.md` folders.

**Guide:** [knn-07.github.io/nstack](https://knn-07.github.io/nstack/) explains how to prompt it, the grants, the profiles, and every skill.

## Install

macOS or Linux:

```bash
git clone https://github.com/KNN-07/nstack.git
cd nstack && ./install.sh            # every harness found, or: ./install.sh claude codex
```

Windows (PowerShell):

```powershell
cd nstack; .\install.ps1             # every harness found, or: .\install.ps1 claude codex
```

Any other harness: `./install.sh --to <its skills folder>`, or copy `skills/*` there yourself.

| Harness | Installs to |
| --- | --- |
| Claude Code | `~/.claude/skills` |
| Codex | `~/.agents/skills`, the user folder in [OpenAI's Codex docs](https://developers.openai.com/codex/skills). An older Codex that reads `~/.codex/skills` needs `--to ~/.codex/skills` instead. Restart Codex if the skills don't appear. |
| Cursor | `~/.cursor/skills` |

The installer skips a same-named skill it did not install, such as tstack's `babysit-pr`, unless you pass `--force` (`-Force` on Windows). Then ask your agent to run `/nstack-setup`. It finds your harness and models and writes `~/.config/nstack/config.md`.

Requirements: `git`, an authenticated [GitHub CLI](https://cli.github.com), and Python 3 for `pr-wait`.

## Use

Start any non-trivial task with `/nstack` and say what you want and how you will know it is done:

```text
/nstack the export writes duplicate rows when a retry lands mid-run. repro first, then fix and verify.
```

It restates the goal, picks a playbook, copies its steps into a todo list, and runs the other skills as the steps need them. Add a grant in plain words when you want more autonomy:

| Say | You get |
| --- | --- |
| nothing | Work up to an open PR. It stops before merging, force-pushing shared branches, deploying, or deleting data. |
| "full stop" | Proof by any test method, review, PR, babysitting, rebases of its own branch. Stops with the PR ready for you to merge. |
| "full send" | Everything in "full stop", then it merges when the merge gate passes. |

### Profiles

You probably don't want three models reviewing a five-line fix. A profile sets how much independent checking a task gets. Every profile still proves the change works; profiles only change how many agents check it.

| Profile | Roles | What runs on top of the playbook | For |
| --- | --- | --- | --- |
| Fast | builder | Proof only. No subagents, no review loop | Small fixes, scripts, UI tweaks |
| Standard | builder, reviewer | One independent reviewer in a review loop | Normal feature and bug work |
| Deep | builder, reviewer, panel | Architect, blast radius, adversarial review by a panel, then the review loop | Cross-module changes, new APIs or schemas, sensitive areas |
| Exhaustive | builder, panel (3 or more), verifier | Competing implementations (arena), a cross-provider council, an independent verifier, a committed decision log | One-way doors in sensitive areas, critical infrastructure, bugs that resisted Deep |

With `profile: auto` (the default), nstack picks per task from the estimated diff size, the files touched, and whether the change hits a `sensitive` path or a one-way door. It states the profile and the reason in its first message. It steps up during a run when the diff grows, a sensitive path appears, two fixes on one premise fail, or review finds a design-level blocker. It never steps down on its own. Say "fast" or "go deep" in the prompt to override. Two floors hold anyway: sensitive paths and unattended merges ("full send") never run below Standard.

A profile is not a grant. "full send" decides what the agent may do; the profile decides how much checking happens. The rules live in [`skills/nstack/references/profiles.md`](skills/nstack/references/profiles.md).

### Other phrases

Old work: "catch up", "take over", or "modernize". A second opinion: "review loop" (one outside reviewer), "council" (one per provider), or "interrogate" (break it and prove it).

## The pipeline

```text
Route > Understand > Design > Build > Prove > Review > File PR > Babysit > Land
```

pstack's skills fill the first four stages, and tstack's fill the last five. Every code playbook ends the same way: prove it, review it, file it, and babysit it when asked or granted. The Skills table below lists which skill runs at each stage.

## Skills

| Stage | Skill | Use it when |
| --- | --- | --- |
| Route | `nstack` | Any non-trivial task. Routes to one of 12 playbooks. |
| Route | `catch-up` | You return to your own old work. Ends in DROP or CONTINUE. |
| Route | `takeover` | You finish someone else's PR or thread and keep their credit. |
| Route | `modernize` | An old PR needs updating. Ends in MODERNIZE, REWORK or CLOSE. |
| Understand | `how` | You want a walkthrough of how code works. |
| Understand | `why` | You want the reason code is this way, from commits and PRs. |
| Understand | `blast-radius` | You want to know what a change could break, with the safety fact proven. |
| Design | `architect` | Code will cross a function boundary. Two shapes, then a pick. |
| Design | `arena` | You want N attempts, a cross-judge, and the best parts grafted together. |
| Design | `swarm` | You want N parallel workers and one report. |
| Design | `interrogate` | You want models to break a change, keeping only proven findings. |
| Build | `tdd` | A bug has a cheap local test path. |
| Build | `unslop` | Any prose. Runs on every reply. |
| Build | `no-comments` | Before review. Strips comments and fixes what they hid. |
| Prove | `prove-it` | Before calling anything done. A five-level evidence ladder. |
| Prove | `benchmark-checklist` | You measured a number. |
| Review | `review-loop` | The final diff needs independent review until reviewers approve. |
| PR | `file-pr` | Opening a PR: problem first, proof included, under 40 lines. |
| PR | `leaving-pr-comments` | Any comment posted for you. |
| PR | `babysit-pr` | Driving a PR through CI and review bots, with `pr-wait`. |
| Land | `full-stop` | End to end, stopping at the merge gate. |
| Land | `full-send` | End to end, including the merge. |
| After | `show-me-your-work` | Long or unattended work needs an auditable decision log. |
| After | `ketchup` | You want what changed since your last message and what waits on you. |
| After | `reflect` | A finished task holds a lesson worth adding to a skill. |
| After | `correct` | Agents keep making the same mistake. Turns it into a check that fails, not more text. |
| After | `worktree-cleanup` | Disk is filling up. Audits every worktree and removes the merged and abandoned ones, keeping anything with uncommitted work. |
| Setup | `nstack-setup` | First run, or changing models and review seats. |

Playbooks inside `nstack`: investigation, bug-fix, perf, feature, refactoring, prototype, plan, pickup, ship-stack, autonomous-run, pause, figure-it-out.

## How nstack stays harness agnostic

- **Capabilities, not tools.** Skills say "start a subagent" or "ask with the question tool". One file, [`skills/nstack/references/harness.md`](skills/nstack/references/harness.md), maps each capability to Claude Code, Codex, Cursor and T3 Code, with a fallback for any other harness. Adding a harness is one column.
- **Roles, not model slugs.** Skills ask for `builder`, `worker`, `reviewer` or `panel`. Your config maps roles to model names your harness accepts, or `session` for the session's model. No skill hardcodes a vendor.
- **Graceful degradation.** No subagents: steps run inline and say so. No other providers: review runs at a lower, labeled independence level (`cross-provider`, `cross-model`, `fresh-context`) and never pretends to be more. No question tool: the agent takes the safe path and asks in its final message.
- **Standard skill folders.** Each skill is a folder with a `SKILL.md` that has only `name` and `description` in its front matter, so any harness that reads Agent Skills can load it.
- **Cross-platform scripts.** `pr-wait` runs on Linux, macOS and Windows. The decision-log helper ships as `log.sh` and `log.ps1`.

## What nstack took from each

| Area | From pstack | From tstack | nstack |
| --- | --- | --- | --- |
| Rigor | A reasoning budget for each model's effort | | Four profiles that set how many agents and checks run, picked per task |
| Routing | `poteto-mode`, playbooks, principles | Trigger phrases ("full send", "catch up") | Router plus playbooks; the phrases still work |
| Autonomy | Never block on reversible work | Explicit grants for merge and force-with-lease | Three named grant levels in one table |
| Proof | Prove it works, blast-radius evidence ladder | Repro before and after, throwaway tests, `Tests kept: none` | `prove-it`: one ladder, one record format |
| Review | `interrogate`: only proven findings | `sol-loop` budget and ledger, `council` scores | `interrogate` to find, `review-loop` to fix and loop, solo or council |
| PR text | Conventional title, fixed headings, 40-line cap | Lead with the problem, model line | Problem-first `## Why`, fixed headings, cap, model line |
| Babysitting | Modes, conflicts then threads then CI, skeptical bot triage | `pr-wait`, keep the PR small, rate-limit fallbacks | Both. Rebases only under a grant |
| Landing | Stack shipping with independent verdicts | Merge gate for one PR | `full-send` for one PR, `ship-stack` for stacks |
| Resuming | Session pickup from the trail | Catch-up, takeover, modernize dispositions | `pickup` decides if work should exist, then resumes |
| Comments | | Attribution note | `leaving-pr-comments` on everything posted |

Left out on purpose: Cursor-only automations (benny, Bugbot setup, cloud agents), the TypeScript and formal-verification skills, transcript-mining skills that depend on one harness's file layout (`recall`, `automate-me`, `no-prose`), and the video catch-up. Add any of them back as their own skill folder.

pstack's `autopilot-full` and `autopilot-stack` are also left out. They run many PRs in parallel, one owner agent each, with a swarm verifying each head before merge and a root agent auditing them every hour. That depends on Cursor cloud agents and a long-running supervisor loop, which most harnesses don't offer in a portable way. To get most of the benefit, start one nstack session per independent task, each with "full stop" in its own worktree, then land them yourself or with `ship-stack`.

## Make it yours

Put personal settings in your config file, not in the skills, so you can update nstack without losing them. Edit the playbooks to match how your team works. When a lesson repeats, run `/reflect`.

## License

MIT. See [LICENSE](LICENSE). Portions are adapted from pstack (Copyright Lauren Tan) and tstack (Copyright Theo Browne), both MIT.
