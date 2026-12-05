#!/usr/bin/env bash
# Verification helper for the Group 56 deck. Usage: verify.sh doctor|build|check|style [dir]|tags|render N...|public|stop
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
  mkdir -p "$EVID"; ./build.sh review 2>&1 | tee "$EVID/build.log"; local rc=${PIPESTATUS[0]}
  grep -q "With errors: 0" "$EVID/build.log" && ok "quality gate: 0 errors" || bad "quality gate did not report 0 errors"
  [ $rc -eq 0 ] && [ $FAILS -eq 0 ]
}

check_counts() { # cross-checks that every count and number in the deck agrees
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

style() { # house style: palette, font sizes and the pink subtitle. Usage: verify.sh style [svg_dir]
  python3 -I - "${1:-svg_output}" <<'PY' | tee -a "$EVID/check.txt"
import re,sys,pathlib
PALETTE={'#1F1D1B','#2B2926','#E8E4DC','#A39E96','#4A4642','#8FA3B8','#B9B2A6','#D9A3A3','#8A847B'}
SIZES={'11','13','14','15','16','17','19','20','24','28','38','42','68','96','132'}
fails=0; files=sorted(pathlib.Path(sys.argv[1]).glob('*.svg'))
def report(name,bad,what):
    global fails
    if bad: fails+=1; print('FAIL ',what,'->',', '.join(f'{k}: {v}' for k,v in bad.items())[:220])
    else: print('ok   ',what)
colours={f.name:sorted({c.upper() for c in re.findall(r'(?:stroke|fill)="(#[0-9A-Fa-f]{6})"',f.read_text())}-PALETTE) for f in files}
report('colour',{k:v for k,v in colours.items() if v},'every colour is in the palette')
sizes={f.name:sorted(set(re.findall(r'font-size="([\d.]+)"',f.read_text()))-SIZES) for f in files}
report('size',{k:v for k,v in sizes.items() if v},'every font size is one the deck already uses')
sub={}
for f in files:
    m=re.search(r'<text x="64" y="156"[^>]*fill="(#\w+)"',f.read_text())
    if m and m.group(1).upper()!='#D9A3A3': sub[f.name]=m.group(1)
report('subtitle',sub,'every subtitle under a title is pink #D9A3A3')
TEXT={'#E8E4DC','#A39E96','#8FA3B8','#B9B2A6','#D9A3A3','#1F1D1B'}
STROKE={'#8A847B','#4A4642','#8FA3B8','#A39E96','#E8E4DC','#B9B2A6','#D9A3A3'}
WIDTHS={'1','1.2','1.4','1.5','1.6','2','3'}
def lum(h):
    f=lambda c:c/12.92 if c<=0.03928 else ((c+0.055)/1.055)**2.4
    r,g,b=[f(int(h[i:i+2],16)/255) for i in (1,3,5)]; return 0.2126*r+0.7152*g+0.0722*b
def contrast(a,b):
    x,y=sorted((lum(a),lum(b)),reverse=True); return (x+0.05)/(y+0.05)
def per(rx,allowed,upper=True):
    out={}
    for f in files:
        got={(c.upper() if upper else c) for c in re.findall(rx,f.read_text())}-allowed
        if got: out[f.name]=sorted(got)
    return out
report('text',per(r'<(?:text|tspan)\b[^>]*\bfill="(#[0-9A-Fa-f]{6})"',TEXT),'text uses only the five text colours (never a divider, panel or grain colour)')
report('stroke',per(r'\bstroke="(#[0-9A-Fa-f]{6})"',STROKE),'borders and lines use only the border colours')
report('width',per(r'stroke-width="([\d.]+)"',WIDTHS,False),'line widths are 1, 1.2, 1.4, 1.5, 1.6, 2 or 3')
nobg={f.name:'no background rect' if not re.search(r'<rect id="bg"[^>]*fill="#1F1D1B"',f.read_text()) else None for f in files}
report('bg',{k:v for k,v in nobg.items() if v},'every slide starts with the #1F1D1B background rect')
low={f'{c} on {b}':round(contrast(c,b),1) for c in TEXT-{'#1F1D1B'} for b in ('#1F1D1B','#2B2926') if contrast(c,b)<4.5}
low.update({f'#1F1D1B on #8FA3B8':round(contrast('#1F1D1B','#8FA3B8'),1)} if contrast('#1F1D1B','#8FA3B8')<4.5 else {})
report('contrast',low,'text colours have contrast of at least 4.5 on the background, the panel and the blue step bar')
CJK=re.compile('[\u3000-\u30ff\u3400-\u4dbf\u4e00-\u9fff\uac00-\ud7af\uf900-\ufaff]')
prose=files+[pathlib.Path(x) for x in ('notes/total.md','design_spec.md','spec_lock.md') if pathlib.Path(x).exists()]
report('english',{f.name:''.join(CJK.findall(f.read_text())[:6]) for f in prose if CJK.search(f.read_text())},'deck text is English only (full-width test input like ＲＴＸ４０７０ is allowed)')
sys.exit(1 if fails else 0)
PY
}

tags() { # each tag in the README table exists, is on master, and marks a deck with that many slides
  python3 -I - <<'PY' | tee -a "$EVID/check.txt"
import re,subprocess,pathlib,sys,os
def git(*a): return subprocess.run(['git',*a],capture_output=True,text=True)
fails=0; rows=re.findall(r'\| `(v\d-[\w-]+)` \|[^|]*\|[^|]*\| (\d+) \|',pathlib.Path(os.environ.get('README_FILE','README.md')).read_text())
for tag,n in rows:
    if git('rev-parse','-q','--verify',f'refs/tags/{tag}').returncode: print('FAIL ',f'{tag} does not exist'); fails+=1; continue
    on=git('merge-base','--is-ancestor',f'{tag}^{{commit}}','HEAD').returncode==0
    got=len([x for x in git('ls-tree','--name-only',f'{tag}^{{commit}}','svg_output/').stdout.split() if x.endswith('.svg')])
    if on and got==int(n): print('ok   ',f'{tag} is on master and marks {got} slides')
    else: fails+=1; print('FAIL ',f'{tag}: on master={on}, slides at the tag={got}, README says {n}')
sys.exit(1 if fails else 0)
PY
}

check() { check_counts; local a=$?; style; local b=$?; tags; local c=$?; [ $((a+b+c)) -eq 0 ]; }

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
case "$cmd" in doctor) doctor;; build) build;; check) check;; style) mkdir -p "$EVID"; style "$@";; tags) mkdir -p "$EVID"; tags;; render) render "$@";; public) public;; stop) stop;;
  *) echo "usage: verify.sh doctor|build|check|style [dir]|tags|render N...|public|stop"; exit 2;; esac
