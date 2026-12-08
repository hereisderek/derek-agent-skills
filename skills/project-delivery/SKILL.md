---
name: project-delivery
description: How an agent ships one feature or fix from start to a reviewed pull request - branch, build, documents, pull request, Copilot review, validated fixes, with each stage run by a subagent of fitting size. Use when starting a feature or fix that gets its own pull request, when a feature is complete and needs a pull request, or when a review (Copilot or human) has arrived on a pull request.
---

# Project delivery

One feature goes through five stages: branch, build, documents, pull request, validate and fix. "The agent" is the one running this skill. It keeps the thread: it starts each stage, reads the result, and decides what happens next. Where the harness has subagents, each stage runs in a subagent sized for it (see Subagents) and the agent does not do the stage's work in its own context. Where it has none, the agent does the stages itself, in order.

Rules that always apply: never commit to the default branch, never force-push, never merge, never create a tag (see `release-cicd` for tags).

Push rule: push the feature branch and open the pull request only when the user has approved pushing for this work. That approval is the user's request for it, or a standing rule in the repository's `AGENTS.md` or in the user's own rules. Without one, stop before the push, report what is ready, and ask.

## 1. Branch

- Follow `worktree-workflow` for creating the worktree and branch. In short: if `wt` (Worktrunk) is installed, `wt switch --create <type>/<slug> --no-cd --format=json` and read the worktree path from the output. Without `wt`, use `git worktree add`, or a plain `git switch -c` when a worktree is not wanted, and say so in the report.
- `<type>` is one of `feat`, `fix`, `chore`, `docs`. `<slug>` is 2 to 5 lowercase words joined by hyphens that name the outcome (`feat/offline-sync`, not `feat/update-2`). Add the issue number when there is one: `fix/142-login-loop`.
- One branch per reviewable change. If the work grows a second concern, give it a second branch.
- All later commands name the worktree path (`git -C <path>`).

## 2. Build

- Commits are small and each one builds. Subject line in the imperative, under 72 characters, with the type prefix (`feat: add offline queue`). The body says why when the diff does not.
- Follow the repository's `AGENTS.md` first. Where it is silent, follow the conventions already in the code.
- Run the checks that fit the change (the tests for the touched code, lint, type check). Do not run the whole suite for a small change.

## 3. Documents

Before the pull request, check each of these and fix what is stale:

- `README.md`: what the project is, setup, usage. A new command, flag, env var or screen is described there.
- `AGENTS.md`: the only agent instruction file. No `CLAUDE.md` or `GEMINI.md` with content of its own; move anything useful into `AGENTS.md`. Longer guidance goes in `agents/<topic>.md`, linked from `AGENTS.md`.
- `CHANGELOG.md` (if the project keeps one): one line under Unreleased.
- Doc comments on new public functions, types and endpoints.
- A decision that changes the architecture gets a short record in `docs/decisions/<date>-<slug>.md`: context, decision, consequences.

Plain prose. No filler, no marketing words.

## 4. Pull request and Copilot review

A feature is complete when its acceptance points are met, checks pass locally, and the documents stage is done. Then:

1. Push the branch (see the push rule above) and open the pull request: `gh pr create --base <default> --head <branch> --title "<type>: <outcome>" --body-file <file>`. The body has: what changed, why, how it was tested, what was left out, and screenshots for UI changes.
2. Request the review: `gh pr edit <n> --add-reviewer @copilot`.
3. Wait for the review without busy polling. If the harness can wake the agent on an event (a pull request watch, a webhook, a scheduled check), set that up and end the turn. If it offers nothing, check at sensible intervals (a few minutes apart, not seconds) with `gh pr checks <n> --watch` or `gh pr view <n> --json reviews,statusCheckRollup`. If waiting is not practical, stop and tell the user the review is pending, with the pull request link.

If the request fails because Copilot review is not enabled on the repository, tell the user once and continue with stage 5 using a review subagent in Copilot's place (or the agent's own careful read of the diff when there are no subagents).

## 5. Validate and fix

When the review arrives, read all of it: `gh pr view <n> --json reviews,comments,statusCheckRollup` and `gh api repos/<owner>/<repo>/pulls/<n>/comments`.

Give every comment one verdict, checked against the code and not taken on trust:

| Verdict | Meaning | Action |
|---------|---------|--------|
| Valid | A real defect or a clear improvement | Fix it |
| Valid, out of scope | True, but belongs in another change | Open an issue, link it in the reply |
| Wrong | The comment misreads the code or the requirement | Reply with the reason, in one or two sentences |
| User's call | Changes behaviour, scope or a past decision | Do not fix. Put the question to the user |

Then fix:

1. Fix all Valid comments, one commit per concern, and re-run the checks that cover the touched code.
2. Push the branch (a normal push, never a force-push; the push rule applies).
3. Reply on each thread with what was done or why not, and resolve the threads that were fixed.
4. Request review again only if the fixes were substantial: `gh pr edit <n> --add-reviewer @copilot`. At most two review rounds; after the second, anything still open goes to the user.

The pull request is ready when checks are green, every thread has a reply, and nothing is waiting on the user. Report that once, with the link. The user merges.

## Subagents

Run each stage in a subagent of the tier that fits. Tiers, with Claude models as one example; use the nearest equivalent on other agents:

| Stage | Tier (Claude example) | Effort | Why |
|-------|-----------------------|--------|-----|
| Branch | none, done inline | - | Two commands |
| Build | mid (Sonnet) | medium (high for cross-module work) | Most of the code |
| Documents | small/fast (Haiku) | low | Checklist against a diff |
| Pull request body | small/fast (Haiku) | low | Summary of known facts |
| Validate review | most capable (Opus) | high | Judging comments needs the most care; a wrong "Valid" costs a bad change |
| Fix | mid (Sonnet) | medium | Scoped changes with a written verdict to follow |

Give each subagent: the worktree path, the branch, the pull request number when there is one, the stage's section of this skill, and what it must return (changed files, commands run with their results, anything it could not do). A subagent that reports a check as passing includes the command and its output.

If the harness has no subagents, the agent does the stages itself in order and keeps the same outputs (commands run, results, files changed).

## Reusable decisions

After stage 5, and whenever the user makes a decision that would apply to other projects (a naming rule, a library choice, a review preference, a release step), record it where the user keeps reusable guidance, for example by proposing a new skill or an update to an existing one (the user approves the change before it is made). Say what was decided, the user's reason, and where it was recorded or proposed in the final report.
