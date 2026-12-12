# Scaffold a walking skeleton

A walking skeleton is the thinnest version of the product that runs end to end through every layer, plus the checks that prove each later change works. Build it before any feature.

Steps marked **(full)** are skipped under **hackathon**, which uses the fast variant.

1. **Start clean.** Confirm the folder is empty or holds only docs. `git init -b main` if it is not a repo yet.
2. **Generate.** Use the framework's official generator or template at a pinned version. Do not hand-write what a generator makes. Record the exact command in the README.
3. **Secrets out from the first commit.** A `.gitignore` that covers `.env*`, build output and dependency folders. A `.env.example` with every variable name and no values. Never commit a real key, even in a demo.
4. **One path end to end.** The skeleton path from the design doc, through every layer the product has: for example a page that writes a record through the API to the database and reads it back. Hardcode everything else.
5. **Checks.** One command each for: install, dev server, test, lint, format, typecheck. One real test that exercises the skeleton path; for a UI, a browser test set up per `e2e.md`. **(full)**: a CI workflow that runs lint, typecheck and test on every push and pull request.
6. **Instructions.** A README with what it is, how to run it in one command, and how to run the checks. An always-on instructions file for agents (see "Always-on instructions" in `../../nstack/references/harness.md`) that lists only those commands and any rule that is not obvious from the code.
7. **(full) nstack config.** `.nstack/config.md` with `sensitive` globs for this stack's auth, payment, migration and secret paths, and `tests-bar` for the testing bar you set.
8. **Prove it.** From a fresh clone in a temporary worktree: install, run the checks, start the app, and walk the skeleton path in the product (level 5 on the **prove-it** ladder). Under **(full)**, push to a branch and see CI go green once, if a remote exists.
9. **Commit** to the default branch as `chore: walking skeleton`. Push only when a remote exists.

**Report:** the generator command, the commands for each check, the proof from the clean clone, and the commit.

Adapted from the scaffold phase of ECC's orch-build-mvp skill and the project-instructions guidance in ECC's project-init command, by Affaan Mustafa, MIT.
