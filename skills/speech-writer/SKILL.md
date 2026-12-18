---
name: speech-writer
description: Turn documents, PDFs, webpages, presentations, outlines, notes, or source material into natural audience-ready speeches, presentation scripts, speaker notes, narration, or teleprompter copy. Use when the user asks for an 演讲稿, 发言稿, 汇报讲稿, 逐页讲稿, 讲者备注, 口播稿, 串词, speech, talk track, speaker notes, narration script, or teleprompter version. Do not activate for ordinary summaries or slide creation unless spoken delivery is requested.
---

# Speech Writer

Produce a script that sounds spoken, respects the source, fits the setting, and is usable without substantial rewriting.

## Determine the brief

Use explicit user instructions first. Otherwise infer reasonable defaults from the source and state only consequential assumptions in the delivery. Determine the audience, occasion, speaker role, objective, language, tone, target duration, and whether the result is a continuous speech, page-by-page speaker notes, narration, or teleprompter copy.

Do not block on optional details. Ask only when a missing fact would materially change the message, authorization, or factual meaning.

## Ground the content

- Preserve the source's claims, numbers, names, dates, commitments, and uncertainty.
- Do not invent quotations, cases, results, policies, endorsements, or personal experiences for the speaker.
- Clearly mark optional placeholders such as `[补充本人经历]` when authentic personal material is unavailable.
- When current or high-stakes facts matter, verify them with appropriate authoritative sources and keep citations outside the spoken prose unless the user wants them read aloud.
- Separate source-backed statements from suggested interpretation or rhetoric.

## Write for the ear

- Prefer short sentences, concrete verbs, natural transitions, and varied cadence.
- Convert headings and bullet fragments into connected spoken logic; do not merely read the source aloud.
- Open with relevance, tension, a concrete scene, or the central question. Avoid ceremonial filler unless the occasion requires it.
- Give each section one job, make transitions explicit, and end with a memorable conclusion or clear action.
- Use repetition sparingly and intentionally. Avoid stacked slogans, inflated claims, generic AI phrasing, and excessive parallelism.
- Match formality to the speaker and audience. Preserve necessary institutional terminology while explaining dense language in speech-friendly terms.

## Fit the duration

Estimate timing from a natural read, allowing pauses around slide changes, demonstrations, quotations, and audience interaction. If the draft substantially misses the requested duration, revise it rather than merely changing the stated estimate.

When no duration is given, choose a practical length for the context and report the approximate speaking time.

## Output modes

### Continuous speech

Deliver a polished title and speech body. Add section labels only when they help rehearsal; omit document-like headings when they would interrupt delivery.

### Presentation speaker notes

For each slide, provide the slide number or stable title, the spoken script, an optional transition, and timing only when useful or requested.

Do not repeat every visible bullet. Explain the point, evidence, implication, and connection to the next slide. Never assign spoken content to a slide before verifying the actual slide order.

If the user asks to write notes into a PPTX, use the applicable presentation-editing Skill to make the file change and preserve the original unless overwrite is explicitly requested. Use PPT Master when its routing matches the PPT task; this Skill owns the spoken content, while the presentation Skill owns PPTX manipulation and verification.

### Teleprompter copy

Use short paragraphs, breathable line breaks, readable punctuation, and explicit cues such as `[停顿]`, `[换页]`, or `[强调]` only when they improve delivery. Avoid dense annotations.

### Narration or voiceover

Write self-contained narration that remains understandable without a live speaker. Describe essential visual information that listeners cannot infer, but do not narrate decorative details.

## Quality check

Before delivery, verify:

- the message has a clear opening, development, and conclusion;
- all source-critical facts remain accurate and internally consistent;
- the wording can be spoken naturally in one pass;
- timing is plausible;
- slide references align with the actual deck when applicable;
- stage directions are distinguishable from words meant to be spoken;
- the final artifact contains only adopted content, not drafting commentary.

