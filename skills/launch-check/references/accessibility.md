# Accessibility

Target WCAG 2.2 AA on the screens this release touches. **design-direction** covers the same ground while building; this is the check before launch.

## Checks

- [ ] Native elements first: a `button` for actions, an `a` for navigation, a `label` for every input. Custom widgets have the right role, name and state.
- [ ] Text contrast at least 4.5 to 1, large text and UI parts at least 3 to 1.
- [ ] Every image that carries meaning has alt text; decorative ones have empty alt.
- [ ] Everything works with the keyboard alone, in a sensible order, with a visible focus ring. Escape closes dialogs and focus returns to what opened them.
- [ ] Touch targets at least 24 by 24 CSS pixels.
- [ ] Form errors say what is wrong and how to fix it, next to the field, and are announced.
- [ ] Status changes such as "saved" or "3 results" are announced through a live region.
- [ ] Pages reflow at 400 percent zoom and at 320 pixels wide without losing content.
- [ ] Motion respects `prefers-reduced-motion`.
- [ ] Each page has one `h1`, a logical heading order, landmarks (`header`, `nav`, `main`) and a unique title.

## Prove it

Run an automated checker such as axe on each screen in scope and record the result. An automated tool catches roughly a third of issues, so a clean run alone is not a `PASS`. Also walk the main path with the keyboard only and record what you did. Mark screen-reader testing as a `GAP` if you could not do it.
