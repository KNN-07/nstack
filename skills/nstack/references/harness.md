# Harness map

nstack skills name capabilities in plain words. This file maps each one to a tool. Read it once per session, find your harness, and use that row. When a harness offers a better native tool than the one listed, use it and say so.

If your harness is not listed, use the "Any harness" column. Never invent a tool name. Check what your session actually lists.

## Capabilities

| Capability | Claude Code | Codex | Cursor | T3 Code | Any harness |
| --- | --- | --- | --- | --- | --- |
| Run another nstack skill | Read `../<name>/SKILL.md` and follow it | Same | Same | Same | Same |
| Keep a todo list | `TodoWrite`, or the task tools the session lists | `update_plan` | The todo tool | The plan tool the session lists | Keep the list in your reply and update it at each phase |
| Start a subagent | `Agent` | Its subagent feature, when the session lists one | `Task` | `delegate_task` (resolve models with `orchestrator_capabilities`) | Run the step yourself and say `ran inline` |
| Read-only subagent | `Agent` with `subagent_type: "Explore"`; also say "do not edit files" in the brief | Say "read only" in the brief | `Task` with `readonly: true` | `delegate_task` with `role: "review"` | Say "read only" in the brief and check `git status` after |
| Isolated writer | `Agent` with `isolation: "worktree"` | Give it its own `git worktree` | `environment: "cloud"` or its own worktree | Its own worktree | `git worktree add <path> -b <branch>` and point the brief at it |
| Ask the user | `AskUserQuestion` (absent in `-p` mode: ask in plain text) | `request_user_input` | `AskQuestion` | The question tool the session lists | Open the final message with the question and take the safe path |
| Wait on a PR | `Monitor` running `pr-wait`, `timeout_ms: 3600000` | `pr-wait` as one long command | `pr-wait` as one long command | `watch_pull_request`; `unwatch_pull_request` before you stop | `pr-wait` as one long command |
| Drive a browser | A browser MCP the session lists (Playwright, Chrome), else `npx playwright` | `npx playwright` | Its built-in browser tool, else `npx playwright` | The browser tool the session lists, else `npx playwright` | `npx playwright screenshot <url> <file>`; `curl` for APIs. Say which you reached |
| Create a remote repo | `gh repo create <name> --private --source . --push` | Same | Same | Same | Same; only when the user asked for a remote |
| Mark a thread done | None; say it in the reply | None; say it in the reply | None; say it in the reply | `t3_thread_organize` with `settle` | Say it in the reply |
| Run in the background | `Bash` with `run_in_background` | A long-running command | A background terminal | Its background command tool | Run in the foreground; `pr-wait` ends on its own |
| Skill folders | `~/.claude/skills/`, `.claude/skills/` | `~/.agents/skills/`, `.agents/skills/` (releases before that: `~/.codex/skills/`) | `~/.cursor/skills/`, `.cursor/skills/` | The folders of the agent it runs | Whatever folder the harness reads skills from |
| Past transcripts | `~/.claude/projects/<workspace path with / and . as ->/*.jsonl` | `~/.codex/sessions/` | `~/.cursor/projects/<slug>/agent-transcripts/` | Ask the user | Ask the user; never read another workspace's |
| Always-on instructions | `CLAUDE.md` | `AGENTS.md` | `.cursor/rules/` or `AGENTS.md` | The running agent's file | `AGENTS.md` |

Only one watcher per PR. In T3 Code use `watch_pull_request` or `pr-wait`, never both. A delegated child never watches a PR.

## Models

The config names models by role, never by a vendor slug baked into a skill. To start a subagent on a role:

1. Read the role's line in the config. It holds a model name your harness accepts, or `session`.
2. `session` means omit the model field, so the subagent runs on the session's model.
3. If the harness rejects the name, never pass it again. Fall back to `session` and say so.
4. A harness that cannot choose a model per subagent runs every role on the session model. Say so once.

## Independence

Some steps need a reviewer that did not write the code: **review-loop**, **interrogate**, the verifier in `playbooks/ship-stack.md`, and the trail review in **show-me-your-work**. Get as far down this list as the harness allows, and label the result with the level you reached:

1. `cross-provider`: a model from a different provider than the builder.
2. `cross-model`: a different model from the same provider.
3. `fresh-context`: the same model in a fresh subagent that sees only the brief and the diff.
4. `self-review`: you reread your own work. This never counts as a review. Say so and tell the user what independent review is missing.

When the user named the reviewers and one is unreachable, stop and report it. Do not substitute.

## Not every harness has

- No subagents: run arena, swarm and interrogate runners one after another in separate worktrees, and keep each run's output in its own file before you read the next.
- No question tool: see "Ask the user" above.
- No way to wait on events: run `pr-wait` in the foreground; it exits on the first event that needs you.
- No `gh`: nstack's PR skills need an authenticated GitHub CLI. Say so and stop at the commit.
