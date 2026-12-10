# claude-config

My Claude Code setup, kept in one place so every session (local or cloud)
behaves the same.

```
CLAUDE.md                 global preferences → ~/.claude/CLAUDE.md
settings.json             merged into ~/.claude/settings.json; also lists plugins
skills/<name>/            personal skills → ~/.claude/skills/<name>/
git-hooks/                global git hooks → ~/.claude/git-hooks (core.hooksPath)
install.sh                idempotent installer
```

## Install

```bash
./install.sh
```

It:
- copies `CLAUDE.md` and `skills/` into `~/.claude`, backing up a differing
  `CLAUDE.md` to `CLAUDE.md.bak`;
- deep-merges `settings.json` into the existing one with `jq` (this repo's
  values win, arrays are unioned);
- installs the git hooks and sets the global `core.hooksPath`, unless one is
  already set to somewhere else;
- adds every marketplace and installs every enabled plugin in
  `settings.json`, if the `claude` CLI is available.

## What's in it

**Skills (in this repo)**
- `commit-helper`: Conventional Commits message from the staged diff.
- `unslop`: strips AI tells from writing and UI. My own tells (empty
  one-liners, fragment runs, slogans, eyebrows, request leakage, negative
  copy) plus language rules 3-33
  adapted from poteto's [pstack unslop](https://github.com/cursor/plugins/blob/main/pstack/skills/unslop/SKILL.md)
  in `references/language.md`.
- `copywriting`, `copy-editing`: from Corey Haines's
  [marketingskills](https://github.com/coreyhaines31/marketingskills)
  (MIT, licence in each folder), copied at commit `68882ca`. Only these two of
  that repo's ~45 skills, to keep the skill list short.

**Plugins (installed from `settings.json`)**
- `mattpocock-skills@mattpocock`: tdd, code-review, grilling and more.
- `caveman@anthropic-plugin-directory`
- `modern-web-guidance@googlechrome`
- `emil@emilkowalski`: Emil Kowalski's UI, animation and design-engineering
  skills ([emilkowalski/skills](https://github.com/emilkowalski/skills)).
- `impeccable@impeccable`: Paul Bakaus's design commands (`/impeccable
  polish`, `critique`, `audit` and more) and a slop detector that runs on UI
  file edits ([pbakaus/impeccable](https://github.com/pbakaus/impeccable)).
  It owns visual tells in rendered UI; `unslop` owns the words.

**Git hooks**
- `commit-msg` rejects commits that break the CLAUDE.md commit rules:
  non-Conventional headers, uppercase descriptions, a trailing period,
  headers over 72 chars, and `Co-Authored-By` / `Claude-Session` /
  "Generated with Claude" lines. Git's own `Merge`, `Revert` and `fixup!`
  messages pass the header check, but never the attribution check. Bypass
  once with `git commit --no-verify`.
- Every other hook name runs the repo's own `.git/hooks/<name>` so per-repo
  hooks keep working. A repo that sets its own `core.hooksPath` (e.g. husky)
  skips these global hooks.

## Load in every cloud session

The repo is public, so the cloud environment's setup script downloads it and
runs `install.sh` at the start of every session, whether or not the repo is
attached:

```bash
CFG=claude-config            # an attached checkout wins
[ -f "$CFG/install.sh" ] || {
  CFG="$HOME/.claude-config"
  git clone -q --depth 1 https://github.com/kent12t/claude-config "$CFG"
}
bash "$CFG/install.sh"
```

If the download fails, the script writes a minimal fallback CLAUDE.md.
Anything pushed here is public, so keep secrets and personal details out.

## Adding things

**A skill:** create `skills/<name>/SKILL.md`:

```markdown
---
name: <name>
description: What it does. Use when <trigger>.
---

Instructions…
```

The `description` is what Claude reads to decide when to load it, so say
*what* and *when*. Supporting files can sit beside `SKILL.md` and be linked
from it.

**A plugin:** add its marketplace under `extraKnownMarketplaces` and
`"<plugin>@<marketplace>": true` under `enabledPlugins` in `settings.json`.

Commit and push; the next session picks it up via `install.sh`.
