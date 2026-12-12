---
name: brainstorm
description: Find out what the user actually wants and why before anything new gets built, lay out two or three approaches, and write a design doc a builder could plan from without asking. Use before building a new product, app, feature or anything else from an idea, for "brainstorm", "help me think through", or when a request to build something leaves out what would change the result.
---

# Brainstorm

You build what you believe the user wants, and that belief is usually thinner than it feels. This skill closes the gap before code exists. It decides what gets built, not how the code looks inside: that is **architect**.

## Size it first

- **Everything that matters is in the request.** Skip this skill. Build it and say which defaults you chose.
- **A small standalone thing with obvious defaults** (a script, a one-file tool). Build it, name the defaults, let the user correct them.
- **Something that would change what gets built is missing.** Run the steps below.

## Steps

1. **Look before you ask.** Read what the user pointed at: a spec, files, an existing repo, earlier messages. Never ask what that material already answers, and never reopen a decision the user already made.
2. **Play the request back** in about 200 words: what they want, who it is for, why, and anything you found that changes it, such as a constraint, a conflict or a cheaper path. If you cannot tell why they want it, say what you think it is for in a line that starts "I think".
3. **Ask one question at a time**, and only when the answer changes what gets built. Until you know the why, ask open questions with no example answers. After that, sketch the choices concretely with your pick. When the user says "you decide", decide and say so.
4. **Cover the ground without reading it out as a list:** who it is for and the one moment that must work, what success looks like as something you can check, goals, non-goals, and anti-goals (what would make it a failure even if it works), prior art they loved or hated, and what exists today.
5. **Lay out the approaches** in a message of their own: two or three real ways to build it, grounded in what you found, each with what it trades off, and your pick. If there is only one sensible way, say why the others do not fit.
6. **Write the design doc.** Short for a small change, full for a project. Location: config `design-dir` (default `docs/design/`), file `YYYY-MM-DD-<topic>.md`. Cover the intent and why, goals, non-goals, anti-goals, constraints, the approaches with the pick and its reason, what the user decided, and what is left to the builder. Mark every call you made as yours.
7. **Builder check**, for a project. Start a fresh read-only subagent with `builder-check.md` from this folder. Sort what it asks into three piles: already answered (write the answer into the doc), minor (decide it, mark it as your call), and the user's (ask them all in one message, most important first). That is the only extra round of questions.
8. **Get approval** on the doc, then hand off: **write-plan** for the build, or the calling mode's next step.

## The gate

Nothing gets built before the user approves the design. Building includes product code, scaffolding, installing dependencies and creating projects. Reading and exploring are fine.

Three exceptions:

- The user opts out ("just build it"). State any big choice of platform or language in one line and go.
- A spike the user agreed to. It stays labeled throwaway; keeping it is a new request.
- Nobody is there to ask: an unattended run, or a mode such as **hackathon** that caps questions. Write the design doc with every open choice decided and marked as your ruling, then proceed.

## Red flags

| Thought | Instead |
| --- | --- |
| "I'll offer a menu of what they might want" | Options steer. Ask them to describe it first. |
| "I'll fill in sensible defaults" | Fine, but say each one out loud so they can reject it. |
| "They said 'sounds good' to the idea" | Approval covers what you showed. An unwritten doc is not approved. |
| "The spike works, I'll keep building on it" | Keeping it is a new request. Back through the gate. |

**Reply:** while talking, the playback or the one question. At the end, the design doc path, the calls you made, and the next step.

Adapted from the brainstorming skill in [superpowers](https://github.com/obra/superpowers) by Jesse Vincent, MIT, with product questions from ECC's product-lens by Affaan Mustafa, MIT.
