#!/usr/bin/env python3
"""Slide image helper. Usage:
  tool.py still VIDEO SECONDS OUT.png [--crop x1,y1,x2,y2]
  tool.py spotlight IN OUT.png [--crop x1,y1,x2,y2] [--spot BOX]... [--sharp BOX]... [--redact BOX]...
                               [--dim 0.8] [--blur 0] [--tint 0.1] [--pad 8] [--seed 8]
  tool.py grid IN OUT.png [--crop x1,y1,x2,y2] [--step 50]
  tool.py selftest
BOX is x1,y1,x2,y2 in pixels of the image after --crop."""
import argparse, random, subprocess, sys, tempfile, pathlib
try:
    from PIL import Image, ImageChops, ImageDraw, ImageEnhance, ImageFilter, ImageFont
except ImportError:
    sys.exit('Pillow is missing. Install it with: sudo pacman -S python-pillow (Arch) or python3 -m pip install pillow')

PINK, WARM = (0xD9, 0xA3, 0xA3), (0x1F, 0x1D, 0x1B)

def box(s):
    v = tuple(int(float(x)) for x in s.split(','))
    if len(v) != 4 or v[0] >= v[2] or v[1] >= v[3]: raise argparse.ArgumentTypeError(f'bad box {s}, want x1,y1,x2,y2 with x1<x2 and y1<y2')
    return v

def spotlight(im, crop=None, spot=(), sharp=(), redact=(), dim=0.8, blur=0.0, tint=0.1, pad=8, seed=8):
    im = im.convert('RGB')
    if crop: im = im.crop(crop)
    W, H = im.size
    base = im.filter(ImageFilter.GaussianBlur(blur)) if blur > 0 else im.copy()
    base = ImageEnhance.Brightness(base).enhance(dim)
    mask = Image.new('L', (W, H), 0); md = ImageDraw.Draw(mask)
    for b in list(spot) + list(sharp): md.rounded_rectangle(b, radius=10, fill=255)
    out = Image.composite(im, base, mask.filter(ImageFilter.GaussianBlur(1.5)))
    for b in redact:
        r = out.crop(b).filter(ImageFilter.GaussianBlur(14)); out.paste(r, b[:2])
    if tint > 0: out = Image.blend(out, Image.new('RGB', (W, H), WARM), tint)
    rnd = random.Random(seed); d = ImageDraw.Draw(out); w = lambda: rnd.uniform(-2.2, 2.2)
    for x1, y1, x2, y2 in spot:
        x1, y1, x2, y2 = x1 - pad, y1 - pad, x2 + pad, y2 + pad
        d.line([(x1+w(), y1+w()), (x2+w(), y1+w()), (x2+w(), y2+w()), (x1+w(), y2+w()), (x1+w(), y1+w()), (x1+8, y1+w())], fill=PINK, width=4, joint='curve')
    return out

def grid(im, crop=None, step=50):
    im = im.convert('RGB')
    if crop: im = im.crop(crop)
    W, H = im.size; out = im.copy(); d = ImageDraw.Draw(out, 'RGBA'); f = ImageFont.load_default()
    for x in range(0, W, step):
        d.line([(x, 0), (x, H)], fill=(0, 220, 255, 90 if x % (step * 2) else 150), width=1)
        d.text((x + 2, 2), str(x), fill=(255, 255, 0, 255), font=f)
    for y in range(0, H, step):
        d.line([(0, y), (W, y)], fill=(0, 220, 255, 90 if y % (step * 2) else 150), width=1)
        d.text((2, y + 2), str(y), fill=(255, 255, 0, 255), font=f)
    return out

def still(video, seconds, crop=None):
    with tempfile.TemporaryDirectory() as t:
        f = pathlib.Path(t) / 'f.png'
        subprocess.run(['ffmpeg', '-v', 'error', '-y', '-ss', str(seconds), '-i', video, '-frames:v', '1', str(f)], check=True)
        im = Image.open(f).convert('RGB'); return im.crop(crop) if crop else im.copy()

def selftest():
    src = Image.new('RGB', (300, 200)); px = src.load()
    for x in range(300):
        for y in range(200): px[x, y] = ((x * 5) % 256, (y * 7) % 256, (x + y) % 256)
    out = spotlight(src, spot=[(100, 60, 200, 140)], redact=[(0, 0, 60, 40)], dim=0.6, tint=0, seed=1)
    assert out.size == src.size
    assert ImageChops.difference(out.crop((110, 70, 190, 130)), src.crop((110, 70, 190, 130))).getbbox() is None, 'spot must stay untouched'
    assert sum(out.getpixel((250, 150))) < sum(src.getpixel((250, 150))), 'outside must be dimmer'
    assert ImageChops.difference(out.crop((0, 0, 60, 40)), src.crop((0, 0, 60, 40))).getbbox() is not None, 'redact must change pixels'
    assert any(abs(out.getpixel((100 - 8 + dx, 100))[0] - PINK[0]) < 40 and abs(out.getpixel((100 - 8 + dx, 100))[1] - PINK[1]) < 40 for dx in range(-4, 5)), 'outline must be pink'
    g = grid(src, step=50)
    assert g.size == src.size and ImageChops.difference(g, src).getbbox() is not None, 'grid must draw on a copy of the same size'
    assert ImageChops.difference(grid(src, crop=(50, 50, 250, 150), step=50), src.crop((50, 50, 250, 150))).getbbox() is not None
    print('selftest ok')

if __name__ == '__main__':
    p = argparse.ArgumentParser(); s = p.add_subparsers(dest='cmd', required=True)
    a = s.add_parser('still'); a.add_argument('video'); a.add_argument('seconds'); a.add_argument('out'); a.add_argument('--crop', type=box)
    b = s.add_parser('spotlight'); b.add_argument('inp'); b.add_argument('out'); b.add_argument('--crop', type=box)
    for n in ('spot', 'sharp', 'redact'): b.add_argument(f'--{n}', type=box, action='append', default=[])
    b.add_argument('--dim', type=float, default=0.8); b.add_argument('--blur', type=float, default=0.0)
    b.add_argument('--tint', type=float, default=0.1); b.add_argument('--pad', type=int, default=8); b.add_argument('--seed', type=int, default=8)
    g = s.add_parser('grid'); g.add_argument('inp'); g.add_argument('out'); g.add_argument('--crop', type=box); g.add_argument('--step', type=int, default=50)
    s.add_parser('selftest')
    n = p.parse_args()
    if n.cmd == 'selftest': selftest()
    elif n.cmd == 'grid': im = grid(Image.open(n.inp), n.crop, n.step); im.save(n.out); print(n.out, im.size)
    elif n.cmd == 'still': im = still(n.video, n.seconds, n.crop); im.save(n.out); print(n.out, im.size)
    else:
        im = spotlight(Image.open(n.inp), n.crop, n.spot, n.sharp, n.redact, n.dim, n.blur, n.tint, n.pad, n.seed); im.save(n.out); print(n.out, im.size)
