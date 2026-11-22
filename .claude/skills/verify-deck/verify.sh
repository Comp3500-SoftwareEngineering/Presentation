#!/usr/bin/env bash
# Verification helper for the Group 56 deck. Usage: verify.sh doctor|build|check|render N...|public|stop
# Run from anywhere; it works on the repo that contains this skill. Evidence goes to $EVID (survives `stop`).
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"; cd "$ROOT"
EVID="${EVID:-/tmp/verify-deck-evidence}"; LOCK=/tmp/verify-deck.lock
PPTX=Group56_Progress_Review.pptx; PDF=Group56_Progress_Review.pdf
URL=https://drive.lamkin.me/Group56_Progress_Review.pdf
ok(){ printf 'ok    %s\n' "$*"; }; bad(){ printf 'FAIL  %s\n' "$*"; FAILS=$((FAILS+1)); }
FAILS=0

doctor() { # read-only: is this checkout worth building/driving?
  for t in rsvg-convert pdfinfo unzip python3; do command -v $t >/dev/null && ok "tool $t" || bad "missing tool $t"; done
  [ -x ~/tools/ppt-master/.venv/bin/python ] && ok "ppt-master venv" || bad "no ~/tools/ppt-master/.venv (clone ppt-master and build its venv)"
  [ -f ~/.claude/skills/ppt-master/scripts/svg_quality_checker.py ] && ok "ppt-master skill at ~/.claude/skills/ppt-master" || bad "ppt-master skill missing"
  for f in "Shantell Sans" "Comic Shanns Mono"; do fc-list | grep -i "$f" >/dev/null && ok "font $f installed" || bad "font $f not installed (copy fonts/*.ttf to ~/.local/share/fonts, run fc-cache -f)"; done
  [ -d "$LOCK" ] && bad "another verification build holds $LOCK (run: verify.sh stop, only if you started it)" || ok "no build lock"
  ok "HEAD $(git log -1 --format='%h %s' | cut -c1-70); tags: $(git tag | tr '\n' ' ')"
  ok "uncommitted files: $(git status --short | wc -l)"
  [ $FAILS -eq 0 ]
}

build() { # full rebuild from empty generated state. build.sh deletes exports/svg_final/validation itself.
  mkdir "$LOCK" 2>/dev/null || { echo "another build holds $LOCK"; return 2; }
  mkdir -p "$EVID"; ./build.sh 2>&1 | tee "$EVID/build.log"; local rc=${PIPESTATUS[0]}
  grep -q "With errors: 0" "$EVID/build.log" && ok "quality gate: 0 errors" || bad "quality gate did not report 0 errors"
  [ $rc -eq 0 ] && [ $FAILS -eq 0 ]
}

