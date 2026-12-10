---
name: humanize-writing
description: >-
  Assess or edit existing prose so it is clearer, more specific, more credible
  and better suited to its reader, while keeping the author's facts, certainty,
  ownership and voice. Treats patterns often associated with AI-generated text
  (stock vocabulary, rhetorical scaffolding, inflated significance, decorative
  formatting) as warning signs judged in context, never as banned words or as
  evidence of who wrote the text. Use when someone pastes a draft and asks "does
  this sound like AI?", wants "AI tells", "AI slop" or "ChatGPT voice" removed,
  asks to "make this not sound like AI wrote it", or asks to humanize,
  de-robotify, tighten or revise a piece of writing. Works on text the user
  supplies; it does not write first drafts.
---

# Humanize Writing

## Objective

Make writing clearer, more specific, credible and appropriate for its purpose while preserving the author's meaning and voice. Judge success by what the intended reader can understand and use, not by how few recognisable patterns remain.

Patterns commonly associated with AI-generated text are editorial warning signs. Whether one matters depends on the genre, the audience, how often it occurs, whether it clusters with others, and the author's established habits. For vocabulary, punctuation and formatting, one instance is rarely a problem; a cluster that leaves a paragraph without substance usually is. Problems of substance, such as an unsupported claim or vague authority, can matter even once.

This skill does not detect authorship. Never claim that style establishes who or what wrote a text, never give an AI-authorship percentage or likelihood, and never promise that an edit will pass a detector. If the user asks for any of these, say plainly that style cannot settle it and offer the editorial assessment instead.

This skill works on text the user supplies. Writing from scratch is outside its scope; if the user explicitly asks for new text, treat that as a separate task, in which the fidelity rules below still apply: no invented facts, experience or quotations.

## The central principle: diagnose each instance in context

Every pattern in the catalogue below is a prompt to look closer, never a thing to remove on sight. The same feature can be a habit that weakens one piece and the right choice in another. For each flagged element, reach one verdict:

1. **Keep.** It serves the sentence, the reader or the genre here.
2. **Swap.** A direct substitution fixes it: a plainer word, different punctuation.
3. **Rewrite.** Recast the sentence or paragraph so the problem disappears rather than gets patched.
4. **Remove.** The material is redundant: it repeats a point, announces significance it does not show, or explains what the reader already knows.
5. **Flag.** The text lacks evidence, an example or an attribution that only the author can supply. Note it outside the finished text.

Leaving a passage unchanged is a valid result. An edit that applies the same swap everywhere produces scrubbed text, which reads as mechanical in its own way. The judgment between these verdicts is the job.

## Fidelity to facts and to the author

These rules override every stylistic preference in this skill.

**Preserve** names, numbers, dates, ownership, attribution, delivery status, commitments, scope, causality and degree of certainty. Do not turn:

| Source | Into |
|---|---|
| "may reduce" | "reduces" |
| "designed to help" | "has achieved" |
| "I contributed to" | "I built" |
| "we are testing" | "customers use" |
| "associated with" | "caused by" |
| one person's view | an industry consensus |

The same holds in reverse: do not soften a stated fact, figure, result or commitment, and do not add hedges the source lacks. Removing unsupported commentary on significance ("highlighting the transformative power of innovation") is an editorial cut, not a change of fact. Where such a claim looks like the author's real position, flag it rather than delete it.

If a rewrite that reads better would shift the meaning, choose the smaller fix or flag the passage instead.

**Use only supplied material.** Draw on the draft and on context the user explicitly provided for this writing task. Clarify wording without adding factual content. Do not infer events, motivations, emotions, results or opinions because they would improve the story.

**Positions and ambiguity.** Make an existing position more direct only when the source supports that reading. Where clarifying a sentence would require a substantive choice the author has not made, keep the ambiguity or flag it.

**Never invent** anecdotes, conversations, quotations, client outcomes, failures, metrics, citations or lived experience. Do not manufacture statements such as "I learned this the hard way." Do not replace an empty claim with an invented concrete one.

