---
paths:
  - "svg_output/**/*.svg"
  - "notes/**/*.md"
  - "design_spec.md"
  - "spec_lock.md"
---

# Slide and notes authoring

## SVG slides (`svg_output/NN_name.svg`, 1280×720)

- **Fonts.** Text uses `Shantell Sans, Segoe UI Semibold, Arial, sans-serif` plus `font-weight="bold"` for titles and labels. Body text uses `Shantell Sans, Segoe UI, Arial, sans-serif`. Code uses `Comic Shanns Mono, Consolas, Courier New, monospace`. Any new typeface needs a TTF in `fonts/` and an entry in `FONTS` in `embed_font.py`.
- **Colours.**

  | Role | Hex |
  |---|---|
  | Background | `#1F1D1B` |
  | Panel | `#2B2926` |
  | Text | `#E8E4DC` |
  | Secondary text | `#A39E96` |
  | Divider | `#4A4642` |
  | Accent (indigo) | `#8FA3B8` |
  | Sand | `#B9B2A6` |
  | Subtitle pink | `#D9A3A3` |

  No other hues.
- **Header block** (`<g id="header">`):
  - kicker at y=64: sentence case, 16 px, e.g. `04  Testing`
  - lowercase title at y=124, 38 px (keep acronyms and proper nouns: PC, CI, PR, GitHub, Docker)
  - one short pink subtitle at y=156, 17 px
  - content starts at about y≥172
- **Footer.** Only the page number `NN / 90` at x=1216, y=684, anchor end. No running brand footer.
- **Hand-drawn look.** Lines and frames are slightly uneven `path`s, e.g. `Q` curves with ±1 px jitter, rounded caps. Planned or unbuilt items use dashed frames.
- **Code text.** Indentation and spaces at `<tspan>` boundaries must be NBSP (U+00A0), or they collapse in export.
- **Wrapping.** Every text box exports as `wrap="none"`, so wrap long lines yourself with `<tspan x=… dy=…>`.
- **Slide count.** If you add, drop or reorder a slide, renumber:
  - the files
  - every footer `NN / 90`
  - the agenda on slide 03
  - the `# NN_name` headings in `notes/total.md`
  - `Page Count` in `design_spec.md`

## Speaker notes (`notes/total.md`)

- Write one `# NN_name` section per slide, separated by `---`. Sections must match the SVG file names.
- Start each section with the speaker name from the running order in `../report/script.md`, such as `[Eli]` or `[TBC]`, or `[Appendix]`. Spoken text is copied from that script; change it there first. Keep sources and stage directions out of the notes.
- Spell out numbers and URLs as they are spoken ("store dot four real computer dot com").
- When a slide's wording or facts change, update its notes in the same commit.
