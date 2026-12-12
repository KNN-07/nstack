# Migrations

A schema change is a one-way door once real data sits behind it. Migration paths usually match `sensitive` in the config, so the profile floor is Standard.

## Rules

1. Every schema change is a migration file in the repo. Nobody edits a production database by hand.
2. Production migrations only move forward. To undo one, write a new migration.
3. Never edit a migration that has run anywhere shared. Add a new one.
4. Schema changes and data backfills are separate migrations.
5. The release before and the release after both run against the schema in between. That is what makes a rollback safe.

## Safe patterns

| Change | Do it as |
| --- | --- |
| Add a column to a table with data | Nullable, or with a default the database can apply without rewriting the table |
| Add an index to a large table | The database's online or concurrent index build, in its own migration |
| Rename a column | Expand and contract: add the new column, write both, backfill in batches, switch reads, stop writing the old one, drop it in a later release |
| Drop a column | Remove every reader and writer in one release, drop the column in the next |
| Make a column required | Backfill, then add the constraint in a way the database can check without a long lock, then enforce |
| Backfill data | Batches by primary-key range with a short lock timeout, resumable, in its own migration or job |

## Checks

- [ ] Each migration in the release has a down step, or is marked irreversible with a reason.
- [ ] The lock each statement takes and how long it holds it were looked up for this database, and none blocks writes on a large table for more than a few seconds.
- [ ] The migration ran against a copy of production-sized data, or a seeded table of similar size, and its duration was recorded.
- [ ] The previous release's code was run against the new schema, or reasoned through `file:line` by `file:line`, and still works.
- [ ] A backup or point-in-time restore exists from before the migration, and the restore steps are written down.

## Prove it

Run the migration up, run the app's tests, run it down (or forward-fix) on a scratch database, and record the timings. Under **hackathon**, with demo-only data, the rules still hold but the checks reduce to: the migration file exists and runs from empty.