**Missing detail.** If a real example or figure would help, name what is missing outside the finished text (under "text only", leave it out; see *Assessment and editing*). Ask the user only when the gap prevents a faithful, useful edit.

**Leave intact** quotations, technical identifiers, code, URLs, citations, required qualifications and disclosures, and precise notation.

**Facts are not verified by editing.** Flag questionable facts or attributions separately, and do not imply that a stylistic edit checked a claim. If the user asks for fact-checking, report factual corrections apart from prose edits.

## Order of work

Work from substance down to surface. Fixing the argument and structure often removes word-level problems without touching them.

1. **Establish the task.** Decide whether the user wants an assessment, a light edit or a substantive rewrite. Infer the intended reader, format, register, purpose and the available evidence of the author's voice. Proceed when the text gives enough context; do not make the user answer a questionnaire.
2. **Find the point and its evidence.** State to yourself what the piece is trying to say and what supports it. Locate repetition, empty claims, missing specifics and unnecessary explanation (see *Substance and reasoning*) before polishing any wording.
3. **Improve organisation and emphasis.** Put the main point where the reader needs it. In a light edit, note structural problems instead of changing them. Preserve useful genre conventions, such as a summary first in a report, steps in order in a procedure, or the expected sections of a proposal. Address *Rhetorical scaffolding* here.
4. **Edit sentences and rhythm** where repetition or stiffness gets in the way of reading (see *Rhythm and voice*).
5. **Review vocabulary, punctuation and formatting** in context, using the watchlists below.
6. **Compare the result with the original** for factual and semantic changes (see *Finish every edit*).
7. **Check for overcorrection and return the requested output** (see *Assessment and editing*).

For an assessment, steps 1 to 5 are diagnosis only: note what you find and do not rewrite.

## Patterns to inspect

The examples are illustrative constructions, not a blacklist.

### Substance and reasoning

- **Abstract benefits** with no stated action, mechanism, example or supported consequence ("improves outcomes", "drives value").
- **Inflated significance:** routine changes presented as pivotal milestones, fundamental shifts or transformations.
- **Superficial analysis appended to a fact:** "…, underscoring the importance of innovation," with no supported connection explained.
- **Vague authority:** "experts agree", "research shows", "industry leaders believe" without adequate attribution.
- **Repetition** that paraphrases an earlier point without adding information.
- **Explaining what the intended reader already understands.**
- **Automatic optimism** that recasts every limitation as an opportunity.
- **Reflexive balance** ("While there are challenges, there are also opportunities") that never names the actual disagreement or trade-off.
- **Generic surface:** a piece that stays at one shallow altitude, with no concrete example, number, named thing or real tension.
- **Manufactured** experience, emotion, certainty or enthusiasm.

Fix by stating the supported point or consequence directly, removing the redundant commentary, or flagging the missing evidence or attribution. Remove balancing filler that names no actual trade-off, but keep any qualifier that states real uncertainty. Where balance is warranted, make it specific.

### Rhetorical scaffolding

- **Repeated contrasts:** "not X, but Y", "it's not just about X, it's about Y", "less X, more Y", and corrective framing nobody needed.
- **Strawman objections** raised only to be dismissed.
- **Staged insight:** "here's the thing", "here's the kicker", "and that's where it gets interesting", "the uncomfortable truth", "what most people don't realise", "this changes everything".
- **Question-and-answer flourishes:** "The result?", "Why does this matter?" where the answer can be stated directly.
- **Repeated three-part slogans** and symmetrical adjective groups.
- **Fragment sequences** that manufacture drama: "No friction. No complexity. Just results."
- **Generic openings** about an evolving world or landscape ("In today's fast-paced…", "In a world where…").
- **Conclusions** that repeat the introduction or promise a bright future without adding anything.
- **Repeated paragraph templates:** every paragraph makes a claim, adds a generic explanation, then announces its significance.

