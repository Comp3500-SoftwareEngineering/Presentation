# Speaker notes

Every slide has speaker notes. They live in `notes/total.md`, are split into `notes/NN_name.md` by the build, and are embedded in the pptx.

## Sub-features

- `notes-source` each slide has a non-empty section in `total.md`.
- `notes-split` the split files match the slide names one to one.
- `notes-pptx` the pptx has one notes slide per slide.

## How to get to it (user POV)

- A presenter opens Presenter View in PowerPoint and reads the notes.

## Driving it with verify.sh

Preconditions:

- A fresh `verify.sh build` finished.

- **Run the cross-check.** Run `verify.sh check`. The lines about `notes/total.md` headings, split notes, empty notes and notes slides all start with `ok`.
- **Read one.** Run `unzip -p Group56_Progress_Review.pptx ppt/notesSlides/notesSlide22.xml | sed 's/<[^>]*>/ /g'`. The text is the note for slide 22 and starts with a speaker tag such as `[Speaker E`.
- **Proof.** Keep `/tmp/verify-deck-evidence/check.txt` and the printed note.

## Gotchas

- Notes are read aloud. Do not put URLs or source lists in them; `sources/references.md` holds those.
- Edit `notes/total.md` only. The split files are overwritten by every build.
- The notes slide number equals the slide number only if the build was fresh; stale files after a renumber fail `check`.
