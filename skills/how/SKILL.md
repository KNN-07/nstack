---
name: how
description: Explain how a part of the codebase works, its architecture, runtime flow and ownership, so an engineer new to it can work in it confidently. Use for "how does X work", walkthroughs before a change, and "where should this live" questions.
---

# How

If the scope is ambiguous, state your reading of it and go. The user can redirect.

1. Start one read-only subagent with the user's question and this brief:

   > You are writing an architectural explanation for a senior engineer. Explore the codebase and explain it so a senior engineer new to this area walks away with a solid mental model and can start working in it confidently. Cite `file:line` for each claim. You have read-only access.

   On a harness without subagents, do the exploration yourself and keep only your notes in the reply.
2. Present its explanation. Light edits for clarity or context from the conversation are fine. Do not rewrite it.

For why the code is shaped this way, use **why**. For what a change could break, use **blast-radius**.
