---
name: correct
description: Find the mistakes agents keep repeating in a repo and make each one impossible, fixing it at the highest level that works (architecture, then types and lints, then tests, docs last), and prove each new check fails on a real past mistake. Use for /correct, or when the user corrects the same mistake a second time.
---

# Correct

The user keeps correcting agents in this repo for the same mistakes. Change the repo so the next agent cannot make them.

Assume every contributor is an agent that sees only the files it opened, copies the nearest example, and takes the shortest path that compiles. Design the repo so a change that looks right from one file is right for the whole repo.

**reflect** turns a lesson into skill text. This skill turns it into something that fails.

## 1. Find the mistake classes

Read the evidence, newest first:

- Corrections the user gave in this conversation.
- Recent commits whose message or diff undoes an earlier one: `git log --oneline -200`, then `git log --grep=revert -i` and `--grep=fix`.
- Review comments on recent PRs: `gh pr list --state all --limit 50`, then `gh pr view <n> --comments` on the ones with long review threads.
- Agent instruction files (`AGENTS.md`, `CLAUDE.md`, the harness's rules folder) and comments that explain workarounds.
- Past agent transcripts, where the harness keeps them. `../nstack/references/harness.md` lists where. Read only this workspace's. Send bulk reading to a subagent and keep only the findings (guard the context window).

Group the mistakes into classes. A class counts once it has happened twice. Write each class as one sentence with two pieces of evidence.

## 2. Fix each class at the highest level that works

1. **Remove it with architecture.** Give each piece of state one owner and each task one supported way. Hide internals so the wrong import fails. Replace hand-synced lists with one source of truth. Delete the old way and the dead code an agent would copy.
2. **Block it with types, a lint or a CI check.** Make the bad state unwritable. If bad code still compiles, add a check whose error names the file, type or function to use instead. If the pattern is already common, fail only when a change adds more of it.
3. **Test the behavior.** Fix or delete any test that still passes when the behavior it checks breaks, or fails when only internals change.
4. **Write docs or agent rules last,** only for judgment calls nothing can check. Nothing fails when an agent skips them.

## 3. Fix and prove

Fix the most frequent classes now, one commit each. Prove each new check fails on a real past mistake: check out or reapply the commit that made it, run the check, and paste the failure. Run the same command locally and in CI. An exception goes on the offending line with a reason, an expiry date, and a person's approval.

## 4. Keep the rule table

Keep a table in the repo's agent instruction file that pairs each rule with what enforces it:

```markdown
| Rule | Enforced by |
| --- | --- |
| Import storage only through `db/client` | lint `no-restricted-imports`, `eslint.config.js:40` |
```

When the user corrects you, fix the mistake and add the rule. If the rule was already there and nothing enforces it, that is a repeat: fix it at the highest level in the same change. Drop a rule once its mistake cannot happen.

The changes are code: they go through the router's common ending, **prove-it** through **file-pr**.

**Reply:** each class with its evidence, the level you fixed it at and why a higher level did not work, and the proof that the check fails on the past mistake.
