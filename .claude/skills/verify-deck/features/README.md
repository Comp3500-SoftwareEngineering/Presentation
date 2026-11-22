# Deck verification map

This directory is the maintained source for verifying the Group 56 deck. Read this index, then use the matching feature file as the recipe.

## Baseline preconditions

- Work in the repo root. `verify.sh doctor` passes.
- Source is committed or intentionally dirty; say which in your report.
- Only drive a build that this run started (`verify.sh build` holds the lock).

## Driving conventions

- Start every recipe with `verify.sh doctor`. Rebuild with `verify.sh build` before checking artifacts.
- Run commands literally. The slide count is never hard-coded here: read it from `ls svg_output | wc -l`.
- Run `verify.sh stop` at the end.

## Proof and skip reporting

- Keep the command, its output and the feature ID with every artifact.
- UI proof for a slide is a PNG from `verify.sh render` that you actually looked at.
- Report a step you could not run with the command you tried and the unmet precondition. Do not call it verified through another path.

## Features

| File | What it proves |
|---|---|
| `build-pipeline.md` | A clean rebuild passes the quality gate and produces the pptx and PDF |
| `slide-numbering.md` | Files, footers, specs, notes and outputs all agree on the slide count and order |
| `speaker-notes.md` | Every slide has notes, in the pptx and in `notes/` |
| `fonts-and-render.md` | Fonts are embedded and slides render without overflow |
| `publishing.md` | The public PDF is the current one (read-only check) |

## Feature entry contract

Each feature file starts with an H1 and one paragraph. It then uses exactly four H2 sections: `Sub-features`, `How to get to it (user POV)`, `Driving it with verify.sh`, `Gotchas`.
