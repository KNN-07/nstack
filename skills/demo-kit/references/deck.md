# Pitch deck

One self-contained HTML file: inline CSS and JS, no build step, opens offline in any browser. Start from `../templates/deck.html` and copy it to `demo/deck.html` or `pitch.html` in the project.

## The story

A demo pitch has one job: make the audience believe the problem is real and that this solves it. Default order, which the user's own order overrides:

| Slide | Says | Limit |
| --- | --- | --- |
| Title | The name and the one-line pitch | Name, one line, the team or event |
| Problem | Who hurts, how often, what they do today | One sentence and one number or quote |
| Demo | The product doing the main thing | The video from `video.md`, or three screenshots |
| How it works | The idea that makes it possible | A diagram or three short steps |
| Why now, or why us | What changed, or what the team knows | Two or three lines |
| What's next | The next milestone, or the ask | Three items |

Hackathon decks stay at 8 slides or fewer. Cut a slide before you shrink its text.

## Style

Ask the user what feeling the deck should leave the audience with, unless the product already has a look. If it has one, reuse its colors and fonts from the app's CSS. Otherwise pick one direction with **design-direction**, put it in the template's CSS variables, and show one slide before building the rest. Avoid the default purple gradient, white-on-Inter decks, and stock illustrations.

## Hard rules

- Every slide fits one screen: `height: 100dvh` and `overflow: hidden`, sizes in `clamp()`. When content does not fit, split the slide. Never shrink text below readable size, never scroll inside a slide.
- Density: a title slide has a heading and one line; a content slide has a heading and at most five bullets or two short paragraphs; a grid has at most six cards; code has at most ten lines.
- Navigation by arrow keys, space, page keys, swipe and the mouse wheel, with a slide counter. The template does this already.
- Respect `prefers-reduced-motion`. The template does this already.
- The demo video plays inline from a relative path, muted with controls, and the deck still makes sense if the file is missing.

## Check

Open the file in a browser. Step through every slide at 1920 by 1080, 1280 by 720 and a 375-pixel-wide phone. Confirm nothing overflows, the counter matches, the video plays, and the keyboard works. Take one screenshot per slide at 1280 by 720 as the record.
