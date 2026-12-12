# Demo video

Record the running app with Playwright. Three phases, in order: discover, rehearse, record. Skipping straight to recording is the main reason demo videos come out broken, because a selector that silently misses leaves a video of nothing happening.

## Setup

Needs Node and Playwright in the project or a scratch folder: `npm i -D playwright` and `npx playwright install chromium`. Installing a dev dependency is reversible repo work; installing into a project that does not use Node goes in a scratch folder instead.

Copy `../scripts/demo-helpers.cjs` and `../scripts/demo-template.cjs` into `demo/` in the project, and rename the template to `demo/<name>.cjs`.

## 1. Discover

Open each page on the story path and list what is really there before writing any step. Run `listInteractive(page)` from the helpers on each page and write a field map:

```text
/new-run:
  distance: <input type="number" name="distance">
  date: <input type="date">, defaults to today
  notes: <textarea>, not an input
  save: <button> "Log run", disabled until distance has a value
```

Look for custom dropdowns posing as selects, placeholder options with value "0" or "", fields that appear only after another is filled, and the exact button text.

## 2. Rehearse

Fill in the template's `STEPS` with one entry per action, using selectors from the field map. Run `node demo/<name>.cjs --rehearse`. It checks every selector is visible without recording, and prints the visible elements when one is not. Fix and rerun until it prints `REHEARSAL PASSED`.

## 3. Record

Run `node demo/<name>.cjs`. The helpers add an arrow cursor and a caption bar that survive page navigation, move the cursor to each target before clicking, type at a readable speed, and pause long enough for a viewer to follow. The video lands at `demo/<name>.webm`.

## Story

Unless the user gave an order: where you start, a look around so viewers know where they are, the main action, one secondary feature, and the result. Captions read `Step N: <what is happening>`, under 60 characters.

Pacing: 3 to 4 seconds after a page loads, 2 seconds after a click, about 35 milliseconds per typed character, 3 seconds on the final state.

## Check

Watch the whole file. Check that the cursor never jumps, every caption matches what is on screen, no step is skipped, and no secret or real personal data is visible. Under 2 minutes for a hackathon, under 3 otherwise.
