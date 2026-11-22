# Slide numbering

Every place that counts or numbers slides agrees: the SVG file names, the footers, `design_spec.md`, `spec_lock.md`, the notes, the pptx and the PDF.

## Sub-features

- `num-files` svg files are numbered 01 to N with no gap.
- `num-footers` each footer except the cover's reads `NN / N` for its own file number.
- `num-specs` Page Count, the outline blocks and the page_rhythm rows all equal N.
- `num-outputs` the pptx slides and the PDF pages equal N.

## How to get to it (user POV)

- A viewer pages through the deck in PowerPoint or the PDF and sees the page number.
- A teammate inserts, drops or reorders a slide.

## Driving it with verify.sh

Preconditions:

- A fresh `verify.sh build` finished.

- **Run the cross-check.** Run `.claude/skills/verify-deck/verify.sh check`. Every line starts with `ok` and the last line is `RESULT PASS`.
- **Look at a footer.** Run `verify.sh render 1 <N>` where N is the last slide. Both PNGs show the page number bottom right and the last one reads `N / N`.
- **Proof.** Keep `/tmp/verify-deck-evidence/check.txt` and the two PNGs.

## Gotchas

- The cover (slide 01) has no page number on purpose, so `check` skips it.
- Inserting a slide means renumbering every file after it, every footer, the agenda, the notes headings, the outline blocks and the page_rhythm rows. `.claude/rules/deck-authoring.md` has the checklist. `check` catches whatever you miss.
- Section divider slides count as slides. The deck is longer than its talk, so the number is not the number of minutes.
