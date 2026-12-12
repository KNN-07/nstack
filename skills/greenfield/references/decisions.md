# Decision records

A one-way door decided today is a "why is it like this?" in six months. Record each one where the next person, or the **why** skill, will find it.

## When to write one

A choice that is expensive to reverse and had a real alternative: the language or framework, the database, the hosting, the auth provider, the API style, a data-model shape, a third-party service the product depends on. Not for choices any builder would make the same way.

## Where

`docs/decisions/NNNN-<short-title>.md`, numbered in order, with `docs/decisions/README.md` as an index table: number, title, status, date. In greenfield, the design doc's "Decisions" section links to each record instead of repeating it.

## Format

```markdown
# NNNN: <decision in a few words>

Date: YYYY-MM-DD
Status: accepted | superseded by NNNN | deprecated
Decided by: <the user, or "agent ruling" with the run that made it>

## Context
<two to five sentences: the problem, the constraints, what forced a choice now>

## Decision
<one to three sentences>

## Alternatives
- <option>: <why not, specifically>
- <option>: <why not>

## Consequences
- Easier: <what this makes easier>
- Harder: <what it costs or rules out>
- Revisit if: <the observation that would make this the wrong call>
```

## Rules

- Write it when the decision is made, in the same commit or PR as the code that depends on it.
- Never rewrite an accepted record. A changed decision gets a new record that supersedes the old one, and the old one's status points to it.
- Mark decisions you made on the user's behalf as "agent ruling", so they can find and check them.

Adapted from ECC's architecture-decision-records skill by Affaan Mustafa, MIT, which follows the record format proposed by Michael Nygard.
