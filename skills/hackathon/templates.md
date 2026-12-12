# Hackathon templates

## HACKATHON.md

```markdown
# <Name>

**Pitch:** <one line: who it helps and what it does for them>
**Deadline:** <time> (time box: <hours>)
**User:** <one specific person, not "developers">

## Demo path
1. <what the presenter clicks or types>
2. <what the audience sees>
3. <the moment that makes the point>

## Must-haves (at most three)
- [ ] <feature>

## Cut list
| Idea | Impact 1-5 | Confidence 1-5 | Effort 1-5 | Score (I x C / E) | Status |
| --- | --- | --- | --- | --- | --- |

## Stack
<framework, data, hosting, and why each was fastest>

## Decisions
- <decision> | <why> | <what it costs if wrong>
```

## HACKS.md

```markdown
# Hacks

Every shortcut taken to hit the deadline. Each line is a task if the project continues.

| Where | What is faked or skipped | What the real version needs |
| --- | --- | --- |
| `src/auth.ts` | Login accepts any email | Real auth provider, sessions, sign-out |
```

## DEMO.md

```markdown
# Demo

**Run:** <URL, or the one command>
**Length:** <60 to 120 seconds>

| Step | Do | Say |
| --- | --- | --- |
| 1 | <click> | <one sentence> |

**If the live demo fails:** <path to screenshots or a recording>, and say <one sentence>.
**Reset between runs:** <command that restores the seed data>
```
