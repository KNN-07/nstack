---
name: launch-check
description: Check that a product is ready for real users before its first production deploy or a risky release, covering the deploy pipeline and rollback, security, accessibility, error handling, database migrations, and a check of the live URL after the deploy, with every item proven or marked as a known gap. Use for "is this ready to launch", "production readiness", before the first real deploy, before a release that adds a migration, auth or payments, or after a deploy to watch the live site.
---

# Launch check

A checklist nobody ran is worth nothing. Each item below ends in one of three marks, with its evidence:

- `PASS` with the command, output, screenshot or `file:line` that shows it.
- `GAP` with what is missing, the risk in one line, and who decides: you fix it, or the user accepts it.
- `N/A` with the reason. "Not tested" is a `GAP`, never `N/A`.

## Areas

Run the areas the release touches. A first launch runs all of them.

| Area | Reference | Run it when |
| --- | --- | --- |
| Deploy and rollback | `references/deploy.md` | Always before a first launch; whenever the pipeline or hosting changes |
| Security | `references/security.md` | The release touches auth, user input, queries, files, secrets, payments or a public endpoint |
| Accessibility | `references/accessibility.md` | The release has a UI |
| Errors | `references/errors.md` | Always before a first launch; whenever error paths or an API change |
| Migrations | `references/migrations.md` | The release changes a database schema or backfills data |
| Live check | `references/live-check.md` | Right after the deploy, against the real URL |

Split the areas across read-only subagents on the `reviewer` role when the profile includes review (see `../nstack/references/profiles.md`), one area each, each with the reference and the paths in scope. Otherwise run them yourself in order. Either way, you own every mark: a subagent's `PASS` is a claim until you see its evidence.

## Rules

- Deploying to production needs the user's words, as in **nstack**. This skill gets a release ready and checks it after; it does not deploy on its own.
- A `GAP` in security or migrations on a release that will merge unattended blocks the release. Fix it, or ask the user to accept it in so many words.
- Fix what you can inside the grant, prove the fix with **prove-it**, and change the mark to `PASS`. Fixes ship through the normal ending: **file-pr** in **nstack** and **greenfield**, a commit to the default branch in **hackathon**.
- The live check only reads. It never runs a journey that writes, deletes or pays against production. Those run against a preview or staging URL with test accounts.

## Record

Write `docs/launch/YYYY-MM-DD-<release>.md`, or the PR's `## Verification` section for a small release:

```text
Launch check: <release> at <commit>
| Area | Item | Mark | Evidence |
Gaps the user accepted: <list, with their words>
Live check: <URL>, <time>, <result>
```

**Reply:** the verdict (READY, READY WITH ACCEPTED GAPS, or NOT READY), the gaps, what you fixed, and the record path.

Adapted from ECC's deployment-patterns, security-review, accessibility, error-handling, database-migrations, browser-qa and canary-watch skills by Affaan Mustafa and contributors, MIT.
