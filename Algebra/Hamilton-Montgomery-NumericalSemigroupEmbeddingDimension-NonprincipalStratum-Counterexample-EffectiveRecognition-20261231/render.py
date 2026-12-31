from pathlib import Path
import re, html
from reportlab.lib import colors
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_CENTER, TA_LEFT
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, KeepTogether
from reportlab.lib.pagesizes import letter
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
for name,file in [('D','DejaVuSans.ttf'),('DB','DejaVuSans-Bold.ttf'),('DI','DejaVuSans-Oblique.ttf'),('M','DejaVuSansMono.ttf')]:
    pdfmetrics.registerFont(TTFont(name,'/usr/share/fonts/truetype/dejavu/'+file))
pdfmetrics.registerFontFamily('D',normal='D',bold='DB',italic='DI',boldItalic='DB')
ink=colors.HexColor('#182434'); accent=colors.HexColor('#123a54')
body=ParagraphStyle('Body',fontName='D',fontSize=9.6,leading=14.1,textColor=ink,spaceAfter=7,allowWidows=0,allowOrphans=0)
title=ParagraphStyle('Title',fontName='DB',fontSize=18,leading=23,textColor=accent,spaceAfter=12)
head=ParagraphStyle('Heading',fontName='DB',fontSize=12,leading=16,textColor=accent,spaceBefore=10,spaceAfter=5,keepWithNext=True)
formula=ParagraphStyle('Equation',fontName='M',fontSize=8.6,leading=12.1,leftIndent=18,rightIndent=6,spaceAfter=6,spaceBefore=2,textColor=ink)
metadata=ParagraphStyle('Meta',fontName='D',fontSize=10,leading=14,textColor=colors.HexColor('#52657a'),spaceAfter=14)
def markup(s):
    s=html.escape(s.replace('–','-').replace('—','-'))
    s=re.sub(r'\[([^\]]+)\]\((https?://[^)]+)\)',r'<link href="\2" color="#164b7b">\1</link>',s)
    s=re.sub(r'\*\*([^*]+)\*\*',r'<b>\1</b>',s)
    s=re.sub(r'(?<!\*)\*([^*]+)\*(?!\*)',r'<i>\1</i>',s)
    return s
p=Path('manuscript.md').read_text().split('---',2)[2].strip()
story=[Paragraph('Honest embedding dimension and counterexamples to Hamilton’s Questions 4.7 and 4.8',title),Paragraph('Independent research manuscript  |  December 31, 2026',metadata)]
for block in re.split(r'\n\s*\n',p):
    block=block.strip('\n')
    if not block.strip(): continue
    lines=block.splitlines()
    if lines[0].startswith('## '):
        story.append(Paragraph(markup(lines[0][3:]),head))
        lines=lines[1:]
        if not lines: continue
    if all(line.startswith(' ') for line in lines):
        for line in lines: story.append(Paragraph(markup(line.strip()),formula))
    elif any(line.startswith('    ') for line in lines):
        normal=[]
        for line in lines:
            if line.startswith('    '):
                if normal: story.append(Paragraph(markup(' '.join(normal)),body)); normal=[]
                story.append(Paragraph(markup(line.strip()),formula))
            else: normal.append(line)
        if normal: story.append(Paragraph(markup(' '.join(normal)),body))
    else:
        story.append(Paragraph(markup(' '.join(line.strip() for line in lines)),body))
def footer(canvas,doc):
    canvas.saveState(); canvas.setStrokeColor(colors.HexColor('#d8e0e7')); canvas.line(50,41,562,41)
    canvas.setFont('D',8); canvas.setFillColor(colors.HexColor('#52657a')); canvas.drawString(50,27,'Honest embedding dimension and Hamilton’s questions'); canvas.drawRightString(562,27,str(doc.page)); canvas.restoreState()
SimpleDocTemplate('manuscript.pdf',pagesize=letter,leftMargin=50,rightMargin=50,topMargin=46,bottomMargin=54,title='Honest embedding dimension and counterexamples to Hamilton’s Questions 4.7 and 4.8',author='Independent research manuscript').build(story,onFirstPage=footer,onLaterPages=footer)