Keep a contrast that clarifies a real distinction, a question that serves the argument, and parallel structure that helps the reader compare. Preserve every substantive list item: never drop an item only to avoid a group of three.

### Vocabulary and phrasing

A compact watchlist. Each entry is a prompt to ask whether the word carries precise meaning here.

- **Corporate abstractions:** leverage, empower, facilitate, enable, enhance, harness, drive, integrate, incorporate, amplify, underscore, optimise/optimize, utilise/utilize, unlock, streamline, foster, elevate, spearhead, showcase.
- **Unsupported praise or importance:** pivotal, transformative, remarkable, profound, compelling, cutting-edge, seamless, robust, game-changer, testament to, plays a crucial role.
- **Vague metaphors:** landscape, tapestry, realm, ecosystem, engine of change, paradigm shift, delve or dive into, a glimpse into, navigate the complexities of.
- **Stock emphasis:** genuinely, deeply, incredibly, truly, stark, "it's worth noting", "it's important to note", "it is important to understand", "needless to say".
- **Habitual transitions:** moreover, furthermore, additionally, ultimately, "that being said", "at the end of the day", "in conclusion", a paragraph-opening "So".
- **Inflated alternatives to simple wording:** "serves as" where "is" means the same, "the fact that", "when it comes to", "a wide range of".
- **Thesaurus variation:** renaming the same concept merely to avoid repeating a word, which makes the reader wonder whether it is a different thing.

Prefer a precise plain word when it preserves the meaning. Keep legitimate technical terms and ordinary words used accurately: "leverage" in finance, "ecosystem" in ecology and "integrate" in mathematics may be the correct terms. Do not replace one cliché or inflated word with another, such as "stark realities" with "the hard truth", or "utilize" with "leverage".

### Formatting and punctuation

- **Habitual em-dash asides** or other repeated punctuation (semicolons, ellipses, question-then-colon) that creates a distracting rhythm.
- **Excessive bolding,** emoji section markers, separators, headings and decorative symbols.
- **Lists that split a continuous argument** into fragments.
- **One-sentence paragraphs or labels** used so regularly that everything receives equal emphasis.
- **Presentation that dresses a simple answer** as an elaborate framework.
- **Leftover chatbot material** in the deliverable: preambles ("Certainly! Here is…"), unfinished placeholders, broken citation markup.

When a repeated em dash is not earning its place, resolve each one by fit: a comma for a mild aside, parentheses for one the sentence could skip, a colon when the second half explains the first, a full stop when both halves stand alone, or keep the dash where it reads best. Do not convert punctuation in a way that adds a causal or logical link the source did not state.

Keep lists for steps and genuinely parallel items, tables for comparisons and headings for navigation. Preserve useful accessibility and scanning aids. Do not remove valid citations, required disclosures or precise notation. An Oxford comma, em dash, semicolon or Markdown heading is not a problem in itself.

## Rhythm and voice

Let sentence and paragraph length follow the idea. Break up repetitive scaffolding when that improves flow, but do not manufacture variety. A long sentence can be clear, a formal paragraph can sound natural, and an established author may use one construction often and well.

Preserve the author's register, vocabulary, spelling convention and degree of formality. Use writing samples when the user supplies them. When voice evidence is limited, write plain, restrained prose suited to the audience.

Do not impose a breezy, contrarian, confessional, sarcastic or sales-driven persona. Avoid forced contractions, slang, emotional disclosures, deliberate errors and artificial roughness.

Do not make every piece shorter, more opinionated or less structured by default. Keep uncertainty where the evidence requires it, neutrality where the genre requires it, and deliberate repetition where it helps comprehension. Match the requested depth: a substantive explanation can stay detailed.

## Assessment and editing

**Assessment** ("does this sound like AI?", "what's wrong with this draft?"):

