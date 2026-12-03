#!/usr/bin/env bash
set -euo pipefail

: "${PPT_MASTER_HOME:?Set PPT_MASTER_HOME to the ppt-master checkout}"
python="$PPT_MASTER_HOME/.venv/bin/python"
scripts="$PPT_MASTER_HOME/skills/ppt-master/scripts"
project="$(cd "$(dirname "$0")" && pwd)"
target="$("$python" -c 'from pathlib import Path; import sys; print(Path(sys.argv[1]).resolve())' "${1:-$project/exports/Group56_Submission.pptx}")"
if [[ -e "$target" ]]; then
    printf 'Output already exists: %s\n' "$target" >&2
    exit 1
fi

stage="$(mktemp -d)"
trap 'rm -rf -- "$stage"' EXIT
cp -R "$project/svg_output" "$project/images" "$project/notes" "$stage"
cp "$project/design_spec.md" "$project/spec_lock.md" "$stage"
built="$stage/Group56_Submission.pptx"

"$python" "$scripts/svg_quality_checker.py" "$stage" --canonical-authoring --stage final --json
"$python" "$scripts/total_md_split.py" "$stage"
"$python" "$scripts/finalize_svg.py" "$stage"
"$python" "$scripts/svg_to_pptx.py" "$stage" -o "$built"
(cd "$project/.." && "$python" embed_font.py "$built")
mkdir -p "$(dirname "$target")"
cp -n "$built" "$target"
