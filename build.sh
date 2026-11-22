#!/usr/bin/env bash
# Rebuild Group56_Progress_Review.pptx and .pdf from svg_output/ + notes/total.md
# (ppt-master pipeline + font embed). Colours only on a terminal; set NO_COLOR=1 to turn them off, FORCE_COLOR=1 to force them.
set -euo pipefail
cd "$(dirname "$0")"

# ---------- look ----------
if { [ -t 1 ] || [ -n "${FORCE_COLOR:-}" ]; } && [ -z "${NO_COLOR:-}" ]; then
  B=$'\e[1m'; D=$'\e[2m'; R=$'\e[31m'; G=$'\e[32m'; Y=$'\e[33m'; C=$'\e[36m'; M=$'\e[35m'; Z=$'\e[0m'
else B=; D=; R=; G=; Y=; C=; M=; Z=; fi
TOTAL_STEPS=7; STEP=0; T0=$(date +%s%N); LOG=$(mktemp -d /tmp/build-deck.XXXXXX)
now() { date +%s%N; }
secs() { awk -v a="$1" -v b="$2" 'BEGIN{printf "%.1fs",(b-a)/1e9}'; }
head_() { printf '\n%s%s▸ [%d/%d] %s%s\n' "$B" "$C" "$STEP" "$TOTAL_STEPS" "$1" "$Z"; }
info()  { printf '  %s•%s %s\n' "$D" "$Z" "$*"; }
good()  { printf '  %s✓%s %s\n' "$G" "$Z" "$*"; }
warn()  { printf '  %s!%s %s\n' "$Y" "$Z" "$*"; }
fail()  { printf '\n%s%s✗ FAILED at step %d/%d: %s%s\n' "$B" "$R" "$STEP" "$TOTAL_STEPS" "$1" "$Z" >&2
          [ -n "${2:-}" ] && [ -f "$2" ] && { printf '%s--- last lines of the log ---%s\n' "$D" "$Z" >&2; tail -n 20 "$2" >&2; }
          exit 1; }
step()  { STEP=$((STEP+1)); STEP_NAME=$1; STEP_T=$(now); head_ "$1"; }
done_() { good "$1 ${D}($(secs "$STEP_T" "$(now)"))${Z}"; }
size()  { du -h "$1" | cut -f1; }

