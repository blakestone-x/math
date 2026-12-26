from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT
from reportlab.lib.pagesizes import letter
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import Paragraph, Spacer, SimpleDocTemplate, KeepTogether, Preformatted
from xml.sax.saxutils import escape
from pathlib import Path
import sys,re,textwrap
pdfmetrics.registerFont(TTFont("ProofSans","/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"))
pdfmetrics.registerFont(TTFont("ProofBold","/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"))
styles={
"title":ParagraphStyle("title",fontName="ProofBold",fontSize=16,leading=21,spaceAfter=10,textColor=colors.HexColor("#20344b")),
"head":ParagraphStyle("head",fontName="ProofBold",fontSize=12,leading=16,spaceBefore=10,spaceAfter=5,keepWithNext=True,textColor=colors.HexColor("#20344b")),
"body":ParagraphStyle("body",fontName="ProofSans",fontSize=9.1,leading=12.25,spaceAfter=4.5,splitLongWords=1),
}
source=Path(sys.argv[1]).read_text()
flow=[]
for chunk_i,chunk in enumerate(re.split(r"```(?:[a-zA-Z0-9_+-]+)?\n",source)):
 if chunk_i%2:
    flow.append(Preformatted("\n".join(textwrap.fill(line,width=100,subsequent_indent="    ",replace_whitespace=False,drop_whitespace=False) for line in chunk.rstrip().expandtabs(4).splitlines()),ParagraphStyle("code",fontName="Courier",fontSize=7.5,leading=9.2,spaceBefore=6,spaceAfter=6)))
    continue
 for para in re.split(r"\n\s*\n",chunk):
     para=para.strip()
     if not para: continue
     if para.startswith("#"):
         lines=para.splitlines()
         h=lines[0];level=len(h)-len(h.lstrip("#"))
         flow.append(Paragraph(escape(h.lstrip("# ")),styles["title" if level==1 else "head"]))
         para="\n".join(lines[1:]).strip()
         if not para:continue
     t=escape(para).replace("\n","<br/>")
     flow.append(Paragraph(t,styles["body"]))
def page(canvas,doc):
    canvas.setFont("ProofSans",8)
    canvas.setFillColor(colors.HexColor("#587080"))
    canvas.drawRightString(letter[0]-42,25,str(doc.page))
doc=SimpleDocTemplate(sys.argv[2],pagesize=letter,rightMargin=42,leftMargin=42,topMargin=38,bottomMargin=40)
doc.build(flow,onFirstPage=page,onLaterPages=page)
