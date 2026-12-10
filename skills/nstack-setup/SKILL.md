---
name: nstack-setup
description: Configure nstack for this machine. Detects the harness and the models it can run, then writes the user's config file with a model per role, the default profile, and PR settings. Use for /nstack-setup, "configure nstack", "set up nstack models", or changing review seats.
---

# nstack setup

Write the user's config file per `../nstack/references/config.md`. Never write config into a skill, `CLAUDE.md` or `AGENTS.md`.

1. **Detect the harness.** Match the tools this session lists against the columns of `../nstack/references/harness.md`. Say which harness you found, or "unknown, using Any harness".
2. **Detect models.** List the model names the harness's subagent tool accepts for a per-subagent model field, from its schema or the user's harness docs. Group them by provider. If the harness takes no per-subagent model, every role is `session`; say so and skip to step 4.
3. **Propose roles.**
   - `builder`: the strongest model available, or `session`.
   - `worker`: a cheaper model from the builder's provider, or `session`.
   - `reviewer`: the strongest model from a different provider than the builder. If none is reachable, `session`, and note that solo review will run at the `fresh-context` level.
   - `panel`: up to three seats, one per provider reachable.
4. **Show the proposal and ask once** with the harness's question tool: accept, or change any role, `profile` (auto, fast, standard, deep, exhaustive; recommend auto), and `pr-title`. Explain the profiles in one line each from `../nstack/references/profiles.md`. Keep the existing value for any key the user does not change. `sensitive` paths are usually per repo, so leave them for `.nstack/config.md` unless the user names some.
5. **Write** `~/.config/nstack/config.md` (`%USERPROFILE%\.config\nstack\config.md` on Windows). Read the existing file first and keep keys the user set by hand that this run did not touch. Overwrite the rest.
6. **Check prerequisites** and report each as present or missing: `git`, an authenticated `gh` (`gh auth status`), and Python 3 for `pr-wait` (`python3 --version`, or `python --version` on Windows).

**Reply:** the harness, the roles written, the file path, and any missing prerequisite with the command to install it.
