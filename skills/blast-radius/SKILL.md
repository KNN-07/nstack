---
name: blast-radius
description: Find what a change could break outside its diff before it ships, and prove the one fact it is safe because of by running real code. Use for "blast radius of X", "what could this break", or reviewing a small diff you don't trust yet.
---

# Blast radius

Listing callers is not the job; grep does that in a second. The job is the breakage grep will not show. A writeup that sounds right is worthless, because it reads as convincing whether or not it is true. So find the one or two facts the change's safety depends on and prove them.

## Steps

1. **Read the change:** the diff, the symbols it adds, changes and deletes, and what it now does differently, including what the diff does not spell out.
2. **Find the one fact it is safe because of.** Most risky-looking changes are safe because of a single fact, such as "this call only drops cache entries that are already dead". If it holds, most risks clear at once. Spend your time here.
3. **Look where grep stops.** Read the source of the libraries you call at their pinned version and any local patch. Work out when things run: microtasks, teardown, retries. Follow what a symbol search misses: JSON an API returns, a database column, a wire format, another language reading the same bytes, a feature flag, code three hops away.
4. **Be honest about each risk:** a real chance and a real cost. Keep confirmed risks; list checked-and-cleared ones apart. Cite real `file:line`. A search that finds nothing is an answer. Never invent a caller or API.
5. **Prove the one fact.** Write a script or test that runs the real code, run it, and paste the output. Rate how far you got with the ladder in **prove-it**.
6. **For a big or wide change,** run **arena** with this as the task: different models catch different real bugs.

## Hand back

- **What it does,** including the part that is not obvious.
- **The one fact it is safe because of,** the ladder level reached, and the proof. If unproven, say unproven.
- **Risks,** each with how it breaks, `file:line`, likelihood and cost, and how to check.
- **Cleared:** what you checked and why it is fine.
- **Before you merge:** the cheapest test or repro that would catch the real bug, with the script.

Write it through **unslop** and strip anything private before it goes anywhere public.
