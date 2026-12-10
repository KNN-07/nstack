---
name: ketchup
description: Catch the user up on what changed in this conversation since their last message, in plain words and small visuals, and list every call waiting on them so they can decide from the reply alone. Use for /ketchup, at the end of a long or unattended run, and when a loop tick changed something the user should know.
---

# Ketchup

Assume the user remembers their last message and nothing after it. Notifications and subagent results are not their messages. For old work from an earlier session, use **catch-up** instead.

Write like one person catching another up: plain words, short sentences, no jargon. Say what changed for the user, not how you did it. Leave out hashes, paths, commands and test counts unless the user needs one to act. Call each PR, branch or agent by a name the user knows.

## Gather

Keep this turn read-only: change no code, start nothing, post nothing. Collect your own work since that message, subagent reports, and messages from anyone else. Check the live state of each PR, CI run or agent this work touched. Check every number against its source and say when you corrected one.

An action item is a call only the user can make: a product choice, an approval, an irreversible action, access you lack. Work you can still do yourself is not one. Never invent a call to fill the reply.

## Write

1. Open with one sentence naming what waits on the user, or saying nothing does. If nothing happened and nothing waits, say so and stop.
2. Show what happened, pictures first: screenshots the work produced, then a diagram if a change is easier to see than read. Then one bullet per thing the user asked for: what came of it and whether it is done, running, failed or unchecked. Each bullet stays true read alone. Keep this part under 100 words, not counting pictures.
3. List the action items. For each: the call, your pick, what it changes for users, the evidence behind your pick, and its risk, even when low. Link the PR or issue. When items share a call, write the call and pick once and give each item its own bullet, riskiest first. For a choice between options, give each option's gain and cost.

Never shrink or drop items to save words. The reply alone must be enough to decide.

## Visuals

A visual is a screenshot, a video, or a diagram (Mermaid where the client renders it). A Markdown table is not a visual. Draw how something works, a PR stack with each PR's state, a before and after, or options side by side. At most six boxes with at most eight plain words each. Never draw a status list. Never invent a number or a picture of a screen you did not capture.
