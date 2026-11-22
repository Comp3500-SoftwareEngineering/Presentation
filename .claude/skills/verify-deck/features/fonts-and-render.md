# Fonts and rendering

The deck uses Shantell Sans and Comic Shanns Mono, both embedded in the pptx, and slides render without overflowing their boxes.

## Sub-features

- `fonts-embedded` the pptx embeds three font files and the theme font is Shantell Sans.
- `fonts-installed` both fonts are installed for previews.
- `render-clean` a rendered slide has no text running past its frame.

## How to get to it (user POV)

- A viewer opens the pptx on a machine without the fonts, or a teammate previews a slide.

## Driving it with verify.sh

Preconditions:

- `verify.sh doctor` shows both fonts installed. A fresh `verify.sh build` finished.

- **Embedded.** Run `verify.sh check`. The lines `pptx embeds Shantell Sans…` and `theme font is Shantell Sans` start with `ok`.
- **Render the busiest slides.** Run `verify.sh render 22 23 28`. Open each PNG: text stays inside its panel and nothing overlaps.
- **Proof.** Keep the PNGs in `/tmp/verify-deck-evidence/`.

## Gotchas

- Judge layout with `rsvg-convert` (what `render` uses). LibreOffice and Canva wrap text that PowerPoint does not, so their renders show false overflow.
- `embed_font.py` widens every `wrap="none"` box by 25% and must run only once per export; `build.sh` does that.
- I could not verify the embedded fonts display in PowerPoint itself. That needs a person opening the file.
