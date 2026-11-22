---
name: edit-slide-image
description: Put a real screenshot, a video frame or a short screen recording on a Group 56 slide. Find the highlight coordinates with a grid, crop, dim the context and draw pink hand-drawn boxes, redact secrets, cut and publish a clip, place the image in the SVG, register it for ppt-master and verify it in the PDF. Use whenever a real picture or video goes on a slide.
---

# Put a real image or video on a slide

`tool.py` does the pixels. Everything else is a checklist. Run it as `python3 .claude/skills/edit-slide-image/tool.py`. It needs Pillow (`sudo pacman -S python-pillow` on Arch) and ffmpeg. If Pillow is missing the script prints that command and stops.

| Command | Use |
|---|---|
| `grid IN OUT.png [--crop BOX] [--step 50]` | Draw labelled grid lines so you can read pixel coordinates |
| `still VIDEO SECONDS OUT.png [--crop BOX]` | Take one frame from a recording |
| `spotlight IN OUT.png [--crop BOX] [--spot BOX] [--sharp BOX] [--redact BOX]` | Dim the context, outline what matters, hide secrets |
| `selftest` | Check the script itself. Run it first if the script changed |

`BOX` is `x1,y1,x2,y2` in the pixels of the image after `--crop`. The crop itself is in the pixels of the source.

## Quick start

A GitHub Actions screenshot, with the two results highlighted:

```bash
T=.claude/skills/edit-slide-image/tool.py
python3 $T grid SOURCE.png /tmp/grid.png --crop 385,480,1426,1120     # then read /tmp/grid.png
python3 $T spotlight SOURCE.png images/ci_run.png --crop 385,480,1426,1120 \
  --spot 36,216,420,300 --spot 36,574,470,634 \
  --sharp 6,4,1041,44 --sharp 6,312,1041,350 --dim 0.75 --blur 0 --tint 0.1
```

## Steps for a screenshot

1. **Copy the source out first.** A pasted image shows its path in the message, for example `/tmp/claude-1000/<project>/<session>/images/8.png`. Treat that folder as temporary and copy the file to `/tmp/work/`.
2. **Choose the crop.** Keep only the part that carries the point. Drop browser chrome, side bars and any other window.
3. **Read coordinates from a grid.** Run `grid` with `--crop`, then open the result with the Read tool. Note the top and bottom row of each line to highlight. Give `--spot` the tight box. The tool adds 8 px of padding itself.
4. **Run `spotlight`.** Read the result. Every word must be legible. No outline may cut through a line of text. If one does, move that edge into the gap between rows and rerun.
5. **Save the PNG in `images/`** with a plain lowercase name such as `ci_run.png`.

## Look natural

The reader must be able to read everything. A heavy blur hid the log lines and the user rejected it.

- Dim the context to 0.75 to 0.85 with `--dim`. Leave `--blur` at 0.
- Keep the page chrome that gives context, such as step headers, sharp. Pass those regions as `--sharp`.
- `--spot` keeps a region sharp and draws a wobbly 4 px pink outline (`#D9A3A3`). Use two or three at most.
- `--tint 0.1` mixes in the deck background so a cold screenshot sits in the warm style.
- Blur only what must not be seen, such as names, emails, tokens and your own terminal. Use `--redact` for that, or crop it away. `--redact` is covered by `selftest` but has not been used on a real slide yet.
- Quote only numbers that are visible in the picture. If the slide says something is current, check the live source.

## From a screen recording to a slide

1. **Find a clean start.** Look at half-second frames and pick the first one without overlays or empty windows.
   ```bash
   ffmpeg -ss 19 -t 4 -i REC.mp4 -vf "fps=2,scale=320:-1" /tmp/f%02d.jpg
   ```
2. **Cut the clip.** Drop the sound, scale to 1080p, make it start fast in a browser. Keep the original recording untouched.
   ```bash
   ffmpeg -ss 19.6 -t 30 -i REC.mp4 -an -vf "scale=1920:1080,fps=30" -c:v libx264 -crf 22 -pix_fmt yuv420p -movflags +faststart OUT.mp4
   ```
   Look at the first and last frame. Cut anything that shows a terminal, chat or other private window, or crop the video to the browser.
