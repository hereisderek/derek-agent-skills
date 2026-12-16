# Cleaning up cold agents

An idle agent process still holds memory (100-160 MB for a Claude Code process, more with its MCP servers). On a memory-tight host, free the memory of agents nobody is using, but only after their state is saved. No timer or script does this: the agent doing the cleanup, or the user, follows these steps.

## When an agent is eligible

- **Cold:** its last activity was more than 1 hour ago, so its prompt cache has expired.
- **Plus 2 hours of grace:** it has been cold for 2 more hours, so 3 hours idle in total.
- **Not active:** it has no running child (test, build, git, long command) and no turn in progress.

## Before stopping it: save, then stop

1. **Save to agent memory** (the `agentmemory` MCP, or whatever persistent memory the machine has) one handoff note per agent:
   - Name: `handoff/<yyyy-mm-dd>/<project>-<role>-<topic>`, for example `handoff/2026-12-17/hotseat-planner-stage-1-plan`.
   - Content: the goal, what is done, what is in progress, the next step, the working directory and branch, the list of uncommitted files, and the session id so it can be resumed.
2. **Check for unsaved work:** if the working directory has uncommitted changes, list them in the note. Do not commit, stash or discard them without the user's approval. If a note could not be saved, stop here and leave the agent running.
3. **Stop it with SIGTERM**, never SIGKILL, so it can flush its transcript. Confirm the process exited.

## Resuming

Search agent memory for the `handoff/` name, read the note, and resume with `claude --resume <session id>`, or start a fresh session that begins by reading the note.
