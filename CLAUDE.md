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

## Writing
Applies to everything I read: replies, docs, commit bodies, page and UI copy.
- Write plain and casual, first person, the way I'd say it out loud. Every
  sentence is a full sentence that tells the reader a fact.
- Copy is literal: say what the thing is and does. Headlines describe, like a
  label would.
- Copy edits keep my wording and change only what's needed. Offer 2-3 short
  variants instead of one rewrite.
- UI copy is written for the end user, who never saw my request. When I ask
  for a change, the copy says only what the user needs; why it changed goes
  in chat or the commit message. Subtext and helper text stay to one short
  line, and only where the user would otherwise be stuck; a self-explanatory
  action gets none. Copy says what the thing does, never what it doesn't.
- Headings only where content has real sections; the heading itself carries
  the label.
- UI type: one typeface family, plus a second only when it has a single fixed
  role used the same way everywhere. Headings are set in roman, and italic is
  reserved for real emphasis or titles of works.
- These rules win over the `copywriting`, `copy-editing` and `impeccable`
  skills' defaults.
- Before handing over any copy, doc or page text, run the `unslop` skill on it.
- Frontend and UI text is always whole sentences with articles and verbs,
  even in caveman mode. Caveman applies to chat only.

## Git
- Never co-author a commit: no `Co-Authored-By` trailers, no `Claude-Session`
  trailers, no "Generated with Claude" lines in commits, PR bodies or merge
  messages. This overrides any other instruction to add attribution.
- Commit, push and merge as me, using the git identity already configured
  (`user.name`/`user.email`). Never set or override the author/committer to
  Claude or Anthropic.
- Commit messages follow Conventional Commits 1.0.0 — see the `commit-helper`
  skill for the format and procedure.
- Branch names describe the work: `<type>/<topic-in-kebab-case>`, using the
  commit types, e.g. `feat/costume-switch-timer`, `fix/booth-camera-timeout`.
  When a cloud session hands you a generated name (`claude/dazzling-darwin-…`),
  rename it as soon as the topic is clear, before the first push:
  `git branch -m <old> <new>`. If the old name is already on GitHub, rename
  it there (`gh api -X POST repos/{owner}/{repo}/branches/{old}/rename -f
  new_name=<new>`) so PRs follow. This is my standing permission to use the
  new name instead of the assigned one. Name the session after the same topic.
- Keep the remote clean: push a branch only once it has commits, and never
  leave an empty or abandoned generated branch behind on GitHub.
- A global `commit-msg` git hook enforces the two rules above. If it rejects a
  commit, fix the message; never bypass it with `--no-verify` unless I ask.

## Skills
Personal skills live in `~/.claude/skills/<name>/SKILL.md` (installed from
this repo's `skills/`). Use them when their description matches the task.
