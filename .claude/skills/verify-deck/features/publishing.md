# Publishing the PDF

The PDF at https://drive.lamkin.me/Group56_Progress_Review.pdf is the same file as the local build.

## Sub-features

- `pub-reachable` the public URL answers 200.
- `pub-current` its size equals the local PDF.

## How to get to it (user POV)

- Anyone opens the lamkin.me link.

## Driving it with verify.sh

Preconditions:

- A local `Group56_Progress_Review.pdf` exists.

- **Compare.** Run `.claude/skills/verify-deck/verify.sh public`. It prints `HTTP/2 200` and `ok    published size N == local N`.
- **Proof.** Keep `/tmp/verify-deck-evidence/public.headers`.
- **If it differs.** Report it. Republishing is a separate, deliberate step: `cf r2 objects put Group56_Progress_Review.pdf --bucket-name drive --file Group56_Progress_Review.pdf --content-type application/pdf`, only when the user asks.

## Gotchas

- Never publish to verify. The bucket is public.
- Size equality is a strong hint, not a byte comparison. For certainty, download and run `pdfinfo` for the page count.
- A rebuild changes the PDF bytes, so right after a rebuild the sizes can legitimately differ even though the content is the same.
