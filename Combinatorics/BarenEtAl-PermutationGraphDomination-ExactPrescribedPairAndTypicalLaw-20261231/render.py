from pathlib import Path
from html import escape
import re
from reportlab.lib import colors
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_LEFT
from reportlab.lib.pagesizes import A4
from reportlab.lib.units import mm
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, KeepTogether, Preformatted
base=Path('/usr/share/fonts/truetype/dejavu')
for name,filename in [('DVS','DejaVuSans.ttf'),('DVS-B','DejaVuSans-Bold.ttf'),('DVS-I','DejaVuSans-Oblique.ttf'),('DVS-BI','DejaVuSans-BoldOblique.ttf')]:
    pdfmetrics.registerFont(TTFont(name,str(base/filename)))
pdfmetrics.registerFontFamily('DVS',normal='DVS',bold='DVS-B',italic='DVS-I',boldItalic='DVS-BI')
ink=colors.HexColor('#1d2632'); muted=colors.HexColor('#586679'); accent=colors.HexColor('#203b57')
body=ParagraphStyle('body',fontName='DVS',fontSize=9.5,leading=14.1,spaceAfter=7,textColor=ink,allowWidows=0,allowOrphans=0)
heading=ParagraphStyle('heading',fontName='DVS-B',fontSize=13.2,leading=16,spaceBefore=12,spaceAfter=7,textColor=accent,keepWithNext=True)
title=ParagraphStyle('title',fontName='DVS-B',fontSize=21,leading=26,spaceAfter=12,textColor=accent,keepWithNext=True)
li=ParagraphStyle('li',parent=body,leftIndent=14,firstLineIndent=-10,spaceAfter=4)
formula=ParagraphStyle('formula',parent=body,leftIndent=10,spaceBefore=2,spaceAfter=8,fontName='DVS',fontSize=9.3,leading=14)

def fmt(s):
    s=escape(s)
    s=re.sub(r'\*\*(.+?)\*\*',r'<b>\1</b>',s)
    s=re.sub(r'(?<![\w*])\*([^*\n]+)\*(?![\w*])',r'<i>\1</i>',s)
    s=re.sub(r'`([^`]+)`',r'<font color="#43566a">\1</font>',s)
    def link(m):
        label,uri=m.groups(); return f'<font color="#235d83">{label}</font> ({uri})'
    s=re.sub(r'\[([^\]\n]+)\]\(([^)\n]+)\)',link,s)
    return s

def render(src,dest,short):
    source=Path(src).read_text()
    source=re.sub(r'(?m)^(#{1,6} .*?)\n(?=\S)',r'\1\n\n',source)
    parts=re.split(r'(```python[\s\S]*?```)|\n\s*\n',source.strip()); parts=[x for x in parts if x and x.strip()]
    story=[]
    for part in parts:
        lines=part.splitlines(); p=part.strip()
        if p.startswith('```python'):
            story.append(Preformatted('\n'.join(lines[1:-1]),ParagraphStyle('code',fontName='Courier',fontSize=7.4,leading=9.2,spaceAfter=8))); continue
        if p.startswith('# '): story.append(Paragraph(fmt(p[2:].replace('\n',' ')),title)); continue
        if p.startswith('## '): story.append(Paragraph(fmt(p[3:].replace('\n',' ')),heading)); continue
        if p.startswith('### '): story.append(Paragraph(fmt(p[4:].replace('\n',' ')),ParagraphStyle('subheading',parent=heading,fontSize=10.5,leading=13,spaceBefore=4))); continue
        if all(x.startswith(('* ','- ')) for x in lines):
            for x in lines: story.append(Paragraph('• '+fmt(x[2:]),li))
            continue
        if part.startswith('  ') or (len(lines)>1 and all(x.startswith('  ') for x in lines)):
            story.append(Paragraph('<br/>'.join(fmt(x.strip()) for x in lines),formula)); continue
        story.append(Paragraph(fmt(' '.join(x.strip() for x in lines)),body))
    def page(canvas,doc):
        W,H=A4
        canvas.setStrokeColor(colors.HexColor('#b7c5d1')); canvas.setLineWidth(.45)
        canvas.line(20*mm,H-17*mm,W-20*mm,H-17*mm)
        canvas.setFont('DVS',7.5); canvas.setFillColor(muted)
        canvas.drawString(20*mm,H-13.5*mm,short)
        canvas.line(20*mm,16*mm,W-20*mm,16*mm)
        canvas.drawString(20*mm,11*mm,'Mathematical research manuscript  |  31 December 2026')
        canvas.drawRightString(W-20*mm,11*mm,str(doc.page))
    doc=SimpleDocTemplate(str(dest),pagesize=A4,leftMargin=20*mm,rightMargin=20*mm,topMargin=22*mm,bottomMargin=21*mm,title=short,author='Blake Stone')
    doc.build(story,onFirstPage=page,onLaterPages=page)
root=Path(__file__).resolve().parent
render(root/'paper.md',root/'paper.pdf','Permutation graphs: exact prescribed-set counts and typical domination')
