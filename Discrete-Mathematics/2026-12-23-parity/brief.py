"""Build the two-page research brief with Python 3 and ReportLab.

On Debian/Ubuntu, install fonts-open-sans and fonts-noto-core. Pass an
output filename as the only argument or run python3 brief.py to write
brief.pdf beside this file. Set TTF_ROOT to override the font directory.
"""
import os
import sys
from math import pi, cos, sin
from pathlib import Path

from reportlab.lib.colors import HexColor
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics as fm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen.canvas import Canvas
from reportlab.platypus import Paragraph

ROOT = 'https://github.com/blakestone-x/math/blob/main/Discrete-Mathematics/2026-12-23-parity/'
fonts = Path(os.environ.get('TTF_ROOT', '/usr/share/fonts/truetype'))
for face, filename in [('Body', 'open-sans/OpenSans-Regular'),
                       ('Strong', 'open-sans/OpenSans-Semibold'),
                       ('Bold', 'open-sans/OpenSans-Bold'),
                       ('Italic', 'open-sans/OpenSans-Italic'),
                       ('Both', 'open-sans/OpenSans-BoldItalic'),
                       ('Display', 'noto/NotoSerif-Regular')]:
    fm.registerFont(TTFont(face, str(fonts / (filename + '.ttf'))))
fm.registerFontFamily('Body', normal='Body', bold='Strong', italic='Italic', boldItalic='Both')

width, height = 612, 792
left, right = 46, width - 46
ink, body, muted = '#102938', '#203A47', '#49606C'
green, amber, blue = '#00695C', '#A1471D', '#145678'
rule, tint = '#BDCECC', '#EDF5F3'
outfile = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).with_suffix('.pdf')
pdf = Canvas(str(outfile), pagesize=(width, height), invariant=True)
pdf.setTitle('Undirected circulants of diameter two')
pdf.setSubject('Two results in discrete mathematics, 23 December 2026')
pdf.setAuthor('Discrete Mathematics')

def line(x, y, u, v, color=rule, size=.65):
    pdf.setLineWidth(size)
    pdf.setStrokeColor(HexColor(color))
    pdf.line(x, height-y, u, height-v)

def rect(x, y, w, h, col):
    pdf.setFillColor(HexColor(col))
    pdf.rect(x, height-y-h, w, h, fill=1, stroke=0)

def dot(x, y, r, col):
    pdf.setFillColor(HexColor(col))
    pdf.circle(x, height-y, r, fill=1, stroke=0)

def text(x, y, s, face='Body', size=11, col=body, align='left', tracking=0):
    advance = fm.stringWidth(s, face, size) + (len(s)-1)*tracking
    x -= {'left':0, 'center':.5, 'right':1}[align] * advance
    assert 0 <= x and x + advance <= width, (s, x, advance)
    t = pdf.beginText(x, height-y)
    t.setFont(face, size)
    t.setFillColor(HexColor(col))
    t.setCharSpace(tracking)
    t.textOut(s)
    t.setCharSpace(0)
    pdf.drawText(t)
    return advance

def para(y, s, limit, x=left, end=right, size=11.45, leading=16.6, col=body):
    style = ParagraphStyle('body', fontName='Body', fontSize=size,
                           textColor=HexColor(col), leading=leading)
    p = Paragraph(s, style)
    _, h = p.wrap(end-x, height)
    assert y + h <= limit + .01, ('Overflow', y+h-limit, s[:65])
    p.drawOn(pdf, x, height-y-h)

def link(s, url):
    if not url.startswith('https://'):
        url = ROOT + url
    return f'<link href="{url}" color="{blue}"><u>{s}</u></link>'

def header(i, area, title, deck):
    pdf.bookmarkPage(area)
    pdf.addOutlineEntry(title, area)
    text(left, 39, 'DISCRETE MATHEMATICS', 'Bold', 9, ink, tracking=1)
    text(189, 39, '/', 'Body', 10, muted)
    text(203, 39, area.upper(), 'Strong', 9, green, tracking=.9)
    text(right, 39, '23 December 2026', 'Strong', 9.6, muted, 'right')
    line(left, 51, right, 51)
    line(left, 51, left+43, 51, green, 2.3)
    assert text(left-1, 93, title, 'Display', 28.8, ink) <= right-left
    dot(left+3, 116, 3, green)
    text(left+12, 119, 'LEAN-VERIFIED', 'Bold', 9.2, green, tracking=1)
    para(127, deck, 169, size=13.2, leading=18.6, col=ink)
    rect(left, 268, right-left, 164, tint)
    line(left, 705, right, 705)
    text(left, 752, 'Lean checked the formal theorems. Priority is provisional. No external peer review is claimed.',
         'Body', 9.2, muted)
    text(right, 752, f'0{i}   /   02', 'Bold', 9.3, green, 'right')

def section(y, title, content, limit):
    text(left, y, title, 'Bold', 12.2, ink)
    para(y+7, content, limit)

