#!/usr/bin/env bash
# Rebuild Group56_Progress_Review.pptx from svg_output/ + notes/total.md (ppt-master pipeline + font embed).
set -euo pipefail
cd "$(dirname "$0")"
# start from a clean slate so renamed or deleted slides leave nothing behind
rm -rf exports svg_final validation
rm -f notes/[0-9]*.md
P=~/tools/ppt-master/.venv/bin/python; S=~/.claude/skills/ppt-master/scripts
$P $S/svg_quality_checker.py . --canonical-authoring --stage final --json > /tmp/qc.json 2>&1 || { grep -E "ERROR|error" /tmp/qc.json | head -20; exit 1; }
grep "With errors" /tmp/qc.json
$P $S/total_md_split.py . >/dev/null
$P $S/finalize_svg.py . >/dev/null
$P $S/svg_to_pptx.py . 2>&1 | grep -E "PPTX\]|Error"
cp "$(ls -t exports/*.pptx | head -1)" Group56_Progress_Review.pptx
python3 embed_font.py Group56_Progress_Review.pptx
# PDF from svg_final (images embedded) (real fonts, one page per slide; no speaker notes)
rsvg-convert -f pdf -o Group56_Progress_Review.pdf svg_final/*.svg
# keep only the deliverables (pptx + pdf); everything else is generated again by the next build
rm -rf exports svg_final validation
rm -f notes/[0-9]*.md
