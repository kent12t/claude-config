# claude-config

My Claude Code setup, kept in one place so every session (local or cloud)
behaves the same.

```
CLAUDE.md                 global preferences → ~/.claude/CLAUDE.md
settings.json             merged into ~/.claude/settings.json
skills/<name>/SKILL.md    personal skills → ~/.claude/skills/<name>/
install.sh                idempotent installer
```

## Install

```bash
./install.sh
```

Copies `CLAUDE.md` and `skills/` into `~/.claude` (backing up a differing
`CLAUDE.md` to `CLAUDE.md.bak`) and deep-merges `settings.json` into the
existing one with `jq` (this repo's values win, arrays are unioned).

## Load in every cloud session

A cloud setup script can't fetch a private repo with a token, so the repo has
to be attached to the session:

1. In the cloud environment's settings, add `kent12t/claude-config` to its
   repositories.
2. Add this to the environment's setup script (it starts in the folder that
   holds the checkouts):

   ```bash
   if [ -d claude-config ]; then bash claude-config/install.sh; fi
   ```

## Adding a skill

1. Create `skills/<name>/SKILL.md`:

   ```markdown
   ---
   name: <name>
   description: What it does. Use when <trigger>.
   ---

   Instructions…
   ```

   The `description` is what Claude reads to decide when to load it — say
   *what* and *when*. Supporting files (scripts, references) can sit beside
   `SKILL.md` and be linked from it.
2. Commit, push; the next session picks it up via `install.sh`.
