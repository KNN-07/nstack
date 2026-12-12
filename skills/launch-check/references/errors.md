# Errors

## Rules

1. Fail at the boundary where the error happens, loudly. Do not carry a bad value deeper.
2. Errors are values with a code, not bare strings: a base error type with a `code` field, or the language's equivalent.
3. The user sees a plain message and a next step. The logs get the full context. Never the other way round.
4. Every `catch` handles the error, rethrows it, or logs it with context. A silent catch is a bug.
5. Error codes an API returns are part of its contract and are documented (see `../../greenfield/references/api-design.md`).

## Checks

- [ ] Search the code in scope for empty catch blocks, catch-and-return-null, and promises with no error path. Each one is fixed or has a written reason.
- [ ] The API returns one error shape everywhere, for example `{ "error": { "code": "VALIDATION_ERROR", "message": "...", "details": [...] } }`, with status codes that match (400 or 422 for bad input, 401, 403, 404, 409, 429, 500).
- [ ] A top-level handler catches anything unexpected, logs it with a request id, and returns the generic 500 shape.
- [ ] The UI has an error boundary or equivalent, so one broken component does not blank the page, and every request shows an error state with a retry.
- [ ] Retries only repeat errors that can succeed on retry (timeouts, 429, 503), with exponential backoff and jitter and a cap. Never retry a 4xx caused by the request itself.
- [ ] Calls to other services have timeouts.
- [ ] Background jobs that fail land somewhere visible: a dead-letter queue, a failed-jobs table, an alert.

## Prove it

Force each main failure once: the database down, a third-party call timing out, invalid input, an expired session. Record what the user saw and what the log recorded.
