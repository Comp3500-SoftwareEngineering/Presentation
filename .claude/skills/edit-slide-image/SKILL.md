---
name: edit-slide-image
description: Prepare a screenshot or a video frame for a Group 56 slide. Extract a frame from a screen recording, crop it, point at the part that matters with a soft spotlight and hand-drawn pink boxes, redact secrets, and register the image so ppt-master accepts it. Use whenever a real screenshot goes on a slide.
---

# Edit a slide image

One script does the pixels. Run it with `python3 .claude/skills/edit-slide-image/tool.py`. It needs Pillow (`sudo pacman -S python-pillow` on Arch) and ffmpeg. If Pillow is missing, the script prints that command and stops.

```bash
tool.py still VIDEO SECONDS OUT.png --crop x1,y1,x2,y2
tool.py spotlight IN OUT.png --crop x1,y1,x2,y2 --spot BOX --spot BOX --sharp BOX --redact BOX
tool.py selftest
```

`BOX` is `x1,y1,x2,y2` in pixels of the image after `--crop`. Run `selftest` first if the script was changed.

## Look natural

The reader must be able to read everything. A heavy blur hid the log lines, so the user rejected it.

- Dim the context to 0.75 to 0.85 (`--dim`). Leave `--blur` at 0.
- Keep the page chrome that gives context readable, such as step headers. Pass those regions as `--sharp`.
- `--spot` keeps a region sharp and draws a wobbly 4 px pink outline (`#D9A3A3`) around it. Use two or three at most.
- Place the outline between text rows, never through a row of text. Check the top and bottom edge of each box.
- `--tint 0.1` mixes in the deck background so a cold GitHub screenshot sits in the warm style.
- Blur only what must not be seen, such as names, emails, tokens and your own terminal. Use `--redact` for that, or crop it away.

## Steps

1. Get the source. For a recording, pick a second where the page is clear and run `still`. Crop to the browser only. Look at the frame with the Read tool first, because the crop box is in its pixels.
2. Find the boxes. Read the image, note the pixel rows of the lines to highlight, and add about 8 px of padding. The tool adds 8 px on its own, so give the tight box.
3. Run `spotlight`. Read the result. Every word must be legible and no outline may cut through text. Adjust the boxes and rerun. The tool is deterministic with `--seed`.
4. Save the PNG in `images/`. Use a plain lowercase name such as `ci_run.png`.
5. Place it in the slide SVG with `<image href="../images/NAME.png" x y width height preserveAspectRatio="xMidYMid meet"/>`, then a thin hand-drawn frame path (`#4A4642`, width 1) over it. Keep the display scale above 0.6, and add callout cards with the key numbers, because small log text is hard to read on a projector.
6. Register it. Add `- NAME: images/NAME.png | source=user | crop=no-crop` to the images list in `spec_lock.md`, and a row to the table in section VIII of `design_spec.md` with the real pixel size.
7. Run `.claude/skills/verify-deck/verify.sh build` and then `check`. Look at the slide in the PDF, not in an `rsvg-convert` preview. The preview never shows embedded images.

## Gotchas

- `crop=no-crop` with `preserveAspectRatio="… slice"` fails the quality gate. Use `meet`, or register the image as `crop=adaptive` if `slice` is intended.
- Match the box to the image aspect ratio, or `meet` leaves empty bands.
- Group bounds in the SVG must not overlap another group, or the gate fails.
- Do not claim more than the screenshot shows. Quote only numbers visible in the picture, and check the live source when a slide says something is current.
- A recording that shows another window can expose private text. Crop it out and look before you publish.

## Proof

The script reproduced the hand-made Bombadil stills pixel for pixel, and it made the natural `images/ci_run.png`:

```bash
tool.py still /mnt/4tbhdd/Record/Bombadil_clicks_clip.mp4 2 out.png --crop 18,165,798,730
tool.py spotlight SOURCE.png images/ci_run.png --crop 385,480,1426,1120 \
  --spot 36,216,420,300 --spot 36,574,470,634 --sharp 6,4,1041,44 --sharp 6,312,1041,350 \
  --dim 0.75 --blur 0 --tint 0.1
```
