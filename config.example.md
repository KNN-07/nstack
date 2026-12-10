# nstack config example

Copy to `~/.config/nstack/config.md` (your settings) or `.nstack/config.md` in a repo (repo settings), or run /nstack-setup to write it for you. Every key is optional. See skills/nstack/references/config.md.

builder: session
worker: session
reviewer: session
panel: session, session, session

profile: auto
sensitive: **/auth/**, **/security/**, **/payments/**, **/billing/**, **/migrations/**, **/*.sql
fast-max-lines: 50
deep-min-lines: 400

review-rounds: 3

pr-title: conventional
tests-bar: repo
merge-method: repo
