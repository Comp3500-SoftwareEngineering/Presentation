"""Embed the deck fonts from fonts/ into a PPTX (edits in place).
Usage: python3 embed_font.py deck.pptx   (run after every svg_to_pptx export)"""
import re, sys, zipfile, shutil, tempfile

# typeface -> {slot: file}; slots are PowerPoint's regular/bold/italic/boldItalic
FONTS = {
    "Shantell Sans": {"regular": "fonts/ShantellSans-Regular.ttf", "bold": "fonts/ShantellSans-Bold.ttf"},
    "Comic Shanns Mono": {"regular": "fonts/ComicShannsMono-Regular.ttf"},
}
REL = "http://schemas.openxmlformats.org/officeDocument/2006/relationships/font"


def embed(path):
    with zipfile.ZipFile(path) as zin:
        files = {n: zin.read(n) for n in zin.namelist()}
    pres = files["ppt/presentation.xml"].decode()
    if "embeddedFontLst" in pres:
        return print("already embedded")
    ct = files["[Content_Types].xml"].decode()
    if 'Extension="fntdata"' not in ct:
        ct = ct.replace("<Default ", '<Default Extension="fntdata" ContentType="application/x-fontdata"/><Default ', 1)
    rels = files["ppt/_rels/presentation.xml.rels"].decode()
    entries, n = [], 0
    for face, slots in FONTS.items():
        refs = ""
        for slot, src in slots.items():
            n += 1
            rels = rels.replace("</Relationships>", f'<Relationship Id="rIdFont{n}" Type="{REL}" Target="fonts/font{n}.fntdata"/></Relationships>')
            files[f"ppt/fonts/font{n}.fntdata"] = open(src, "rb").read()
            refs += f'<p:{slot} r:id="rIdFont{n}"/>'
        entries.append(f'<p:embeddedFont><p:font typeface="{face}" pitchFamily="2" charset="0"/>{refs}</p:embeddedFont>')
    lst = "<p:embeddedFontLst>" + "".join(entries) + "</p:embeddedFontLst>"
    pres, k = re.subn(r"(<p:notesSz[^>]*/>)", lambda m: m.group(1) + lst, pres, count=1)
    assert k == 1, "no p:notesSz in presentation.xml"
    pres = pres.replace("<p:presentation ", '<p:presentation embedTrueTypeFonts="1" ', 1)
    files.update({"[Content_Types].xml": ct.encode(), "ppt/_rels/presentation.xml.rels": rels.encode(),
                  "ppt/presentation.xml": pres.encode()})
    tmp = tempfile.NamedTemporaryFile(delete=False, suffix=".pptx").name
    with zipfile.ZipFile(tmp, "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr("[Content_Types].xml", files.pop("[Content_Types].xml"))  # must stay first
        for name, data in files.items():
            z.writestr(name, data)
    shutil.move(tmp, path)
    print(f"embedded {n} font files into {path}")


if __name__ == "__main__":
    embed(sys.argv[1])
    with zipfile.ZipFile(sys.argv[1]) as z:  # self-check
        assert z.read("ppt/presentation.xml").decode().count("<p:embeddedFont>") == len(FONTS)
        assert sum(n.startswith("ppt/fonts/") for n in z.namelist()) == sum(map(len, FONTS.values()))
