---
name: demo-kit
description: Produce the things you show people about a working product, a recorded demo video of the real app and a pitch deck, with every step rehearsed against the live UI first. Use for "record a demo", "make a walkthrough video", "make a pitch deck", "slides for the demo", at the end of a hackathon, or before a launch or a stakeholder review.
---

# Demo kit

Two deliverables, both built from the running product, never from mockups:

| Deliverable | Reference | Output |
| --- | --- | --- |
| Demo video | `references/video.md`, with `scripts/demo-helpers.cjs` and `scripts/demo-template.cjs` | `demo/<name>.webm`, 1280 by 720, with a visible cursor and step captions |
| Pitch deck | `references/deck.md`, with `templates/deck.html` | One self-contained HTML file that runs offline in any browser |

## Rules for both

- **Show the real thing.** The video records the running app. The deck's demo slide embeds that video or screenshots from it. Nothing in either shows a feature the product does not have.
- **One story.** Use the demo path from `DEMO.md` (written by **hackathon**) or the design doc's success check. Video and deck tell it in the same order.
- **No secrets on screen.** Use seed data and test accounts. Check every frame and slide for keys, tokens, real emails and personal data before handing them over.
- **Prove it plays.** Watch the video file end to end, or step through its captions with screenshots. Open the deck and step through every slide at 1920 by 1080 and 1280 by 720. A file you did not open is not done.

## Order

When both are asked for: record the video first, then build the deck around it, because the deck's demo slide uses the video.

Under **hackathon**, this runs in the Ship phase. Keep the video under 2 minutes and the deck under 8 slides.

**Reply:** the file paths, the length or slide count, the story in one line per step, and anything the product could not show.

Adapted from ECC's ui-demo and frontend-slides skills by Affaan Mustafa and contributors, MIT. ECC credits the slide approach to zarazhangrui.
