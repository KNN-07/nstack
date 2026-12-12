# API design

Settle the API's shape before the first endpoint, because clients copy whatever the first endpoint does. Write the decisions into the design doc and, when frontend and backend are built in parallel, freeze them in a machine-checkable contract (an OpenAPI, JSON Schema or protobuf file, or shared types) that both sides generate or import from.

## Resources

- URLs name resources: plural nouns, lowercase, kebab-case. `/api/v1/team-members`, `/api/v1/runs/{id}/comments`.
- Verbs only for actions that are not create, read, update or delete: `POST /api/v1/runs/{id}/archive`.
- Field names follow one convention across the whole API, `camelCase` or `snake_case`, never both.

## Methods and status codes

| Method | Use | Success |
| --- | --- | --- |
| GET | Read; no side effects | 200 |
| POST | Create, or run an action | 201 with a `Location` header for a create, 200 or 202 for an action |
| PUT | Replace a whole resource; idempotent | 200 |
| PATCH | Change some fields | 200 |
| DELETE | Remove; idempotent | 204 |

Errors: 400 or 422 for bad input with field details, 401 when not signed in, 403 when not allowed, 404, 409 for a conflict, 429 for rate limits with `Retry-After`, 500 for anything unexpected. Never 200 with an error inside the body.

## Shapes

One success shape and one error shape, everywhere:

```json
{ "data": { "id": "run_123", "distanceKm": 5.2 } }
{ "data": [ ... ], "page": { "nextCursor": "abc", "hasMore": true } }
{ "error": { "code": "VALIDATION_ERROR", "message": "Distance must be positive", "details": [ { "field": "distanceKm", "issue": "must be > 0" } ] } }
```

Ids are opaque strings. Times are ISO 8601 in UTC. Money is an integer in the smallest unit plus a currency code.

## Lists

- Paginate every list from day one. Cursor pagination for anything that grows or changes often; offset pagination only for small, stable admin lists.
- Cap the page size on the server.
- Filtering and sorting through query parameters with one convention: `?status=active&sort=-createdAt`.

## Change

- Put a version in the path (`/v1/`) or a header from the first release.
- Adding a field or an endpoint is safe. Removing or renaming one, changing a type, or making an optional field required is a breaking change: it goes in a new version, or ships with a deprecation period.
- Writes that clients may retry accept an `Idempotency-Key` header.

## Record

In the design doc: the convention choices above in one line each, the resource list, and the contract file's path. A contested choice goes in `decisions.md`.

Adapted from ECC's api-design and contract-first skills by Affaan Mustafa, MIT.
