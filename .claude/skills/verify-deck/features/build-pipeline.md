# Build pipeline

A clean rebuild turns `svg_output/` and `notes/total.md` into `Group56_Progress_Review.pptx` and `.pdf`, and the ppt-master quality gate reports zero errors.

## Sub-features

- `build-clean` the build starts from empty generated folders.
- `build-gate` the quality gate reports `With errors: 0`.
- `build-outputs` the pptx and the pdf both exist afterwards.

## How to get to it (user POV)

- A teammate edits a slide and runs `./build.sh review`.
- Someone restores the ppt-master skill and rebuilds.

## Driving it with verify.sh

Preconditions:

- `verify.sh doctor` passes and no lock is held.

- **Rebuild.** Run `.claude/skills/verify-deck/verify.sh build`. The log ends with the PPTX path and `embedded 3 font files`, and `ok    quality gate: 0 errors` is printed.
- **Outputs exist.** Run `ls -la Group56_Progress_Review.pptx Group56_Progress_Review.pdf`. Both files are newer than the build start.
- **Generated folders are gone.** Run `ls exports svg_final validation`. The command reports that none exist, because `build.sh` removes them at the end.
- **Proof.** Keep `/tmp/verify-deck-evidence/build.log`.

## Gotchas

- The quality checker must run with `--json`. Without it `svg_to_pptx.py` refuses to export and the old export gets copied; `build.sh` already passes it. If outputs look unchanged after an edit, read the build log for a stale-report error.
- A rebuild always changes the pptx and pdf bytes. Restore them with git if you changed no source.
- The ppt-master clone at `~/tools/ppt-master` is older than the commit pinned in `skills-lock.json`. Rebuild and re-run `check` after updating it.
