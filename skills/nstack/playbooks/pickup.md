# Pickup

**You own the resume point.** For old work, abandoned work, another agent's thread, or someone else's PR. First decide whether the work should still exist. Then read the trail instead of redoing it.

1. **Find the trail.** The PR, branch, thread or transcript the user points at, plus any **show-me-your-work** log. Read the summary and last messages first, then scan back for decisions. Parse a long transcript in a subagent and keep only the timeline (guard the context window). Read only this workspace's transcripts.
2. **Check it is still needed.** Fetch `origin`. Was the PR merged or closed? Does the problem still exist on the default branch? Did someone land a fix or open a further-along PR? Does it still matter?
   - Clearly obsolete: run **catch-up**'s DROP path.
   - Still needed, or a borderline call: continue.
3. **Pick the route.**
   - Our own old thread: **catch-up**'s CONTINUE path.
   - Someone else's PR, branch or thread: **takeover**.
   - An old PR the user only wants current: **modernize**.
4. **Rebuild the state.** Branch and worktree, what landed (`git log`, diff against base), open todos, decisions made. The trail is authoritative input. Do not re-run the prior repro or redo finished work.
5. **Hand the rest to its playbook** and pick the verdict: continue, ship a finished recommendation, ratify or override a prior conclusion, or postmortem a failed run.
6. **Verify inherited claims** against the original goal on the real artifact (**prove-it**). A passing prior self-report is not proof.

**Reply:** where the prior work stopped, its disposition, what you inherited versus redid (ideally nothing redone), the resume point, and the outcome.
