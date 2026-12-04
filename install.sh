#!/usr/bin/env bash
# Install this repo's Claude Code config into ~/.claude.
# Idempotent: safe to run on every session start.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
mkdir -p "$DEST/skills"

# CLAUDE.md: replace (back up anything that isn't ours).
if [ -f "$DEST/CLAUDE.md" ] && ! cmp -s "$SRC/CLAUDE.md" "$DEST/CLAUDE.md"; then
  cp "$DEST/CLAUDE.md" "$DEST/CLAUDE.md.bak"
fi
cp "$SRC/CLAUDE.md" "$DEST/CLAUDE.md"

# Skills: copy each skill dir, overwriting same-named ones; others are kept.
for dir in "$SRC"/skills/*/; do
  [ -f "$dir/SKILL.md" ] || continue
  name="$(basename "$dir")"
  rm -rf "$DEST/skills/$name"
  cp -R "$dir" "$DEST/skills/$name"
done

# settings.json: deep-merge ours over the existing one (ours wins; arrays are
# unioned) so environment-provided settings survive. Needs jq; else copy only
# if none exists.
if [ -f "$DEST/settings.json" ]; then
  if command -v jq >/dev/null 2>&1; then
    tmp="$(mktemp)"
    jq -s '
      def merge($a; $b):
        if ($a|type) == "object" and ($b|type) == "object" then
          reduce (($a + $b) | keys_unsorted[]) as $k ({}; .[$k] = merge($a[$k]; $b[$k]))
        elif ($a|type) == "array" and ($b|type) == "array" then ($a + $b) | unique
        elif $b == null then $a
        else $b end;
      merge(.[0]; .[1])
    ' "$DEST/settings.json" "$SRC/settings.json" > "$tmp"
    mv "$tmp" "$DEST/settings.json"
  else
    echo "claude-config: jq not found; leaving existing settings.json untouched" >&2
  fi
else
  cp "$SRC/settings.json" "$DEST/settings.json"
fi

# Git hooks: install into $DEST/git-hooks and point the global core.hooksPath
# at it. Every hook name other than commit-msg gets a copy of _passthrough so
# repos' own .git/hooks keep running. A repo with its own local core.hooksPath
# (e.g. husky) overrides this and won't get these checks.
HOOKS="$DEST/git-hooks"
mkdir -p "$HOOKS"
cp "$SRC/git-hooks/commit-msg" "$HOOKS/commit-msg"
for h in applypatch-msg pre-applypatch post-applypatch pre-commit \
         pre-merge-commit prepare-commit-msg post-commit pre-rebase \
         post-checkout post-merge pre-push post-rewrite pre-auto-gc \
         push-to-checkout; do
  cp "$SRC/git-hooks/_passthrough" "$HOOKS/$h"
done
chmod +x "$HOOKS"/*
current="$(git config --global --get core.hooksPath || true)"
if [ -z "$current" ] || [ "$current" = "$HOOKS" ]; then
  git config --global core.hooksPath "$HOOKS"
else
  echo "claude-config: global core.hooksPath is already '$current'; not changing it" >&2
fi

# Plugins: add every marketplace and install every enabled plugin listed in
# settings.json, so adding one there is all it takes. Skipped without the CLI.
if command -v claude >/dev/null 2>&1 && command -v jq >/dev/null 2>&1; then
  markets="$(claude plugins marketplace list 2>/dev/null || true)"
  jq -r '.extraKnownMarketplaces // {} | to_entries[] | "\(.key) \(.value.source.repo // empty)"' \
    "$SRC/settings.json" | while read -r name repo; do
    [ -n "$repo" ] || continue
    grep -q "$name" <<<"$markets" || claude plugins marketplace add "$repo" >/dev/null \
      || echo "claude-config: could not add marketplace $repo" >&2
  done
  installed="$(claude plugins list 2>/dev/null || true)"
  jq -r '.enabledPlugins // {} | to_entries[] | select(.value) | .key' "$SRC/settings.json" \
    | while read -r plugin; do
    grep -q "${plugin%@*}" <<<"$installed" || claude plugins install "$plugin" >/dev/null \
      || echo "claude-config: could not install plugin $plugin" >&2
  done
fi

echo "claude-config: installed into $DEST"