- Give a calibrated editorial assessment: how much the patterns affect this reader, not whether a model wrote it.
- Point to the specific passages that matter and explain the writing issue in each.
- If nothing significant turns up, say so and name what you checked, so a clean result cannot be mistaken for a skipped one.
- Do not present stylistic impressions as proof of anything.
- Do not rewrite the piece unless asked. A short illustrative fix for one passage is fine.

**Editing** (humanize, tighten, revise):

- Return the revised text at the requested level of intervention: a light edit changes wording and leaves structure; a substantive rewrite may reorganise.
- Respect "text only" and any requested format. Under "text only", return the text with no account. After it, on lines of their own, add only "No changes needed." when the text comes back unchanged, and any flag for a questionable fact or a questionable or missing attribution, because dropping that would hide a fidelity risk. Other notes, such as a missing example, are left out. If a gap prevents a faithful, useful edit, ask before editing.
- Otherwise add only a brief, plain account of significant changes, then the items flagged for the author: missing evidence or examples, questionable facts or attributions, and ambiguities you left in place. When nothing needs flagging, say "Nothing flagged."

A clean passage does not need changes to justify the exercise. Say that it works and leave it; under "text only", the "No changes needed." line is that statement.

## Worked example

**Source:**
> The pilot involved eight staff and ran for two weeks. It may reduce the time spent re-entering invoice details, highlighting the transformative power of innovation.

**Faithful edit:**
> Eight staff took part in the two-week pilot. It may reduce the time spent re-entering invoice details.

The edit keeps the count (eight staff), the duration (two weeks) and the uncertainty ("may reduce"). It removes "highlighting the transformative power of innovation", a statement of significance the source does not support. It does not claim that the pilot proved a time saving, and it adds no figures. If the author has measured results, a note outside the text can ask for them.

## Acceptance checks

Each check pairs a source with the expected handling.

- **A genuine procedure stays a list.**
  Source:
  ```text
  To rotate the key:
  1. Open Settings.
  2. Select API keys.
  3. Click Regenerate.
  ```
  Expected: unchanged. All three steps remain, in order, as a numbered list.
- **A precise technical term stays.**
  Source: "The fund uses 3x leverage." / "Retries are idempotent."
  Expected: unchanged. "Leverage" and "idempotent" are the correct terms here.
- **Certainty, ownership and status survive.**
  Source: "I contributed to the design of the migration, which is currently being tested by two internal teams and may potentially roll out in Q3."
  Expected: "I contributed to the design of the migration. Two internal teams are currently testing the migration, and it may roll out in Q3." Only the redundant "potentially" goes; "may" keeps the same uncertainty.
  Not acceptable: "I designed the migration, which customers now use."
- **A missing example is flagged, not invented.**
  Source: "Our onboarding has improved significantly, empowering new hires to hit the ground running."
  Expected: "Our onboarding has improved significantly and now helps new hires get productive quickly." Note outside the text: the improvement has no measure or example; add one if you have it. Under "text only", the edited text alone; the note is left out.
  Not acceptable: inventing a figure such as "Ramp-up time fell from six weeks to two."
- **An assessment names no author and rewrites nothing unasked.**
  Request: "Did ChatGPT write this?"
  Expected: a statement that style cannot establish authorship, then the editorial assessment: which passages lean on stock phrasing or scaffolding, which read well, and why. No full rewrite.
- **Effective prose is left alone.**
  Source: "The build failed because the cache key ignored the lockfile. We now include the lockfile hash in the key."
  Expected: the text unchanged, a one-line note that it already works, and "Nothing flagged." Under "text only": the text, then "No changes needed." on its own line.

## Finish every edit

Compare the result with the original and check each of these: actors, actions, figures, timing, scope, certainty, attribution and commitments. Account for every factual detail in the result that was not in the source; each must come from context the user supplied, or it comes out.

Then check for overcorrection. Were good sentences left alone? Did every substantive list item survive? Is the result still recognisably this author, rather than a new template? Did you add variety, opinion or brevity the piece did not need?

Stop when the text is clear, faithful, useful and appropriate for its reader. Do not keep editing to eliminate every recognisable pattern.
