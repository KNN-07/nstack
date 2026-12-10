# Investigation

**You own the answer.** Read-only. The output is a cited explanation or a recommendation, never a code change.

1. Trace the code the question is about. Send a wide read to a read-only subagent through **how**. For "why is it like this" questions, run **why**. For "what could this break", run **blast-radius**.
2. Write the answer: overview, key concepts, how it works, where things live, gotchas. For a choice between options, give a recommendation and a tradeoffs table.
3. Run **unslop** on the reply.

No PR. If the answer leads to a code change, say which playbook it routes to and stop, unless the user asked for the change too.

**Reply:** the answer, with `file:line` citations. For "are we sure?" questions, give your real judgment and push back if the premise is wrong.
