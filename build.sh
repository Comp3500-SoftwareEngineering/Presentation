#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
# ./build.sh          builds Group56_Final_Video.pptx from final_video/
# ./build.sh review   builds the 49-slide progress review from the repo root
case "${1:-final}" in final|review) MODE=${1:-final};; *) echo "usage: $0 [final|review]" >&2; exit 2;; esac
if { [ -t 1 ] || [ -n "${FORCE_COLOR:-}" ]; } && [ -z "${NO_COLOR:-}" ]; then
  B=$'\e[1m'; D=$'\e[2m'; R=$'\e[31m'; G=$'\e[32m'; Y=$'\e[33m'; C=$'\e[36m'; M=$'\e[35m'; Z=$'\e[0m'
else B=; D=; R=; G=; Y=; C=; M=; Z=; fi
TOTAL_STEPS=7; STEP=0; T0=$(date +%s%N); LOG=$(mktemp -d /tmp/build-deck.XXXXXX); QC_JSON=/tmp/qc.json
now() { date +%s%N; }
secs() { awk -v a="$1" -v b="$2" 'BEGIN{printf "%.1fs",(b-a)/1e9}'; }
head_() { printf '\n%s%s▸ [%d/%d] %s%s\n' "$B" "$C" "$STEP" "$TOTAL_STEPS" "$1" "$Z"; }
info()  { printf '  %s•%s %s\n' "$D" "$Z" "$*"; }
good()  { printf '  %s✓%s %s\n' "$G" "$Z" "$*"; }
warn()  { printf '  %s!%s %s\n' "$Y" "$Z" "$*"; }
fail()  { printf '\n%s%s✗ Failed at step %d of %d: %s%s\n' "$B" "$R" "$STEP" "$TOTAL_STEPS" "$1" "$Z" >&2
          [ -n "${2:-}" ] && [ -f "$2" ] && { printf '%sLast 20 lines of the log:%s\n' "$D" "$Z" >&2; tail -n 20 "$2" >&2; }
          exit 1; }
