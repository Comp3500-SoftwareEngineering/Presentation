# Group 56 submission deck

The [submission PowerPoint](../Group56_Submission.pptx) follows the 49-page progress-review PDF and contains 68 slides. The `submission/` sources are older than the PowerPoint, so rebuilding would lose later edits. The additions are requirements engineering (5), PC Builder sequence (18), components (21), socket rule (22), Staff Portal (24), compatible and incompatible builder tests (35–36), and the navigation finding (37). The summary remains the last slide.

The website content reflects [`4cf3ec9`, website `main`](https://github.com/Comp3500-SoftwareEngineering/website/commit/4cf3ec9e795feaa2e2d1155756ee830ae8099b19). The review covered the home, catalogue, all 32 product detail pages, Custom Build, sign-in, Staff Portal sign-in gate, and setup guide. The Bun suite passed all 168 tests on that snapshot. Staff workflow claims come from the implementation and test suite. The Staff Portal uses sample data that resets on reload.

Edit SVGs in `svg_output/` and speaker notes in `notes/total.md`. Images are under `images/`. The build uses the fonts and font embedding script in the parent directory.

Build with ppt-master checkout `63a03673` and its Python environment.

```sh
PPT_MASTER_HOME=/path/to/ppt-master ./submission/build.sh /tmp/Group56_Submission.pptx
```

The script validates the sources, exports editable shapes, and embeds the fonts. The default output is `submission/exports/Group56_Submission.pptx`.

`added_slides/` holds the SVG sources of slides 2, 13, 21, 29 to 32 and 66, named by their position in the PowerPoint. `build.sh` does not read that folder.
