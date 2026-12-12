# End-to-end tests

For a product with a UI, the walking skeleton gets one browser test of its skeleton path, and each later slice adds the test for its own path. These tests are what let later agents reach level 5 on the **prove-it** ladder without a person clicking.

## Setup

- Use the browser test runner that fits the stack; Playwright is the default for web apps. Pin its version.
- One config with a `baseURL`, a web-server command that starts the app for the test run, retries `0` locally and `2` in CI, traces and screenshots kept on failure only, and one browser by default.
- Tests live in `e2e/` (or the stack's convention), one file per user journey: `e2e/log-run.spec.ts`.
- CI runs them after unit tests and keeps the report and traces as build artifacts.

## Writing them

- Select by what a user sees: role and accessible name (`getByRole('button', { name: 'Log run' })`), label or text. Add a `data-testid` only where no user-facing handle exists.
- Wait for a visible state or a response, never a fixed sleep.
- Each test sets up its own data through the API or a seed command and does not depend on another test's leftovers. Use a separate test database.
- Test the journey and its main failure: the happy path, one invalid input, one permission refusal.
- For a page that several tests visit, a small page object holds its locators and actions. Do not build a page-object framework before the third test needs it.

## Flaky tests

- A test that passes on retry is flaky, not passing. Find the cause: a race on data, an animation, a shared account, a fixed sleep, test order.
- While you fix it, mark it as known-flaky in the runner (for example `test.fixme` with a link to the issue) so it stops blocking unrelated work, and record it. A quarantined test with no owner is a deleted test.
- Never raise retries or timeouts to make a test green.

## Under hackathon

No browser tests unless one is faster than clicking through the demo path by hand. The demo path is still walked in the running app before each slice counts as done.

Adapted from ECC's e2e-testing skill by Affaan Mustafa, MIT.
