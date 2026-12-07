---
name: unslop
description: Strip AI tells (claudisms) from any writing and UI. Use before delivering copy, docs, page or UI text, portfolio or project descriptions, or when asked to unslop, de-AI or humanize writing.
---

# Unslop

Text should read like I wrote it: plain, specific, full sentences that each
carry a fact. This skill is the check that gets it there. It has two rule
sets, and every pass applies both:

- **Tells** below: copy, structure and UI type.
- **Language rules 3-33** in [`references/language.md`](references/language.md):
  word and sentence level (AI vocabulary, "serves as", colons, bold labels,
  passive voice, hedging, jargon, over-compression). Read it on every run.

## Steps

1. **Scope.** Note whether the target is text only or rendered UI (a page,
   component, slide). UI also gets the Type checks.
2. **Scan.** Check every sentence, heading and label against every tell below
   and every language rule. List each hit with its location (cite language
   rules by number). Done when every rule has been checked against the whole
   target, not just the first hits.
3. **Rewrite from the facts.** For each hit, go back to what is actually true
   (the mechanism, number, person, step) and write one plain sentence from it.
   Keep the author's words everywhere else. Swapping synonyms only makes new
   tells. If the fact isn't available, write `[NEED: <fact>]` instead of
   inventing one.
4. **Re-scan the rewrite.** Rewrites breed tells. Done when a full pass finds
   zero hits.
5. **Report.** For a point edit, return only the changed lines, each with a
   one-line reason. For a full pass, return the clean text plus a short list
   of what changed.

Language rule 33 (whole sentences, articles and verbs kept) wins over caveman
mode for any frontend or UI text.

## Tells

### Sentences
- **Empty one-liners.** A standalone sentence that sums up, hypes or pivots
  without adding a fact ("That's the point." "And it shows."). Delete it, or
  fold its fact into the neighbouring sentence.
- **Fragment runs.** Three-word or verbless sentences stacked for rhythm
  ("Fast. Simple. Yours."). Write one full sentence saying the same thing.
- **Slogans and taglines.** Lines built to sound memorable in place of saying
  something. Replace with a literal description of what it is or does.
- **Contrast reveals.** "It's not X, it's Y", "Not because X. Because Y."
  State Y with its reason. (Rule 9 covers "not just X, but Y".)
- **Negation lists.** "No setup, no fees, no waiting." Say what does happen.
- **Self-answered questions.** "The result? 3x faster." Say it as a normal
  sentence. (Rule 14 covers colon reveals.)
- **Trailing pile-ons.** A finished claim followed by extra comma clauses. End
  the sentence at the claim. (Rule 3 covers trailing -ing phrases.)
- **Tidy closers.** Wisdom-shaped last lines that restate the paragraph.
- **Request leakage.** Copy that echoes the instruction behind it instead of
  speaking to the end user: "Now with dark mode", "Simplified layout",
  "(updated)", helper text explaining a design decision, a subtitle restating
  what was just changed. Write what the end user needs to know on this screen;
  the reason for the change belongs in chat or the commit message. Code
  comments follow the same rule.
- **Verbose subtext.** Subtitles, helper text and captions that repeat the
  heading or explain the obvious. A self-explanatory action ("Take photo",
  "Switch costume", "Download") gets no subhead at all. Otherwise keep one
  short line that tells the user something the heading doesn't.
- **Saying what it doesn't do.** Reassurance about absent things: "No
  sign-up needed", "Nothing is uploaded", "No watermark", "We never store
  your photos", "Doesn't require an app". Say what it does. A real limit the
  user must know to act ("Works offline only") is a fact; state it plainly
  and positively. This overrides the copy skills' "No card required" allowance.

### Structure
- **Eyebrows and kickers.** Small labels above a heading ("FEATURES", "Why
  us", "01 / Process"). Remove; the heading says it.
- **Headings on thin content.** A heading over one or two sentences. Merge it
  into the surrounding text.
- **Bold-titled bullets** where a sentence or two of prose reads better.
  (Rule 16 covers bold labels that restate their line.)

### Type (rendered UI)
- **Decorative italics in headings** ("Design that *feels* alive"). Set the
  whole heading in roman.
- **Mixed serif and sans.** Serif display, sans body, serif accents scattered
  around. Use one family; a second one only with a single fixed role, used the
  same way everywhere.

For more sentence-level patterns with examples, see the `copywriting` skill's
[`references/ai-tells.md`](../copywriting/references/ai-tells.md).
