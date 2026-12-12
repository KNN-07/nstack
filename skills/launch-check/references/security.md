# Security

Check the code paths in this release, not the whole internet's checklist. Each item needs `file:line` evidence or a command's output.

## Secrets

- [ ] No key, token or password in the code, the git history of this release, test fixtures, logs or client bundles. Search the diff and the built client output for key-shaped strings.
- [ ] Anything shipped to the browser is public. No secret sits in a client-side environment variable.

## Input

- [ ] Every input from a user, a URL, a header, a file or a webhook is validated at the boundary against a schema: type, length, range, format.
- [ ] Every database query is parameterized or built by the ORM. No string-built SQL with user input.
- [ ] User content rendered as HTML is escaped or sanitized. No raw HTML injection of user data.
- [ ] File uploads check size and type, are stored outside the web root or in object storage, and never execute.
- [ ] Webhooks verify their signature before acting.

## Auth

- [ ] Every route and API endpoint checks who the caller is and whether they may do this to this record. Check the object, not only the role: user A cannot read user B's record by changing an id.
- [ ] Sessions or tokens expire, are revoked on sign-out, and live in `HttpOnly`, `Secure`, `SameSite` cookies when cookies are used.
- [ ] State-changing requests from a browser are protected against cross-site request forgery.
- [ ] Password storage, when the app stores passwords, uses a slow hash such as bcrypt, scrypt or argon2. Prefer a managed auth provider.
- [ ] Row-level security is on, when the database is reached directly from the client.

## Exposure

- [ ] Error responses carry no stack traces, queries or internal ids.
- [ ] Public endpoints, sign-in and anything that costs money have rate limits.
- [ ] CORS allows only the origins that need it. No wildcard on endpoints that use credentials.
- [ ] HTTPS everywhere, with HSTS. Security headers set: a content security policy, `X-Content-Type-Options`, frame protection.

## Dependencies

- [ ] The package manager's audit (`npm audit`, `pip-audit`, `cargo audit` or similar) shows no high or critical issue in a reachable package, or each one has a written reason.

## Prove it

For each auth rule this release adds, a request that should be refused and is. For each input boundary, one malformed request and its rejection. Record the requests and responses.