check() { # cross-checks that every count and number in the deck agrees
  mkdir -p "$EVID"
  python3 -I - "$PPTX" "$PDF" <<'PY' | tee "$EVID/check.txt"
import re,sys,zipfile,pathlib,subprocess
pptx,pdf=sys.argv[1:3]; fails=0
def ok(m): print('ok   ',m)
def bad(m):
    global fails; fails+=1; print('FAIL ',m)
svgs=sorted(pathlib.Path('svg_output').glob('*.svg')); n=len(svgs)
nums=[int(p.name[:2]) for p in svgs]
(ok if nums==list(range(1,n+1)) else bad)(f'svg_output numbered 01..{n:02d} with no gaps ({n} files)')
spec=int(re.search(r'Page Count \| (\d+)',pathlib.Path('design_spec.md').read_text()).group(1))
(ok if spec==n else bad)(f'design_spec Page Count {spec} == {n}')
rows=len(re.findall(r'^- P\d\d:',pathlib.Path('spec_lock.md').read_text(),re.M))
(ok if rows==n else bad)(f'spec_lock page_rhythm rows {rows} == {n}')
blocks=len(re.findall(r'^#### Slide \d\d - ',pathlib.Path('design_spec.md').read_text(),re.M))
(ok if blocks==n else bad)(f'design_spec outline blocks {blocks} == {n}')
wrong=[p.name for p in svgs[1:] if not re.search(rf'>{int(p.name[:2]):02d} / {n}<',p.read_text())]
(ok if not wrong else bad)('every footer except the cover reads "NN / %d"'%n if not wrong else f'wrong footer in {wrong}')
tot=pathlib.Path('notes/total.md').read_text()
heads=re.findall(r'^# (\S+)$',tot,re.M)
(ok if heads==[p.stem for p in svgs] else bad)(f'notes/total.md headings match the svg names ({len(heads)})')
split=sorted(p.stem for p in pathlib.Path('notes').glob('[0-9]*.md'))
(ok if split==[p.stem for p in svgs] else bad)(f'split notes match the svg names ({len(split)})')
empty=[h for h,b in zip(heads,re.split(r'^# \S+$',tot,flags=re.M)[1:]) if len(re.sub(r'[-\s]','',b))<20]
(ok if not empty else bad)('every slide has speaker notes' if not empty else f'empty notes: {empty}')
z=zipfile.ZipFile(pptx); names=z.namelist()
sl=len([x for x in names if re.fullmatch(r'ppt/slides/slide\d+\.xml',x)]); nt=len([x for x in names if re.fullmatch(r'ppt/notesSlides/notesSlide\d+\.xml',x)])
(ok if sl==n else bad)(f'pptx has {sl} slides == {n}'); (ok if nt==n else bad)(f'pptx has {nt} notes slides == {n}')
pres=z.read('ppt/presentation.xml').decode()
(ok if pres.count('<p:embeddedFont>')==2 and len([x for x in names if x.startswith('ppt/fonts/')])==3 else bad)('pptx embeds Shantell Sans (regular, bold) and Comic Shanns Mono')
theme=z.read('ppt/theme/theme1.xml').decode()
(ok if 'typeface="Shantell Sans"' in theme else bad)('theme font is Shantell Sans')
pages=int(re.search(r'Pages:\s+(\d+)',subprocess.run(['pdfinfo',pdf],capture_output=True,text=True).stdout).group(1))
(ok if pages==n else bad)(f'pdf has {pages} pages == {n}')
print('RESULT','PASS' if not fails else f'{fails} FAILED'); sys.exit(1 if fails else 0)
PY
}

render() { # render slides by number with the real fonts: verify.sh render 22 23
  mkdir -p "$EVID"
  for n in "$@"; do f=$(ls svg_output/$(printf %02d "$n")_*.svg 2>/dev/null | head -1); [ -n "$f" ] || { bad "no slide $n"; continue; }
    rsvg-convert -w 1280 "$f" -o "$EVID/slide_$(printf %02d "$n").png" && ok "$EVID/slide_$(printf %02d "$n").png ($(basename "$f"))"; done
  [ $FAILS -eq 0 ]
}

public() { # read-only: is the published PDF the same file as the local one?
  mkdir -p "$EVID"; curl -sI "$URL" > "$EVID/public.headers"; head -1 "$EVID/public.headers"
  local want got; want=$(stat -c%s "$PDF"); got=$(grep -i '^content-length' "$EVID/public.headers" | tr -dc 0-9)
  [ "$want" = "$got" ] && ok "published size $got == local $want" || bad "published size ${got:-?} != local $want (republish needed?)"
  [ $FAILS -eq 0 ]
}

stop() { rmdir "$LOCK" 2>/dev/null && ok "released build lock" || ok "no lock to release"; ok "evidence kept in $EVID"; }

cmd="${1:-}"; shift || true
case "$cmd" in doctor) doctor;; build) build;; check) check;; render) render "$@";; public) public;; stop) stop;;
  *) echo "usage: verify.sh doctor|build|check|render N...|public|stop"; exit 2;; esac
