---
name: pptskill
description: Create, redesign, edit, review, beautify, or enhance PowerPoint/PPTX slide decks. Use for any request involving a presentation, slide deck, PPT, or PPTX, especially when executive/client-facing persuasion, editable PowerPoint output, narrative clarity, visual quality, a browser-based editing console, or high-fidelity art direction matters. New or rebuilt decks default to a Dashi PPT console delivery; native PPT Master is the primary workflow for existing-PPTX preservation and enhancement; Baoyu Design supplies an optional high-fidelity HTML design route and art-direction method.
---

# PPT Skill

Before selecting a route, template, or page composition, read and apply [PPT 去 AI 味设计规范](../ppt-editorial-design/SKILL.md). This user-required skill applies to every presentation task and to final rendered-page review, across all runtimes below.

Use the bundled **PPT Master** workflow as the primary authority for existing native-PPTX work: preserving masters, layouts, editable elements, and revision fidelity. Use **Dashi PPT** as the default delivery runtime for new or rebuilt decks so the user receives a browser-based control console as well as optional PPTX/PDF export. Use **Baoyu Design** when a high-fidelity HTML design exploration or a custom art-directed deck is the requested artifact.

## Required start

1. Resolve the absolute directory containing this file as `SKILL_DIR`.
2. Identify the artifact route before creating files:
   - **New deck, redesign, or a deck the user should adjust in a console:** use Dashi PPT. Set `DASHI_DIR` to `${SKILL_DIR}/dashi-ppt` and read `${DASHI_DIR}/SKILL.md` in full. Deliver the console as the canonical artifact, then export PPTX/PDF only when requested.
   - **Existing PPTX that must preserve its own master/layout/object structure:** set `PPT_MASTER_DIR` to `${SKILL_DIR}/ppt-master`, read `${PPT_MASTER_DIR}/SKILL.md` in full, treat its directory as the master skill's own `SKILL_DIR`, run its attribution guard, then follow its selected route exactly.
   - **Custom high-fidelity HTML deck, visual exploration, or a request expressly invoking Baoyu Design:** set `BAOYU_DIR` to `${SKILL_DIR}/baoyu-design` and read `${BAOYU_DIR}/SKILL.md` in full. Follow its harness instructions and use its deck/export route as the artifact runtime.
3. When native PowerPoint inspection, editing, rendering, or delivery is required, use the `Presentations` skill alongside the selected route.

Do not merge PPT Master, Dashi, and Baoyu generation runtimes in one artifact. When an existing-PPTX revision also needs console editing, deliver two explicitly related artifacts: the preserved native-PPTX revision and a Dashi console version built from the approved content. Never represent the console version as the original file's master/layout structure.

## Console delivery policy

For new or rebuilt decks, deliver Dashi's browser-editable HTML console by default. Keep its page controls, variant selection, text editing, media replacement, layout selection, and theme controls available in the delivered console. Use its selected-only export for ordinary client delivery; generate comparison variants only when the user asks to review alternatives.

Use Dashi's template/theme library for rapid visual exploration or user-adjustable layout. Do not remove or hide the console merely because a PPTX is also exported. For an existing PPTX that must preserve masters, layouts, or native editability, use PPT Master first; create the Dashi companion only when console editing is requested or is part of the standing delivery preference.

## Baoyu Design visual route

Use Baoyu Design as a distinct, full HTML design route when its custom visual method is the best fit. When Dashi is the selected artifact runtime, use Baoyu's visual thinking only as art direction if its relevant instructions are loaded; Dashi remains the sole runtime that builds and delivers the console. Do not transfer Baoyu HTML or CSS into a Dashi deck by copying it blindly.

## Durable authoring method

For a non-trivial deck, establish a compact page contract before visual production. Each page should have a page job, one audience-facing conclusion, the evidence or source behind it, the relationship the visual must make legible, and the takeaway a speaker should be able to say aloud. Treat page count and layout suggestions as consequences of that contract, not as quotas.

When the selected runtime supports a semantic intermediate representation, keep content intent separate from rendering details. Retain stable identifiers for pages and important objects, reading order and grouping, source provenance, and the boundary between preserved and editable content. Use that state to enable single-page revision without regenerating approved pages. Do not invent an extra schema when the active route already owns an equivalent plan, lock, SVG contract, or deck model.

Prefer native PowerPoint objects where downstream editing has business value: titles, body copy, key numbers, tables, charts, simple diagrams, process relationships, and recurring brand elements. Rasterize only the smallest visual region whose fidelity depends on effects or imagery that cannot be represented reliably in DrawingML. Never flatten a whole slide merely because one local effect is complex, and never force every decorative detail into native shapes when that visibly harms fidelity.

