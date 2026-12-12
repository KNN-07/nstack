# Deploy and rollback

## Pipeline

- [ ] Every push to a pull request runs lint, typecheck and tests, and blocks the merge on failure.
- [ ] The default branch builds one artifact (an image, a bundle) at a pinned version, and that same artifact is what reaches production. Nothing is rebuilt per environment.
- [ ] A preview or staging environment gets the artifact before production, and a smoke test runs there.
- [ ] Builds are reproducible: lock files committed, base images and actions pinned to a version or digest.

## Config and secrets

- [ ] All config comes from environment variables or the host's secret store. No secret is in the repo, the image, or the build logs.
- [ ] The app validates its required config at startup and refuses to start with a clear message when one is missing.
- [ ] `.env.example` lists every variable with no values.
- [ ] Production and staging use different credentials and different databases.

## Health

- [ ] A health endpoint reports the app's own status and its critical dependencies (database, queue) and returns a non-200 status when one is down.
- [ ] The host uses that endpoint to decide when a new release takes traffic and when to restart it.
- [ ] Logs are structured, go somewhere searchable, and contain no passwords, tokens or personal data.
- [ ] Someone gets alerted when the error rate climbs or the health check fails. Name who.

## Rollback

- [ ] The previous artifact is kept and can be promoted with one command or one click. Write the exact command in the README or a runbook.
- [ ] The rollback was tried once, on staging or a preview, and worked.
- [ ] Database migrations in this release are backward compatible, so the previous release still runs against the new schema (see `migrations.md`).
- [ ] New risky features sit behind a flag that can be turned off without a deploy, when the stack has flags.

## Prove it

Deploy to the preview or staging environment, hit the health endpoint, run the smoke test, then promote the previous artifact and confirm the old version serves. Record each command and its output.
