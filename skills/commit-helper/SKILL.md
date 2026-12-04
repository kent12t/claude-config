---
name: commit-helper
description: Write a Conventional Commits message from the staged diff. Use when the user asks to commit or draft a commit message.
---

# Commit helper

1. Run `git status` and `git diff --staged` to see what is being committed.
2. Write the message per https://www.conventionalcommits.org/en/v1.0.0/:
   - Header: `<type>[optional scope][!]: <description>`, at most 72 chars.
   - Types: feat, fix, docs, style, refactor, perf, test, build, ci, chore, revert.
   - Description: imperative, lowercase, no trailing period.
   - Breaking change: `!` after type/scope, or a `BREAKING CHANGE:` footer.
3. Add a short body explaining *why*, wrapped at 72 chars, when the header
   alone doesn't make it obvious.
4. Never add `Co-Authored-By`, `Claude-Session` or other attribution trailers.
   Never include secrets.
5. Commit with the already-configured git identity; never override author or
   committer.
