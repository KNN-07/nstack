---
name: takeover
description: Finish someone else's PR, branch or agent thread while preserving the original contributors' credit. Use when the user asks to take over a PR, branch or thread, or requests a takeover.
---

# Takeover

Take responsibility for finishing the original goal. Keep the original contributors' credit. Do not defend an implementation only because another agent built it.

1. **Read the source:** the PR, branch or thread, its review findings, and the user's later corrections. Resolve the handoff to the actual code at the current head, and account for uncommitted work. The handoff is context, not proof.
2. **Set up the continuation.** For a replacement PR, import the original commits onto a new branch and add your fixes as separate commits. Honor an explicitly requested in-place or stacked continuation instead. Never overwrite unrelated work or change the original PR without permission.
3. **Keep credit.** Preserve Git authorship and existing `Co-authored-by` trailers. Credit the original contributors in the PR description and link the original PR. If the work will be squashed, keep human author and co-author credit in the merge commit too, using verified identities, never guessed emails. A model attribution line does not replace contributor credit.
4. **Update it** with **modernize** against its intended base and current architecture. Rework only what finishing the same goal needs. Simplify without dropping intended behavior. Recheck the source PR before you finish; it may have moved while you worked.
5. **Verify independently** with **prove-it**: the original failure and realistic workflows. Green mocked tests do not prove the user experience works. State what stays unverified.
6. **Finish the PR** when the requested finish includes one: **file-pr** to file or update it, then **babysit-pr**. Use **leaving-pr-comments** for replies. Merge or close the original PR only when authorized.

**Report:** what you inherited, what you changed, how you verified it, how you kept credit, and any remaining decision.
