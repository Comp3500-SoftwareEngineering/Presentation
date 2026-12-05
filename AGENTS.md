# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Group 56's slides for the COMP 3500SEF (Software Engineering, HKMU, lecture group L03) progress review on 23 Nov 2026, with all members on stage. The deliverable is `Group56_Progress_Review.pptx` (49 slides); the group leader uploads it to the SE03 form at least 24 h before the lecture. A PDF and a PPTX copy are public at https://drive.lamkin.me/Group56_Progress_Review.pdf and https://drive.lamkin.me/Group56_Progress_Review.pptx (R2 bucket `drive`), and at the same paths on https://resource.hkmu-computer.win/ (bucket `resource`). Publish to both.

The repo root is a [ppt-master](~/tools/ppt-master) project. `svg_output/*.svg` (one file per slide) and `notes/total.md` are the source. Everything else is generated or reference material.

The deck presents a separate repo, `../website` (Astro + UnoCSS + Bun storefront, live at https://store.hkmu-computer.win/). That repo changes quickly. Before you change any number on a slide (tests, commits, PRs, releases), re-check it there with `bun test`, `git log --oneline main | wc -l`, `gh pr list --state all` and `gh release list`. Mark anything not in that repo yet as "Proposed · not yet in repo".

## Commands

```bash
./build.sh                                   # Group56_Final_Video.pptx (68 slides) from final_video/
./build.sh review                            # progress review, full rebuild: clean → check → split notes → finalize → export → copy → embed fonts → PDF
rsvg-convert -w 1280 svg_output/22_testing_map.svg -o /tmp/preview.png   # preview one slide with the real fonts
cf r2 objects put Group56_Progress_Review.pdf --bucket-name drive --file Group56_Progress_Review.pdf --content-type application/pdf   # publish the PDF (the PPTX goes the same way); repeat with --bucket-name resource
```

- `build.sh` runs the ppt-master scripts with `~/tools/ppt-master/.venv/bin/python` (not the system python). It deletes `exports/`, `svg_final/`, `validation/` and the old split notes first, so a renamed or dropped slide leaves nothing behind.
- Before calling a change done, run the committed verification skill: `.claude/skills/verify-deck/verify.sh doctor | build | check | render N | public | stop` (recipes in `.claude/skills/verify-deck/features/`). `check` cross-checks slide count, footers, specs, notes, pptx and PDF. Do not publish just to verify.
- To put a real screenshot or a video frame on a slide, follow the committed skill `.claude/skills/edit-slide-image/`. It crops, dims the context, draws the pink highlight boxes and says how to register the image.
- The quality checker must run with `--json`. Without it, `svg_to_pptx.py` treats the report as stale, refuses to export, and the old export gets copied instead. `build.sh` already passes `--json`.
- `embed_font.py` post-processes the exported PPTX in two steps:
  1. It widens every `wrap="none"` text box by 25%. LibreOffice, Canva and Keynote wrap those boxes anyway; PowerPoint is unaffected.
  2. It embeds the TTFs from `fonts/`.
  Run it only on a fresh export, because running it twice widens the boxes twice.
- **Preview with `rsvg-convert`, not LibreOffice.** Even after widening, LibreOffice renders differ from PowerPoint. Use LibreOffice (`soffice --headless --convert-to pdf`) only to confirm that the pptx opens and the images appear.
- `skills-lock.json` pins the ppt-master skill. The installed copy in `.claude/skills/` is 79 MB and git-ignored.
  - `npx skills experimental_install -y` restores exactly the pinned version.
  - `npx skills update` moves the skill to the latest commit and rewrites `skills-lock.json`.
  - `build.sh` still runs the clone at `~/tools/ppt-master` (older than the pinned commit), so after any ppt-master update rebuild and confirm 49 slides and 49 notes.
- The per-slide files `notes/NN_name.md` are generated from `notes/total.md` by every build, but they stay tracked. Edit `total.md` only.
- Inserting, dropping or reordering a slide renumbers everything. See `.claude/rules/deck-authoring.md` for the checklist.

## Team contributions

Four members each have a tag that marks the deck after their work was merged in:

| Tag | Member | Deck after merge |
|---|---|---|
| `v1-ummit` | UmmIt | 26 slides, before any PR |
| `v2-ryanchau` | Ryan Chau (PR #1) | 35 slides |
| `v3-ericli0408` | Ericli0408 (PR #3) | 38 slides |
| `v4-sideman759` | sideman759 (PR #4) | 40 slides |

PR #2 was pushed by mistake; it is the same work as #3, so ignore it. From PR #6 only slide 16 is in the deck.

Members send their work as a zip or pptx in a PR. Handle one PR at a time and never batch:

1. Unzip into a separate folder under `/tmp`, never inside the repo. Show the user what changed and wait for their go-ahead. Draw before and after slides side by side, because a text diff is hard for them to read.
2. Merge the content into the deck with a three-way merge against the `v1-ummit` slides: only the member's own changes go onto the current slides, with no extra rewriting. Footers are the only expected difference, so strip page numbers before comparing.
3. Add, don't replace. Keep our slide and add theirs as a new page, unless the user says otherwise.
4. Verify any new claim in `../website` first. Then rebuild, commit, and tag `vN-name` on that commit. Tag only after the content is in the deck, never before.
5. Push only when the user asks. Moving a published tag means deleting it on the remote and pushing it again, without `--force`.
6. Leave an approving review that says LGTM, with a short comment on what was merged, on the PR. An approve is a public statement of approval, so write it only after the user has agreed to the merge.

## Rules and what enforces them

CI runs `verify.sh check` on every push to master and every pull request (`.github/workflows/verify-deck.yml`), so a row marked `check` is enforced in CI as well as locally. CI cannot build, because that needs ppt-master and the fonts, so it checks the committed sources, pptx and PDF.

When the user corrects you, fix the mistake, then add or tighten a row here. A rule with nothing enforcing it is a repeat waiting to happen, so move it up a level in the same change.

| Rule | Enforced by |
|---|---|
| Slide count, numbering, footers, notes, pptx and PDF all agree | `verify.sh check` (counts) |
| Only the palette colours and font sizes the deck already uses; every subtitle pink | `verify.sh style`, part of `check` |
| Text uses only the five text colours, borders only the border colours and line widths 1 to 3, every slide has the #1F1D1B background, text contrast is at least 4.5 | `verify.sh style`, part of `check` |
| Deck text is English only | `verify.sh style`, part of `check` |
| A tag is on master and marks the slide count in the README table | `verify.sh tags`, part of `check` |
| No stale notes or generated files after a rename or drop | `build.sh` clears them first |
| The published PDF matches the local one | `verify.sh public`, read-only |
| Warning and slide counts in messages are computed, never typed | `build.sh` and `verify.sh` compute them |
| A deck changes only through its SVG sources, notes and build script, never by editing a PPTX, and this includes `final_video/` | Nothing. A check that rebuilds `final_video/` and compares it with the committed PPTX could enforce it |
| One PR at a time, and ask before merging or tagging | Nothing. GitHub branch protection could enforce it |
| Small cards use hand-drawn borders, flat panels only for code | Nothing. Code panels look the same to a linter |
| Do not commit or push unless asked, and never publish to verify | The harness asks for permission on push. Nothing else |
| Check numbers on slides against `../website` | Nothing |

## Conventions

- Commit regularly: after each finished change, make one-line conventional commits (`feat: …`, `fix: …`, `docs: …`, `chore: …`). Never push unless asked.
- Do not mention who did what, or anyone's workload, on slides or in notes.
- All deck text is English only: slides, speaker notes, `design_spec.md` and `spec_lock.md`. Full-width test input such as `ＲＴＸ４０７０` is data, not prose. Chat with the user may be in Chinese.
- Plain English, no em dashes, no slogans. Don't claim anything you haven't verified in `../website`.
- Ask before redesigning. Content and style changes go through the user.
- References for talks and videos go in `sources/references.md`, not in speaker notes. Notes are read aloud.
