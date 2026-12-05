---
name: verify-deck
description: Verify the Group 56 slide deck (ppt-master project that builds Group56_Progress_Review.pptx and .pdf from svg_output/ and notes/total.md). Use before calling any slide, notes, font or numbering change done, and before publishing the PDF to drive.lamkin.me.
---

# Verify the deck

The "app" is a deck, not a server. What a user touches is `Group56_Progress_Review.pptx` (opened in PowerPoint) and the PDF at https://drive.lamkin.me/Group56_Progress_Review.pdf. This skill rebuilds both from source and proves the counts, numbering, notes, fonts and published copy all agree. Everything goes through `.claude/skills/verify-deck/verify.sh`.

## Launch

```bash
.claude/skills/verify-deck/verify.sh doctor    # first, and whenever anything looks off
.claude/skills/verify-deck/verify.sh build     # runs ./build.sh review from an empty generated state, takes about a minute
```

Ready means `build` printed `ok    quality gate: 0 errors` and exited 0. `build.sh` deletes `exports/`, `svg_final/`, `validation/` and the old `notes/NN_*.md` before it starts, so a renamed or dropped slide cannot leave a stale file behind. Never run `./build.sh review` yourself while `build` holds the lock.

The build rewrites `Group56_Progress_Review.pptx` and `.pdf` byte for byte differently each time (timestamps). If you only verified and changed no source, restore them with `git checkout -- Group56_Progress_Review.pptx Group56_Progress_Review.pdf` instead of committing noise.

Stop and cleanup: `verify.sh stop` releases the lock. Two builds cannot run side by side, because both write the same folders at the repo root. The lock makes the second one refuse.

## Doctor

`verify.sh doctor` is read-only. It checks the ppt-master venv and skill, `rsvg-convert`, `pdfinfo`, the two installed fonts, that no build lock is held, and prints the HEAD commit, tags and how many files are uncommitted. It exits non-zero on any FAIL. Fix a FAIL before building; a missing font makes every preview wrong.

## Drive

There is no browser. You drive the deck through its files:

- **Counts and numbering:** `verify.sh check` after a build. It cross-checks slide files, footers, `design_spec.md`, `spec_lock.md`, `notes/`, the pptx and the PDF.
- **House style and tags:** `check` also runs `verify.sh style [dir]` (every colour in the palette, every font size one the deck already uses, every subtitle pink, text colours, border colours, line widths, the background rect, text contrast by role and English-only text) and `verify.sh tags` (each tag in the README table exists, is on master and marks that many slides). Run either alone when you only need that part.
- **Look at slides:** `verify.sh render 22 23` writes PNGs with the real fonts. Open them with the Read tool. Do not judge layout from LibreOffice; it wraps `wrap="none"` boxes that PowerPoint does not.
- **Published copy:** `verify.sh public` compares the size at drive.lamkin.me with the local PDF. It is read-only.

Features and their recipes are in `features/README.md`. Pick the matching file.

## Evidence

Everything lands in `/tmp/verify-deck-evidence/` (override with `EVID=`): `build.log`, `check.txt`, `slide_NN.png`, `public.headers`. `stop` never deletes it.

Proof standards:
- Prove from the built artifacts (the pptx and the PDF), not from the SVG source alone. A source that looks right can still export wrong.
- Capture the command and its output, not just the final PASS.
- Look at the slide image for any change that touches layout, text or numbers. A passing count check says nothing about overflow.
- Numbers on slides (tests, commits, PRs, releases) come from `../website`, so re-check them there: `bun test`, `git log --oneline main | wc -l`, `gh pr list --state all`, `gh release list`.
- Never publish as a way of verifying. `cf r2 objects put` changes a public file. Only `public` (a read) is allowed during verification.

## Cleanup

`verify.sh stop`. It releases the lock and leaves the evidence. Restore the regenerated pptx and pdf if you did not mean to change them (see Launch). Never delete `.claude/skills/` or the `exports/` of another person's run; kill nothing by name.

## Helpers

`verify.sh doctor | build | check | render N... | public | stop`, in `.claude/skills/verify-deck/`. Run it from the repo root or any subfolder.
