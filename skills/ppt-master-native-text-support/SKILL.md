---
name: ppt-master-native-text-support
description: Maintain, reapply, and verify native multi-paragraph text support in PPT Master's SVG-to-PPTX converter. Use after PPT Master updates, when a semantic shape contains multiple direct SVG text components, or when conversion reports "at most one paragraph-based text component".
---

# PPT Master Native Text Support

Use this maintenance skill only for the installed personal `ppt-master` skill.

1. Run `scripts/apply_patch.py` with the bundled Python runtime. The operation is idempotent and stops if upstream code has drifted beyond the recognized converter implementation.
2. Run `scripts/verify_patch.py`. Do not claim support unless source validation and the regression test both pass.
3. After each upstream PPT Master refresh, repeat steps 1–2. Keep upstream attribution and license files unchanged.

The patch maps multiple direct `<text>` children of one semantic SVG shape to multiple DrawingML paragraphs inside that shape's single native `p:txBody`. Inline runs and paragraph properties are retained. Nested text structures remain rejected because they require separate native shapes or upstream SVG normalization.