Use variants and confirmation selectively. Offer alternatives for high-impact or genuinely uncertain pages such as the cover, narrative pivot, key architecture, or final recommendation; do not require approval for every routine page. Preserve the last accepted page state, revise only the requested scope, and make it clear when a regenerated page may change composition rather than wording alone.

Quality assurance must combine structure and rendered evidence. In addition to the active runtime's gates, check as applicable: slide and source counts, missing or duplicated content, text overflow and clipping, objects outside the canvas, unintended overlaps, contrast, minimum readable type at whole-slide view, unresolved placeholders, broken media, editability of promised native objects, and successful PowerPoint open/save. For source-backed revisions, compare extracted or OCR text against the adopted source and distinguish intentional condensation from accidental loss. Repair the owning page or source model, then rerender the affected page and inspect the complete deck for continuity.

For Chinese policy and management presentations, preserve issuer, document number, date, policy level, and source traceability when they carry meaning. Separate what the policy requires from what the proposed system or project will build; translate dense clauses into audience decisions, implementation priorities, controls, and measurable outcomes without overstating the source. Use projection-readable phrasing and hierarchy, but do not impose universal limits such as a fixed number of bullets, words, colors, or layouts.

## Preference adaptation

Treat the user's current explicit instruction as authoritative. Reuse demonstrated preferences when the new task is materially similar—for example preservation of the original layout, larger projection-readable type, concise construction priorities, stronger policy context, or delivery of only the requested slide—but do not turn one correction into a universal rule. When a prior preference conflicts with the current artifact, audience, or instruction, follow the current task and state the trade-off only when it affects the result.

Learn from accepted and rejected revisions at the decision level: what the user wanted emphasized, preserved, simplified, enlarged, moved, or left untouched. Apply those patterns to later comparable work while keeping drafts, rejected alternatives, and internal reasoning out of the final deck.

## Revising an accepted deck

Start from the latest user-edited file. Reconcile the conversation in order: distinguish an accepted layout, a rejected draft, a later correction, and a preference expressly limited to this project. If the request is analysis only, review the deck without editing it.

For native-PPTX revisions, apply [revision integrity and final-file acceptance](references/revision-integrity.md). For a narrow edit, use the latest user-designated file and constrain the edit to the affected pages and objects. The reference covers product screenshot updates, chapter removal, directory spacing, and verification of the exact saved file.

- For “keep this form; replace the middle example”, lock the composition, other examples, reading order, palette and scale. Replace that evidence and its caption in place. Compare the revised page with the accepted reference at slide size. Check adjacent pages for repetition after inserting or moving a slide.
- For layout exploration, show distinct compositions with comparable content. For production, use the selected composition. Evaluate visual hierarchy at projected size: the evidence the audience should notice gets the space. Avoid unnecessary secondary labels and descriptions. Let the layout do the explaining.
- Match every screenshot to its source, context, action and supported result. Inspect originals when a reference contains thumbnails. Keep enough context to identify the exchange. A reply acknowledges receipt; completion needs separate evidence. Use the speaker's actual responsibilities and intentions, and put explanatory detail in notes when the screen already shows it.
- A browser prototype demonstrates browser behavior only. For an explicitly requested PPTX, verify the requested action in the target slideshow: enter the page, wait or click, observe the state change, and advance intentionally. Package integrity, trigger IDs, media frame counts and edit-mode previews are supporting checks. If target runtime testing is unavailable, state what remains unverified. After a reported failure, use the user's accepted fallback and check it through the same entry point.
- Deliver the requested whole artifact and align any script or companion preview to the same revision. Keep page-level previews as review aids. When working in stages, honor the user's hold on delivery until they ask for the finished deck.

For the implementation-engineer probation review and its revision history, read [the project-specific review](references/probation-review-revisions-zh.md). Its factual content, timeline, palette, layouts and animation timings belong to that project.

## Client and executive-facing guardrails

- Frame sensitive findings as industry patterns, management choices, or construction opportunities; never characterise the client as uninformed, deficient, or the problem.
- Lead with the audience's decision or management outcome, then establish the reasoning, delivery capability, and credible evidence behind it. Do not sell through feature lists, slogans, or unsupported superlatives.
- Keep claims factual, attributable, and proportionate. Distinguish the platform's capability, the implementation approach, and the outcome a client can reasonably expect.
- Make section covers projection-readable: high-contrast title, restrained decoration, and no faint or ornamental-first hierarchy.
- Before delivery, render the full deck and inspect every slide for narrative continuity, contrast, overflow, clipping, overlap, asset treatment, and empty placeholders. Preserve the original deck and deliver a separately named revision unless the user explicitly authorizes overwrite.

The bundled PPT Master package is MIT-licensed (copyright Hugo He); Baoyu Design is MIT-licensed (copyright Jim Liu); Dashi PPT remains a separately bundled AGPL-3.0 component with its original license intact.