printf '%s%s╭──────────────────────────────────────────────╮%s\n' "$B" "$M" "$Z"
printf '%s%s│  Group 56 deck build                         │%s\n' "$B" "$M" "$Z"
printf '%s%s╰──────────────────────────────────────────────╯%s\n' "$B" "$M" "$Z"
SLIDES=$(ls svg_output/*.svg | wc -l); NOTES=$(grep -c '^# ' notes/total.md)
info "source: ${B}$SLIDES${Z} slides in svg_output/, ${B}$NOTES${Z} note sections in notes/total.md"
SUBJ=$(git log -1 --format='%s' 2>/dev/null); [ ${#SUBJ} -gt 56 ] && SUBJ="${SUBJ:0:55}…"
info "commit: $(git log -1 --format='%h' 2>/dev/null) $SUBJ ${D}($(git status --short | wc -l) uncommitted files)${Z}"

P=~/tools/ppt-master/.venv/bin/python; S=~/.claude/skills/ppt-master/scripts
[ -x "$P" ] || fail "ppt-master venv not found at $P"
[ -d "$S" ] || fail "ppt-master skill not found at $S"

# 1 ----------------------------------------------------------------
step "Clean the generated folders"
# start from a clean slate so renamed or deleted slides leave nothing behind
rm -rf exports svg_final validation
OLD=$(ls notes/[0-9]*.md 2>/dev/null | wc -l); rm -f notes/[0-9]*.md
done_ "removed exports/, svg_final/, validation/ and $OLD old split notes"

# 2 ----------------------------------------------------------------
step "Check every SVG (ppt-master quality gate)"
if ! $P $S/svg_quality_checker.py . --canonical-authoring --stage final --json > "$LOG/qc.txt" 2>&1; then
  grep -E "ERROR|error" "$LOG/qc.txt" | head -20 >&2; fail "quality gate found errors" "$LOG/qc.txt"
fi
cp "$LOG/qc.txt" /tmp/qc.json   # verify-deck and older tooling read this path
FONTW=$(grep -c 'non-PPT-safe' "$LOG/qc.txt" || true)
OTHERW=$(grep '\[WARN\]' "$LOG/qc.txt" | grep -vc 'non-PPT-safe\|With warnings' || true)
ERRLINE=$(grep "With errors" "$LOG/qc.txt" | sed 's/^ *\[ERROR\] *//; s/^ *//')
printf '  %s✓%s %s\n' "$G" "$Z" "$ERRLINE"          # keeps the literal "With errors: 0" that verify-deck greps for
[ "$FONTW" -gt 0 ] && info "$FONTW font notes: Shantell Sans and Comic Shanns Mono are not standard PowerPoint fonts, so step 6 embeds them"
[ "$OTHERW" -gt 0 ] && warn "$OTHERW layout/authoring notes ${D}(not errors, details in /tmp/qc.json)${Z}"
done_ "quality gate passed"

# 3 ----------------------------------------------------------------
step "Split the speaker notes"
$P $S/total_md_split.py . > "$LOG/split.txt" 2>&1 || fail "could not split notes" "$LOG/split.txt"
done_ "$(ls notes/[0-9]*.md | wc -l) note files written"

# 4 ----------------------------------------------------------------
step "Finalize the SVGs (embed images, flatten)"
$P $S/finalize_svg.py . > "$LOG/final.txt" 2>&1 || fail "finalize_svg failed" "$LOG/final.txt"
done_ "$(ls svg_final/*.svg | wc -l) final SVGs, $(du -sh svg_final | cut -f1) with images embedded"

# 5 ----------------------------------------------------------------
step "Export the PPTX"
$P $S/svg_to_pptx.py . > "$LOG/pptx.txt" 2>&1 || fail "svg_to_pptx failed" "$LOG/pptx.txt"
EXPORT=$(ls -t exports/*.pptx | head -1)
grep -E "PPTX\]|Error" "$LOG/pptx.txt" | sed 's/^ *//' | while read -r l; do info "$l"; done
cp "$EXPORT" Group56_Progress_Review.pptx
done_ "exported $(basename "$EXPORT") ${D}($(size "$EXPORT"))${Z}"

# 6 ----------------------------------------------------------------
step "Widen text boxes and embed the fonts"
python3 embed_font.py Group56_Progress_Review.pptx > "$LOG/font.txt" 2>&1 || fail "embed_font failed" "$LOG/font.txt"
while read -r l; do info "$l"; done < "$LOG/font.txt"
done_ "fonts embedded ${D}($(size Group56_Progress_Review.pptx))${Z}"

# 7 ----------------------------------------------------------------
step "Build the PDF"
# PDF from svg_final (images embedded): real fonts, one page per slide, no speaker notes
rsvg-convert -f pdf -o Group56_Progress_Review.pdf svg_final/*.svg 2> "$LOG/pdf.txt" || fail "rsvg-convert failed" "$LOG/pdf.txt"
done_ "$(pdfinfo Group56_Progress_Review.pdf | awk '/Pages/{print $2}') pages ${D}($(size Group56_Progress_Review.pdf))${Z}"

# keep the pptx, the pdf and the split notes; exports/svg_final/validation are generated again by the next build
rm -rf exports svg_final validation

# ---------- summary ----------
PS=$(unzip -l Group56_Progress_Review.pptx | grep -cE 'slides/slide[0-9]+\.xml$' || true)
PN=$(unzip -l Group56_Progress_Review.pptx | grep -cE 'notesSlides/notesSlide[0-9]+\.xml$' || true)
PP=$(pdfinfo Group56_Progress_Review.pdf | awk '/Pages/{print $2}')
mark() { [ "$1" = "$2" ] && printf '%s✓%s' "$G" "$Z" || printf '%s✗ expected %s%s' "$R" "$2" "$Z"; }
printf '\n%s%s── Summary ─────────────────────────────────────%s\n' "$B" "$M" "$Z"
printf '  %-18s %s%3s%s  %s\n' "slides in pptx"  "$B" "$PS" "$Z" "$(mark "$PS" "$SLIDES")"
printf '  %-18s %s%3s%s  %s\n' "notes in pptx"   "$B" "$PN" "$Z" "$(mark "$PN" "$SLIDES")"
printf '  %-18s %s%3s%s  %s\n' "pages in pdf"    "$B" "$PP" "$Z" "$(mark "$PP" "$SLIDES")"
printf '  %-18s %s\n' "pptx" "Group56_Progress_Review.pptx ($(size Group56_Progress_Review.pptx))"
printf '  %-18s %s\n' "pdf"  "Group56_Progress_Review.pdf ($(size Group56_Progress_Review.pdf))"
printf '  %-18s %s\n' "time" "$(secs "$T0" "$(now)")"
if [ "$PS" != "$SLIDES" ] || [ "$PN" != "$SLIDES" ] || [ "$PP" != "$SLIDES" ]; then
  printf '\n%s%s✗ counts do not agree. Run .claude/skills/verify-deck/verify.sh check%s\n' "$B" "$R" "$Z"; exit 1
fi
printf '\n%s%s✓ Build finished.%s %sNext: .claude/skills/verify-deck/verify.sh check%s\n' "$B" "$G" "$Z" "$D" "$Z"
rm -rf "$LOG"
