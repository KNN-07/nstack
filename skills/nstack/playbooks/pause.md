# Pause

**You own a clean stop.** Only when the user asks to pause, or the context is about to run out. On "keep going" or "don't stop", do not pause.

1. Stop at a safe boundary. Finish or back out of the current step. Start nothing new. Stop subagents and watchers you started, by their recorded handle.
2. Take no irreversible action to pause. No new PR and no push unless one was already out.
3. Commit uncommitted edits as one `wip:` commit on the current branch. If the tree is broken, say so in one line of the commit body.
4. Keep every worktree the run created; the resume needs them. List their paths in the resume note.
5. Write a resume note to a file: the goal, what you were doing, what is verified, the current state, the next steps, key files, and gotchas. Point at the **show-me-your-work** log instead of copying it.

**Reply:** where you stopped, what is on disk, the commits you made, whether the tree is clean, the resume note's path, and the first action on resume.
