# Search first

Look for something that already does the job before writing it. Run this when choosing a stack, adding a dependency or integration, or about to write a utility that may exist.

## Quick pass

Do this in your head or in a few commands, every time:

1. Does the repo already have it? Search the code and its dependencies.
2. Is it a common problem? Check the language's package registry.
3. Does the framework have an official way, an official template, or a first-party integration?
4. Is there a maintained open-source project or template on GitHub?
5. Is there an agent skill or MCP server for it already installed?

## Full pass

For a stack choice or a dependency the whole product will rest on, start a read-only subagent on the `worker` role:

```text
Read <nstack-path>/worker.md before anything else.
Find existing tools for: <need>. Language and framework: <stack>. Constraints: <license, hosting, budget>.
Search the package registry, GitHub and official docs. Do not install anything.
Return up to five candidates in a table: name, what it covers, last release, maintainers or
stars, license, dependencies it pulls in. Then your pick and why.
```

Say which channels you could not search, such as no network or no `gh`.

## Decide

| Signal | Action |
| --- | --- |
| Exact match, maintained, permissive license | Adopt it as is |
| Partial match on a good base | Extend it with a thin wrapper |
| Several weak matches | Compose two or three small packages |
| Nothing fits | Build it, informed by what you found |

Check the license before adopting. A copyleft license, an abandoned repo, or a dependency tree far larger than the feature is a reason to keep looking.

**Report:** the need, what you found, the decision, and the channels you could not search.

Adapted from ECC's search-first skill by Affaan Mustafa, MIT.