3. **Take stills for the slide.** `tool.py still OUT.mp4 2 images/NAME_1.png --crop x1,y1,x2,y2`, at three moments that look different. Crop to the browser only.
4. **Publish the clip only when the user says so.** It is public. Check the command first, then upload, then check the link.
   ```bash
   cf r2 objects put NAME.mp4 --bucket-name drive --file OUT.mp4 --content-type video/mp4 --dry-run
   cf r2 objects put NAME.mp4 --bucket-name drive --file OUT.mp4 --content-type video/mp4
   curl -sI https://drive.lamkin.me/NAME.mp4      # want HTTP/2 200 and the same content-length
   ```
5. **Put the link on the slide** as monospace text. Do not commit the video to the repo, it is large.

## Place it on the slide

Copy the nearest slide in `svg_output/` and edit it. `bombadil_video` is a row of three stills with a link card. `ci_run` is one screenshot with callout cards. Use only the deck colours and font sizes (`verify.sh style` enforces them). Callout text is 20 or 24 px, small print is 14 px.

One image with a thin hand-drawn frame. Keep the group bounds equal to the image height, and keep groups from overlapping.

```xml
<g id="screenshot" data-pptx-bounds="64 196 720 443">
  <image href="../images/ci_run.png" x="64" y="196" width="720" height="443" preserveAspectRatio="xMidYMid meet"/>
  <path d="M 64.3 195.7 L 784.4 196.8 L 785.1 639.7 L 64.8 638.7 Z" stroke-linejoin="round" fill="none" stroke="#4A4642" stroke-width="1"/>
</g>
```

A callout card to put the key number next to the picture:

```xml
<path d="M 818.9 196.6 L 1217.2 195.9 L 1217.0 324.2 L 819.7 324.8 Z" stroke-linejoin="round" fill="#2B2926" stroke="#4A4642" stroke-width="1"/>
```

Choose the image width so the display scale stays above 0.6. Small log text is hard to read on a projector, so the callout cards repeat the numbers that matter.

## Register the image

ppt-master rejects an image it does not know. Add one line to the images list in `spec_lock.md`, and one row to the table in section VIII of `design_spec.md` with the real pixel size.

```
- ci_run: images/ci_run.png | source=user | crop=no-crop
| ci_run.png | 1041x640 | 1.63 | CI run evidence | Screenshot | Edited log with highlights | no-crop | user | Existing | website repo CI run | no-overlay | evidence |
```

Use `crop=no-crop` with `preserveAspectRatio="… meet"`. Use `crop=adaptive` only when the SVG uses `slice` on purpose.

## Insert the slide

A new slide renumbers every file after it, every footer, the notes headings, the outline blocks, the page_rhythm rows and the slide count in `README.md` and `CLAUDE.md`. `.claude/rules/deck-authoring.md` has the checklist and loads when you edit a slide. Add speaker notes in `notes/total.md`, with no URLs in them. Put references in `sources/references.md`.

## Verify

1. `.claude/skills/verify-deck/verify.sh build`, then `check`.
2. Look at the slide in the built PDF, for example `pdftoppm -r 80 -f N -l N -png Group56_Progress_Review.pdf /tmp/p`. An `rsvg-convert` preview of a single SVG never shows embedded images, so an empty frame there is normal.
3. Fix what the gate reports and rebuild. Then commit.

## Gotchas

- `crop=no-crop` together with `slice` fails the quality gate. Use `meet`.
- A group whose bounds overlap another group fails the gate. Size the bounds to the content.
- The image box must match the picture's aspect ratio, or `meet` leaves empty bands.
- Pasted images and the recording are not in git. Keep the edited PNG in `images/`, and keep the source path in your notes if the user may ask for a redo.
- A recording that shows another window can expose private text. Look at every frame you publish.

## What is proven

- `selftest` passes. It covers the spotlight, the redaction, the outline and the grid.
- `still` reproduced the Bombadil stills in `images/` pixel for pixel.
- `spotlight` made the current `images/ci_run.png`, and `grid` gave the coordinates used for its boxes.
- The ffmpeg cut and the upload command were run, the upload only with `--dry-run`.

Not tested: loading this skill from a fresh session.
