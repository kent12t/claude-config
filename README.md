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

There are five plugins: `mattpocock-skills`, `caveman`,
`modern-web-guidance`, `emil` and `impeccable`. The [Plugins](#plugins)
section below lists what each one has and how I use it.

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

## Plugins

Most plugin skills load on their own when a request matches their
description. Skills marked "slash only" never load on their own, so I type
them as `/<plugin>:<skill>`, for example `/mattpocock-skills:grill-me`.

### mattpocock-skills

This plugin has Matt Pocock's engineering and planning skills
([mattpocock/skills](https://github.com/mattpocock/skills)). I run
`/mattpocock-skills:setup-matt-pocock-skills` once per repo before using the
tracker skills, because it sets up the issue tracker, labels and doc layout.
`/mattpocock-skills:ask-matt` tells me which skill fits a situation.

| Skill | What it does |
|---|---|
| `tdd` | It builds features and fixes bugs test-first, red then green then refactor. |
| `diagnosing-bugs` | It runs a diagnosis loop on hard bugs and performance regressions. |
| `code-review` | It reviews changes since a commit or branch against the repo's standards and the spec, in two parallel passes. |
| `pr` | It writes a PR body. |
| `prototype` | It builds a throwaway prototype to answer one design question. |
| `research` | It researches a question from primary sources and saves the findings as a Markdown file. |
| `domain-modeling` | It builds the project's domain model and edits GLOSSARY.md and ADRs. |
| `codebase-design` | It gives a shared vocabulary for designing deep modules and placing seams. |
| `wizard` | It writes an interactive bash wizard for steps only I can do, like setting up credentials. |
| `grilling` | It interviews me hard about a plan or idea. |
| `writing-for-agents` | It guides edits to skills, AGENTS.md and CLAUDE.md. |
| `grill-me` (slash only) | It interviews me hard about a plan or design. |
| `grill-with-docs` (slash only) | It does the same interview and writes ADRs and a glossary as it goes. |
| `to-spec` (slash only) | It turns the conversation into a spec on the issue tracker. |
| `to-tickets` (slash only) | It breaks a plan or spec into tickets with their blocking edges. |
| `implement` (slash only) | It implements work from a spec or tickets. |
| `implement-spec` (slash only) | It implements the output of `to-spec` and `to-tickets`. |
| `wayfinder` (slash only) | It plans work too big for one session as a map of decision tickets and resolves them one by one. |
| `triage` (slash only) | It moves issues and outside PRs through triage and writes briefs an agent can act on. |
| `improve-codebase-architecture` (slash only) | It scans for deepening opportunities, shows them in an HTML report and grills me on the one I pick. |
| `retro` (slash only) | It runs a retrospective on a coding session. |
| `handoff` (slash only) | It compacts the conversation into a handoff doc for another agent. |
| `teach` (slash only) | It teaches me a skill or concept inside the workspace. |
| `to-questionnaire` (slash only) | It turns a decision I can't answer alone into a questionnaire for someone else. |
| `wait-what` (slash only) | It makes Claude explain its last message again in a different way. |

### caveman

This plugin has one skill, `caveman`, which switches chat replies to short
sentences with small words. I turn it on by saying "caveman" or "caveman mode", and I turn it off with
"stop caveman" or "normal mode". Code and tool calls stay normal. My
CLAUDE.md keeps frontend and UI text in whole sentences even when caveman is on.

### modern-web-guidance

This plugin is Google Chrome's guide to current web platform practice
([GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance)).
It loads on its own for HTML, CSS and client-side JS work. It runs
`npx modern-web-guidance search "<query>"`, then `retrieve "<id>"`, and
checks the code against the guide it pulled. It covers dialogs and popovers,
forms and validation, anchor positioning, container queries, view and
scroll-driven transitions, dark mode, accessibility, Core Web Vitals and
passkeys. When I ask to modernize a whole codebase it runs a legacy-pattern
scan instead.

| Skill | What it does |
|---|---|
| `modern-web-guidance` | It searches and applies current web best practices before Claude writes UI or client-side code. |
| `chrome-extensions` | It builds, debugs and publishes Manifest V3 Chrome extensions. |

### emil

This plugin has Emil Kowalski's UI, animation and design-engineering skills
([emilkowalski/skills](https://github.com/emilkowalski/skills)). I use it
for motion and interaction work, and Impeccable for the page as a whole.
`/emil:ask-emil` tells me which skill fits a situation.

| Skill | What it does |
|---|---|
| `animate` | It builds a web animation from scratch and decides whether to animate before it decides how. |
| `animate-expo` | It builds animations in React Native and Expo with Reanimated and Gesture Handler. |
| `choreograph` | It coordinates several elements that animate together, like staggers and hero entrances. |
| `gestures` | It builds drag, swipe and sheet interactions that track the finger and stay interruptible. |
| `interrupt-ui` | It finds animations that jump or block when interrupted and fixes them. |
| `animation-performance` | It keeps animations inside the frame budget and finds the cause of dropped frames. |
| `fix-layout-shift` | It finds and fixes layout shift on load and after interaction, with before and after videos. |
| `find-animation-opportunities` | It lists places that should animate, with exact values, as a read-only report. |
| `improve-animations` | It audits a codebase's motion and writes prioritized fix plans for another agent to apply. |
| `remove-animations` | It removes animations the interface doesn't need. |
| `animation-vocabulary` | It names a motion effect from a vague description. |
| `apple-design` | It applies Apple's approach to fluid motion, materials and type on the web. |
| `emil-design-eng` | It applies Emil's philosophy to component polish and interaction details. |
| `break-ui` | It feeds a component worst-case data and reports what broke, with fixes. |
| `mobile-native` | It makes a web app feel native on a phone. |
| `ask-sonner` | It explains the Sonner toast library and fixes toast problems. |
| `write-swift` | It writes modern Swift, including Swift 6 concurrency. |
| `review-animations` (slash only) | It reviews motion code against a strict craft bar. |
| `prototype` (slash only) | It builds several different versions of a UI piece behind a picker so I can choose one. |
| `pick-ui-library` (slash only) | It picks a frontend library for a task from a curated list. |
| `learn-taste` (slash only) | It turns the session's design corrections into rules in DESIGN.md, a skill or a lint check. |

### impeccable

This plugin has Paul Bakaus's design commands and slop detector
([pbakaus/impeccable](https://github.com/pbakaus/impeccable), docs at
[impeccable.style](https://impeccable.style/docs)). It owns visual tells in
rendered UI, and `unslop` owns the words. I run `/impeccable init` once per
project to write PRODUCT.md, then `/impeccable document` to write DESIGN.md.
After that I type `/impeccable <command> <target>`, and a narrow target like
"the pricing page" works better than a whole site. Typing `/impeccable` alone
shows a menu. Plain design requests also load it.

The plugin adds hooks that run its detector after each Edit or Write on a UI
file and report findings. `/impeccable hooks off` turns them off for a
project, and `/impeccable hooks ignore-rule <id>` mutes one rule.

| Command | What it does |
|---|---|
| `shape` | It plans the UX and UI before Claude writes any code. |
| `init` | It writes PRODUCT.md with the audience, purpose and constraints. |
| `document` | It writes DESIGN.md from the existing code. |
| `extract` | It pulls repeated patterns into shared tokens and components. |
| `critique` | It gives a scored UX review and says what to fix first. |
| `audit` | It checks accessibility, performance, theming and responsive layout and ranks findings P0 to P3. |
| `polish` | It does the final quality pass before shipping. |
| `bolder` | It gives a safe or bland section more presence. |
| `quieter` | It tones down a loud design and keeps its character. |
| `distill` | It strips a design down and removes clutter. |
| `harden` | It handles errors, i18n, overflow and edge cases. |
| `onboard` | It designs first-run flows and empty states. |
| `animate` | It adds motion that shows change, relationships or feedback. |
| `colorize` | It adds color to a monochrome UI where it helps. |
| `typeset` | It fixes type hierarchy, sizing and fonts. |
| `layout` | It fixes spacing, rhythm and visual hierarchy. |
| `delight` | It adds personality and small memorable touches. |
| `overdrive` | It pushes past the expected with shaders, springs or scroll effects. |
| `clarify` | It rewrites unclear labels, errors and UI copy. |
| `adapt` | It adapts a design for other screens and devices. |
| `optimize` | It finds and fixes UI performance problems. |
| `live` | It opens a browser overlay where I pick elements and cycle variants. |
| `generate` | It makes variants of a named element to choose from in the browser. |
| `doctor` | It finds stale context files, unused settings and broken hooks. |
| `pin` / `unpin` | They add or remove a standalone `/<command>` shortcut. |

The detector also runs outside Claude with `npx impeccable detect src/` or a
URL, and `--list-rules` prints its rules.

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
