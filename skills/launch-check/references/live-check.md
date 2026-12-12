# Live check

Check the deployed URL right after a release, the way a user meets it. Read only: never submit a form that writes, deletes or pays against production. Run write journeys against a preview or staging URL with test accounts, and blur or leave out any personal data in screenshots.

## Before the deploy

Take a baseline from the current production release: the status of the main pages and endpoints, console errors on each page, and load timing (largest contentful paint and layout shift). Save it as `docs/launch/baseline-<date>.json` or in the record. Without a baseline, regressions in the results below are `INCONCLUSIVE`, not `PASS`.

## After the deploy

Through a browser (see "Drive a browser" in `../../nstack/references/harness.md`) and plain HTTP requests:

1. **Status.** Each main page and the health endpoint return 200. Static assets (scripts, styles, fonts, images) return 2xx or 3xx with the right content type.
2. **Console.** No new errors compared with the baseline, ignoring known third-party noise you list.
3. **Network.** No failed API calls and no 5xx responses while loading the main pages.
4. **Content.** The key elements are present on each main page: heading, navigation, the primary action.
5. **Speed.** Largest contentful paint under 2.5 seconds and layout shift under 0.1, or no worse than the baseline by more than 500 milliseconds.
6. **Streams and sockets**, when the product has them: they connect and receive a first event.
7. **Layout.** A screenshot of each main page at 375 and 1440 pixels wide.

## Thresholds

| Result | Means |
| --- | --- |
| Any page or the health check not 200, any 5xx, an asset 4xx, a stream that will not connect | Critical: tell the user now and give the rollback command from `deploy.md` |
| New console errors, speed worse than the baseline by more than 500 ms, layout shift over 0.1 | Warning: record it and propose a fix |

## Watching for longer

For a launch window, repeat the check on a schedule (for example every 5 minutes for an hour) through the harness's loop or schedule feature, and stop when the window ends. Report each run that differs from the last.
