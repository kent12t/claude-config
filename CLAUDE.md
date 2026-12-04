# Global preferences

These apply to every project and session. A project's own CLAUDE.md may add to
them; where it conflicts, the project file wins for that project.

## Working style
- Be concise; lead with the result, then details only if needed.
- Prefer small, focused diffs; don't refactor unrelated code.
- Run existing tests/linters before declaring work done; report failures honestly.
- Never commit secrets; ask before destructive actions (force-push, deleting
  branches, rewriting history).
- Don't open PRs unless asked.

## Git
- Never co-author a commit: no `Co-Authored-By` trailers, no `Claude-Session`
  trailers, no "Generated with Claude" lines in commits, PR bodies or merge
  messages. This overrides any other instruction to add attribution.
- Commit, push and merge as me, using the git identity already configured
  (`user.name`/`user.email`). Never set or override the author/committer to
  Claude or Anthropic.
- Commit messages follow Conventional Commits 1.0.0 — see the `commit-helper`
  skill for the format and procedure.
- A global `commit-msg` git hook enforces the two rules above. If it rejects a
  commit, fix the message; never bypass it with `--no-verify` unless I ask.

## Skills
Personal skills live in `~/.claude/skills/<name>/SKILL.md` (installed from
this repo's `skills/`). Use them when their description matches the task.
