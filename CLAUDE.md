# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Group 56's slides for the COMP 3500SEF (Software Engineering, HKMU, lecture group L03) progress review. It's a 10-minute talk with all members on stage. The deliverable is `Group56_Progress_Review.pptx`; the group leader uploads it to the SE03 form at least 24 h before the lecture.

The repo root is a [ppt-master](~/tools/ppt-master) project. `svg_output/*.svg` (one file per slide) and `notes/total.md` are the source. Everything else is generated or reference material. The `README.md` describes the ppt-master directory layout.

The deck presents a separate repo, `../website` (Astro + UnoCSS + Bun storefront, live at https://website.ummit.workers.dev/). That repo changes quickly. Before you change any number on a slide (tests, commits, PRs, releases), re-check it there with `bun test`, `git log --oneline main | wc -l`, `gh pr list --state all` and `gh release list`. Mark anything not in that repo yet as "Proposed · not yet in repo".

## Commands

```bash
./build.sh                                   # full rebuild: check → split notes → finalize → export → copy → embed fonts
rsvg-convert -w 1280 svg_output/22_testing.svg -o /tmp/22.png   # preview one slide with the real fonts
```

- `build.sh` runs the ppt-master scripts with `~/tools/ppt-master/.venv/bin/python` (not the system python).
- The quality checker must run with `--json`. Without it, `svg_to_pptx.py` treats the report as stale, refuses to export, and the old export gets copied instead. `build.sh` already passes `--json`.
- `embed_font.py` post-processes the exported PPTX in two steps:
  1. It widens every `wrap="none"` text box by 25%. LibreOffice, Canva and Keynote wrap those boxes anyway; PowerPoint is unaffected.
  2. It embeds the TTFs from `fonts/`.
  Run it only on a fresh export, because running it twice widens the boxes twice.
- **Preview with `rsvg-convert`, not LibreOffice.** Even after widening, LibreOffice renders differ from PowerPoint. Use LibreOffice (`soffice --headless --convert-to pdf`) only to confirm that the pptx opens and the images appear.

## Conventions

- Commit regularly: after each finished change, make one-line conventional commits (`feat: …`, `fix: …`, `docs: …`, `chore: …`). Never push unless asked.
- Do not mention who did what, or anyone's workload, on slides or in notes.
- Plain English, no em dashes, no slogans. Don't claim anything you haven't verified in `../website`.
- Ask before redesigning. Content and style changes go through the user.
