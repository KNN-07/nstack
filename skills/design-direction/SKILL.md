---
name: design-direction
description: Pick a specific visual and interaction direction for a UI before building it, design every content state, and check the rendered result at real widths before calling it done. Use when building or restyling a web page, app screen, dashboard or component, or when a UI works but looks generic or AI-generated.
---

# Design direction

Making a UI work is half the job. This skill decides what it should feel like, for whom, and checks the rendered result rather than the source.

## Before code

Write five lines into the design doc, or the eval spec when **eval-loop** runs:

1. **Job.** What the screen is for and the one primary action.
2. **Audience.** Who uses it, how often, and what they scan first.
3. **Tone.** One explicit word or two: dense and quiet, editorial, playful, technical, calm. A tool used daily is usually dense and quiet. A launch page or a game can be louder.
4. **One memorable detail** that makes it look chosen: a type pairing, a layout idea, a motion, an illustration style.
5. **Constraints.** The existing design system or components, accessibility, target widths, performance.

In an existing product, use its components, tokens, icons and routing before inventing anything.

## Content states

For each screen in scope, decide what the user sees and can do in each state. Write "n/a" with a reason when a state cannot happen. An untested state is not "n/a".

| State | Needs |
| --- | --- |
| Loading | Stable layout and visible progress |
| Empty | Why it is empty and a next action |
| Error | What failed and a way to recover |
| Partial | The data that loaded, with the missing part marked |
| Success | Confirmation and the next action, or undo |
| No permission | Why, and a safe way to request access or go back |

## While building

- The first screen is the product, not a marketing section about it, unless the user asked for marketing.
- Use CSS variables or the existing tokens so every state shares one palette and scale.
- More than one hue family. Contrast that passes WCAG AA.
- Fixed sizes for toolbars, grids, tiles and counters, so nothing shifts when labels change or hover states appear.
- Motion only where it explains a change of state.
- Long labels wrap or truncate cleanly at every width.

## Avoid

Default purple gradients, decorative blobs, cards inside cards, vague hero copy, stock-looking images used as filler, one decorative style applied everywhere, text inside the UI that describes what the controls already show, and a new dependency added for a flourish.

## Finish gate

Look at the rendered UI, not the source. Through a browser (see "Drive a browser" in `../nstack/references/harness.md`), check each target width (at least 375 and 1440 pixels wide), keyboard navigation and visible focus, contrast, reduced motion, long content, and each content state you marked as applying. Save a screenshot per width and per state that matters, and say what each shows. Fix what fails and recheck what the fix touched.

This is level 5 on the **prove-it** ladder for UI. Under **hackathon**, check the demo path only, at the width the demo will run.

**Reply:** the direction in five lines, the states covered, the screenshots, and anything unchecked.

Adapted from ECC's frontend-design-direction skill by Affaan Mustafa and contributors, MIT, including the content-state checklist that ECC credits to UIZZE's anti-ui-slop workflow.