step()  { STEP=$((STEP+1)); STEP_T=$(now); head_ "$1"; }
done_() { good "$1 ${D}($(secs "$STEP_T" "$(now)"))${Z}"; }
size()  { du -h "$1" | cut -f1; }
printf '%s%s╭──────────────────────────────────────────────╮%s\n' "$B" "$M" "$Z"
printf '%s%s│  Group 56 deck build                         │%s\n' "$B" "$M" "$Z"
printf '%s%s╰──────────────────────────────────────────────╯%s\n' "$B" "$M" "$Z"
if [ "$MODE" = final ]; then
  ROOT=$PWD; SRC=final_video; OUT=$ROOT/Group56_Final_Video.pptx
  P=~/tools/ppt-master/.venv/bin/python; S=~/.claude/skills/ppt-master/scripts
  run() { "$@" > "$LOG/step.txt" 2>&1 || fail "$2" "$LOG/step.txt"; }
  TOTAL_STEPS=3
  rm -rf $SRC/exports $SRC/svg_final $SRC/validation $SRC/notes/slide_*.md
  step "Check every SVG with the ppt-master quality gate"
  run $P $S/svg_quality_checker.py $SRC --quick-generate --stage final --json
  done_ "The quality gate passed"
  step "Export the PPTX with speaker notes"
  run $P $S/total_md_split.py $SRC
  run $P $S/finalize_svg.py $SRC
  run $P $S/svg_to_pptx.py $SRC --quick-generate --with-notes -o "$LOG/deck.pptx"
  done_ "Exported"
  step "Widen the text boxes and embed the fonts"
  run python3 embed_font.py "$LOG/deck.pptx"
  SLIDES=$(ls $SRC/svg_output/*.svg | wc -l)
  PS=$(unzip -l "$LOG/deck.pptx" | grep -cE 'slides/slide[0-9]+\.xml$' || true)
  PN=$(unzip -l "$LOG/deck.pptx" | grep -cE 'notesSlides/notesSlide[0-9]+\.xml$' || true)
  [ "$PS" = "$SLIDES" ] && [ "$PN" = "$SLIDES" ] || fail "Expected $SLIDES slides and notes, got $PS and $PN"
  cp "$LOG/deck.pptx" "$OUT"
  rm -rf $SRC/exports $SRC/svg_final $SRC/validation $SRC/notes/slide_*.md "$LOG"
  done_ "Group56_Final_Video.pptx, $PS slides with notes, $(size "$OUT")"
  exit 0
fi
SLIDES=$(ls svg_output/*.svg | wc -l); NOTES=$(grep -c '^# ' notes/total.md)
info "Source has ${B}$SLIDES${Z} slides in svg_output/ and ${B}$NOTES${Z} note sections in notes/total.md."
LAST=$(find svg_output images notes/total.md design_spec.md spec_lock.md -type f -printf '%T@ %p\n' | sort -n | tail -1)
LAST_T=${LAST%%.*}; LAST_F=${LAST#* }; AGE=$(( $(date +%s) - LAST_T ))
if [ $AGE -lt 60 ]; then AGO="${AGE}s ago"; elif [ $AGE -lt 3600 ]; then AGO="$((AGE/60)) min ago"; elif [ $AGE -lt 86400 ]; then AGO="$((AGE/3600)) h ago"; else AGO="$((AGE/86400)) days ago"; fi
info "Newest source file is ${B}$LAST_F${Z}, changed at ${B}$(date -d @"$LAST_T" '+%H:%M:%S on %d %b')${Z}, $AGO."
P=~/tools/ppt-master/.venv/bin/python; S=~/.claude/skills/ppt-master/scripts
[ -x "$P" ] || fail "The ppt-master venv is missing at $P"
[ -d "$S" ] || fail "The ppt-master skill is missing at $S"
step "Clean the generated folders"
rm -rf exports svg_final validation
OLD=$(ls notes/[0-9]*.md 2>/dev/null | wc -l || true); rm -f notes/[0-9]*.md
done_ "Removed exports/, svg_final/, validation/ and $OLD old split notes"
step "Check every SVG with the ppt-master quality gate"
if ! $P $S/svg_quality_checker.py . --canonical-authoring --stage final --json > "$LOG/qc.txt" 2>&1; then
  grep -E "ERROR|error" "$LOG/qc.txt" | head -20 >&2; fail "The quality gate found errors" "$LOG/qc.txt"
fi
cp "$LOG/qc.txt" "$QC_JSON"
FONTW=$(grep -c 'non-PPT-safe' "$LOG/qc.txt" || true)
OTHERW=$(grep '\[WARN\]' "$LOG/qc.txt" | grep -vc 'non-PPT-safe\|With warnings\|Passed (with warnings)' || true)
ERRLINE=$(grep "With errors" "$LOG/qc.txt" | sed 's/^ *\[ERROR\] *//; s/^ *//')
good "$ERRLINE"
[ "$FONTW" -gt 0 ] && info "$FONTW font warnings. Shantell Sans and Comic Shanns Mono are not standard PowerPoint fonts, so step 6 embeds them."
[ "$OTHERW" -gt 0 ] && warn "$OTHERW layout and authoring warnings, which are not errors. Details are in $QC_JSON."
done_ "The quality gate passed"
step "Split the speaker notes"
$P $S/total_md_split.py . > "$LOG/split.txt" 2>&1 || fail "Could not split the notes" "$LOG/split.txt"
done_ "Wrote $(ls notes/[0-9]*.md | wc -l) note files"
step "Embed the images into the SVGs"
$P $S/finalize_svg.py . > "$LOG/final.txt" 2>&1 || fail "finalize_svg failed" "$LOG/final.txt"
done_ "Wrote $(ls svg_final/*.svg | wc -l) final SVGs, $(du -sh svg_final | cut -f1) in total"
step "Export the PPTX"
$P $S/svg_to_pptx.py . > "$LOG/pptx.txt" 2>&1 || fail "svg_to_pptx failed" "$LOG/pptx.txt"
EXPORT=$(ls -t exports/*.pptx | head -1)
grep -E "PPTX\]|Error" "$LOG/pptx.txt" | sed 's/^ *//' | while read -r l; do info "$l"; done
cp "$EXPORT" Group56_Progress_Review.pptx
done_ "Exported $(basename "$EXPORT"), $(size "$EXPORT")"
step "Widen the text boxes and embed the fonts"
python3 embed_font.py Group56_Progress_Review.pptx > "$LOG/font.txt" 2>&1 || fail "embed_font failed" "$LOG/font.txt"
while read -r l; do info "$l"; done < "$LOG/font.txt"
done_ "The PPTX is now $(size Group56_Progress_Review.pptx)"
step "Export the PDF"
info "One page per slide from svg_final/. The PDF has no speaker notes."
rsvg-convert -f pdf -o Group56_Progress_Review.pdf svg_final/*.svg 2> "$LOG/pdf.txt" || fail "rsvg-convert failed" "$LOG/pdf.txt"
done_ "Exported Group56_Progress_Review.pdf, $(pdfinfo Group56_Progress_Review.pdf | awk '/Pages/{print $2}') pages, $(size Group56_Progress_Review.pdf)"
rm -rf exports svg_final validation
PS=$(unzip -l Group56_Progress_Review.pptx | grep -cE 'slides/slide[0-9]+\.xml$' || true)
PN=$(unzip -l Group56_Progress_Review.pptx | grep -cE 'notesSlides/notesSlide[0-9]+\.xml$' || true)
PP=$(pdfinfo Group56_Progress_Review.pdf | awk '/Pages/{print $2}')
mark() { [ "$1" = "$2" ] && printf '%s✓%s' "$G" "$Z" || printf '%s✗ expected %s%s' "$R" "$2" "$Z"; }
printf '\n%s%sSummary%s\n' "$B" "$M" "$Z"
printf '  %-18s %s%3s%s  %s\n' "Slides in PPTX" "$B" "$PS" "$Z" "$(mark "$PS" "$SLIDES")"
printf '  %-18s %s%3s%s  %s\n' "Notes in PPTX"  "$B" "$PN" "$Z" "$(mark "$PN" "$SLIDES")"
printf '  %-18s %s%3s%s  %s\n' "Pages in PDF"   "$B" "$PP" "$Z" "$(mark "$PP" "$SLIDES")"
printf '  %-18s %s\n' "PPTX" "Group56_Progress_Review.pptx, $(size Group56_Progress_Review.pptx)"
printf '  %-18s %s\n' "PDF"  "Group56_Progress_Review.pdf, $(size Group56_Progress_Review.pdf)"
printf '  %-18s %s\n' "Time" "$(secs "$T0" "$(now)")"
if [ "$PS" != "$SLIDES" ] || [ "$PN" != "$SLIDES" ] || [ "$PP" != "$SLIDES" ]; then
  printf '\n%s%s✗ The counts disagree. Run .claude/skills/verify-deck/verify.sh check.%s\n' "$B" "$R" "$Z"; exit 1
fi
printf '\n%s%s✓ Build finished.%s %sNext, run .claude/skills/verify-deck/verify.sh check.%s\n' "$B" "$G" "$Z" "$D" "$Z"
rm -rf "$LOG"