def highlight(s):
    line(left, 552, right, 552)
    text(left, 573, 'LEAN-VERIFIED', 'Bold', 9.15, amber, tracking=.9)
    para(580, s, 617, size=11.25, leading=16.4)

def references(*pairs):
    x = left
    for i, (s, url) in enumerate(pairs):
        if i:
            text(x+10, 729, '·', 'Bold', 10, muted)
            x += 24
        n = text(x, 729, s, 'Strong', 10, blue)
        line(x, 731, x+n, 731, blue, .5)
        pdf.linkURL(ROOT+url, (x, height-734, x+n, height-717), relative=0, thickness=0)
        x += n
    assert x <= right

header(1,'Circulant graphs','A stronger diameter-two bound',
       'For every real <b>c &lt; √2 − 1</b>, every sufficiently large degree <i>D</i> admits an undirected circulant of diameter exactly two with <b>more than cD² vertices</b>.')
section(195, 'How many vertices can a degree-D network reach in two jumps?',
        'Arrange vertices around a circle. Give each vertex the same allowed jumps in both directions. The bound applies to every sufficiently large degree, including both parities. The threshold depends on the choice of <i>c</i>.',264)
text(64,295,'Number of vertices divided by degree squared', 'Strong',13.3,ink)
def xpos(x):
    return 251+225*(x-.37)/.05
for x in [.37,.38,.39,.40,.41,.42]:
    line(xpos(x),309,xpos(x),397,'#CFDEDA',.7)
    text(xpos(x),416,'%.2f'%x,'Body',9.0,muted,'center')
for y,label,z,value,color in [(321,'Lewis’s prediction',.375,'3/8',amber),
    (352,'Previous Lean bound',65/162,'65/162',muted),
    (383,'New Lean bound',2**.5-1,'√2 − 1',green)]:
    text(64,y+4,label,'Strong',11.2,color)
    line(251,y,xpos(z),y,color,4)
    dot(xpos(z),y,4,color)
    text(543,y+4,value,'Bold',11.3,color,'right')
section(462, 'How the proof improves the bound',
        'Two expansions of the cyclic group place generators in even and odd classes. Their sums cover almost every target. A separate repair supplies the missing sums. Starting at a coefficient <i>x</i>, the construction reaches any coefficient below <b>2x/(1 + x)²</b>.',544)
highlight('The positive fixed point is <b>√2 − 1 ≈ 0.414214</b>. Lean checks that this recurrence stays below or at that value. The optimal coefficient remains open.')
section(645,'What an expert should check first',
        'Read '+link('the exact quantifiers','lean/RootTwo.lean')+' and check the sign choice in '+link('Projection.lean','lean/Projection.lean')+'. '
        'The exceptional horizontal residues must be charged to the repair budget.',700)
references(('Source and theorem','README.md'),('Proof guide','proof.md'),
           ('Prior work','notes.md'),('Build transcript','verification.txt'))
pdf.showPage()

header(2,'Network reliability','Two-step routes that survive failures',
       'At the same leading coefficient, every pair of distinct vertices can have <b>two paths of length two</b> with different middle vertices.')
section(195,'A stronger result for any positive integer m',
        'Fix <i>c</i> below √2 − 1. One constant <i>K</i> works for every <i>m</i> and every degree <i>D</i> at least <i>mK</i>. The graph has more than <i>cD²/m</i> vertices and at least <b>2m common neighbors</b> for every pair.',264)
text(64,294,'Example with m = 2','Strong',13.3,ink)
for i,yy in enumerate([314,344,374,404]):
    col=blue if i<2 else green
    line(84,359,180,yy,col,1.35)
    line(180,yy,276,359,col,1.35)
    dot(180,yy,10,col)
    text(180,yy+3.6,str(i+1),'Bold',10,'#FFFFFF','center')
for xx,label in [(84,'A'),(276,'B')]:
    dot(xx,359,13,ink)
    text(xx,363,label,'Bold',11,'#FFFFFF','center')
para(309,'Four distinct middle vertices give four independent two-step routes between A and B. Removing any three other vertices leaves at least one route.',406,x=312,end=549,size=11.0,leading=15.6)
text(64,422,'Local schematic of the guaranteed paths', 'Body',9,muted)
section(461,'What happens if an entire jump type fails?',
        'A jump type includes both directions of one allowed step, everywhere on the circle. Removing any <b>m − 1</b> types leaves the diameter exactly two. This guarantee is separate from the one for individual vertex failures.',542)
highlight('Any strict improvement in the ordinary asymptotic coefficient also improves the coefficient of this stronger bound after scaling the order by <i>m</i>.')
section(645,'What an expert should check first',
        'Compare '+link('Guarantees','lean/GraphTheorem.lean')+' with the graph requirements. Check how '+link('Outages.lean','lean/Outages.lean')+' handles targets that reduce to zero, where one failed type can block several paths.',700)
references(('Source and theorem','robust.md'),('GraphTheorem.lean','lean/GraphTheorem.lean'),
           ('Threshold equivalence','lean/ComparisonStrong.lean'),('Build transcript','verification.txt'))
pdf.showPage()
pdf.save()
