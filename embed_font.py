"""Embed fonts/ShantellSans-Bold.ttf into a PPTX (bold slot of "Shantell Sans").
Usage: python embed_font.py deck.pptx   (edits in place; run after every svg_to_pptx export)"""
import re, sys, zipfile, shutil, tempfile

FONT, FACE = "fonts/ShantellSans-Bold.ttf", "Shantell Sans"
REL = "http://schemas.openxmlformats.org/officeDocument/2006/relationships/font"

def embed(path):
    zin = zipfile.ZipFile(path)
    files = {n: zin.read(n) for n in zin.namelist()}
    zin.close()
    pres = files["ppt/presentation.xml"].decode()
    if "embeddedFontLst" in pres:
        return print("already embedded")
    ct = files["[Content_Types].xml"].decode()
    if 'Extension="fntdata"' not in ct:
        ct = ct.replace("<Default ", '<Default Extension="fntdata" ContentType="application/x-fontdata"/><Default ', 1)
    rels = files["ppt/_rels/presentation.xml.rels"].decode()
    rid = "rIdFont1"
    rels = rels.replace("</Relationships>", f'<Relationship Id="{rid}" Type="{REL}" Target="fonts/font1.fntdata"/></Relationships>')
    lst = f'<p:embeddedFontLst><p:embeddedFont><p:font typeface="{FACE}" pitchFamily="2" charset="0"/><p:bold r:id="{rid}"/></p:embeddedFont></p:embeddedFontLst>'
    pres, n = re.subn(r"(<p:notesSz[^>]*/>)", r"\1" + lst, pres, count=1)
    assert n == 1, "no p:notesSz in presentation.xml"
    pres = pres.replace("<p:presentation ", '<p:presentation embedTrueTypeFonts="1" ', 1)
    files.update({"[Content_Types].xml": ct.encode(), "ppt/_rels/presentation.xml.rels": rels.encode(),
                  "ppt/presentation.xml": pres.encode(), "ppt/fonts/font1.fntdata": open(FONT, "rb").read()})
    tmp = tempfile.NamedTemporaryFile(delete=False, suffix=".pptx").name
    with zipfile.ZipFile(tmp, "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr("[Content_Types].xml", files.pop("[Content_Types].xml"))  # must stay first
        for n, d in files.items():
            z.writestr(n, d)
    shutil.move(tmp, path)
    print("embedded", FACE, "into", path)

if __name__ == "__main__":
    embed(sys.argv[1])
    z = zipfile.ZipFile(sys.argv[1]); p = z.read("ppt/presentation.xml").decode()
    assert "embeddedFontLst" in p and "ppt/fonts/font1.fntdata" in z.namelist()  # self-check
