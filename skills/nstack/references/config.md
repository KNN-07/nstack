# Config

nstack reads one small Markdown file of `key: value` lines. It never lives inside a skill, so you can update the skills without losing it.

## Where it lives

Read the first that exists, then fill missing keys from the next:

1. `.nstack/config.md` in the repository root, for repo settings.
2. `~/.config/nstack/config.md`, for your own settings. On Windows that is `%USERPROFILE%\.config\nstack\config.md`.
3. The defaults below.

The **nstack-setup** skill writes file 2. Never put config lines in `CLAUDE.md` or `AGENTS.md`.

## Keys and defaults

```text
# models: a name your harness accepts, or `session`
builder: session                  # writes code, prose and judgment
worker: session                   # mechanical edits, verification, swarm workers
reviewer: session                 # review-loop solo seat; pick another provider when you can
panel: session, session, session  # council, arena and interrogate seats; one per provider when you can

# profiles (see profiles.md)
profile: auto                     # auto | fast | standard | deep | exhaustive
sensitive: **/auth/**, **/security/**, **/payments/**, **/billing/**, **/migrations/**, **/*.sql
fast-max-lines: 50                # auto picks Fast only at or under this many changed lines
deep-min-lines: 400               # auto picks Deep at or over this many changed lines

# review
review-rounds: 3                  # 5 for security, auth, data loss or concurrency

# pull requests
pr-title: conventional            # conventional | repo (copy recent merged titles)
tests-bar: repo                   # repo | none. "repo" keeps a new test only if it clears the repo's testing bar
merge-method: repo                # repo | squash | merge | rebase

# new work (brainstorm, write-plan)
design-dir: docs/design           # where design docs go
plan-dir: docs/plans              # where implementation plans go

```

A line the file does not have keeps its default. Unknown keys are ignored. `sensitive` is a comma-separated list of path globs; a repo's `.nstack/config.md` usually sets its own. The profile decides when review-loop, the council and the decision trail run, so there are no separate keys for them.
