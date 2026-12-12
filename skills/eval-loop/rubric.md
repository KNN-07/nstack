# Default rubric

Copy to `.nstack/eval/rubric.md` and adapt. Weights sum to 1. Score each criterion 1 to 10.

| Criterion | Weight | 3 looks like | 6 looks like | 9 looks like |
| --- | --- | --- | --- | --- |
| Works | 0.35 | A flow in the spec breaks or is missing | Every flow's happy path works; empty, long or bad input breaks something | Every flow works, including empty, long, odd and repeated input, with clear errors |
| Design | 0.25 | Template look: default palette, stock hero, cards in cards | Consistent but generic; nothing tells you what product this is | A clear direction that fits the audience; the first screen says what it is |
| Craft | 0.25 | Broken layout at some width, missing loading or error states | Works at all widths, rough spacing, few interaction states | Even spacing, every state designed, keyboard and focus work, nothing jumps |
| Speed to value | 0.15 | A new user cannot find the main action | The main action is findable after some reading | A new user reaches the main action in one or two steps |

Weighted score = sum of score times weight. Default pass: 7.0 with no Critical issue open.

For a product with no UI, replace Design and Craft with "API shape" (consistent names, errors and status codes) and "Operability" (clear logs, config, a one-command start).
