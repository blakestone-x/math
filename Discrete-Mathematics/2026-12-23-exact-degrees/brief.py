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

ROOT = 'https://github.com/blakestone-x/math/blob/main/Discrete-Mathematics/2026-12-23-exact-degrees/'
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
pdf.setTitle('Disjoint cosets and diameter-two circulants')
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
    assert text(left-1, 93, title, 'Display', 31.2, ink) <= right-left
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

def tiles():
    # One dot per group element. The cells are sorted by coset, not by label.
    for i in range(288):
        c = green if i < 282 else blue if i < 285 else amber if i < 287 else muted
        x,y = 67+(i%24)*8.05, 293+(i//24)*9.3
        dot(x,y,2.45,c)
        if i == 287:
            dot(x,y,1.65,tint)
    text(158, 416, '287 covered, 1 unused', 'Strong', 9.6, muted, 'center')
    text(277, 300, 'How the 49 cosets fit', 'Display', 17.5, ink)
    for i, (col,num,total,idx) in enumerate([(green,'47 groups of 6',282,48),(blue,'1 group of 3',3,96),(amber,'1 group of 2',2,144)]):
        y = 328+33*i
        rect(278, y-9, 3, 16, col)
        text(289, y+3, num.replace('group','coset'), 'Strong', 10.7, col)
        text(408, y+3, str(total)+' points', 'Body', 10.7, body)
        text(541, y+3, 'Index '+str(idx), 'Body', 10.7, body,'right')

def bounds():
    # The two scales are lower guarantees and a conjectured limiting value.
    text(67, 300, 'Vertices divided by the square of the degree', 'Display', 16.5, ink)
    x0=272
    for i,(k,s,c) in enumerate([(3/8,'Lewis’s prediction',amber),(2/5,'Previous subsequence bound',muted),(65/162,'New all-degree lower bound', green)]):
        y = 332 + i*32
        value=x0+160*(k-.35)/.055
        text(67,y+3,s,'Strong',10.9,c)
        line(x0,y,432,y,'#D7E6E5',4)
        line(x0,y,value,y,c,4)
        dot(value,y,4.25,c)
        text(546,y+3,['3/8 = 0.375','2/5 = 0.400','65/162 ≈ 0.401235'][i],'Bold',10.65,c,'right')
    text(x0,420,'0.35','Body',9,muted,'center')
    text(432,420,'0.405','Body',9,muted,'center')

header(1, 'Group theory', 'A counterexample with 49 cosets',
       'A group of 288 elements has 49 disjoint left cosets. The subgroup indices of <b>every one of the 1,176 pairs</b> have greatest common divisor 48.')
section(191, 'The question',
        'A left coset is a translated copy of a subgroup. The index counts how many such copies partition the group. '+link('Sun’s Conjecture 1.2', 'https://arxiv.org/pdf/math/0501451#page=7')+' asks whether, among <i>k</i> disjoint left cosets of finite-index subgroups, some pair of indices must have greatest common divisor at least <i>k</i>.', 254)
tiles()
section(462, 'Why it matters',
        link('Ke Xiang', 'https://doi.org/10.5281/zenodo.24818450')+
        ' reported a counterexample with 2,161 cosets. The previous construction in this repository used 73. The new table lowers the number to 49 and identifies the one omitted point. The minimum remains unknown here. The integer version is separate.',541)
highlight('The '+link('product construction', 'cosets/lean/Family.lean')+' gives 48<i>t</i> + 1 disjoint cosets with all pairwise gcds equal to 48<i>t</i> for every positive integer <i>t</i>.')
section(645, 'What an expert should check first',
        'Compare Sun’s statement with <b>Packing49.Sun</b>. Check the order of multiplication for the left translates and verify that the table uses actual subgroup indices.', 700)
references(('Counterexample.lean','cosets/lean/Counterexample.lean'),
           ('Table','cosets/paper49.md'), ('Hand check','cosets/hand49.md'),
           ('Python check','cosets/verify49.py'),('Lean build log','verification.txt'))
pdf.showPage()

header(2, 'Graph theory', 'A bound for all large degrees',
       'For every rational <i>c</i> below <b>65/162</b>, every sufficiently large degree <i>d</i> admits an undirected circulant of diameter exactly two with more than <i>cd</i>² vertices.')
section(191, 'The question',
        'Arrange vertices in a circle. Give every vertex the same allowed jumps in both directions, with <i>d</i> neighbors in total. How many vertices can the graph have if any two can reach each other in at most two jumps and some pair needs both?', 254)
bounds()
section(462, 'Why it matters',
        link('Lewis, p. 15','https://arxiv.org/pdf/1506.02844#page=15')+
        ' suggested a limiting value of 3/8. A previous Lean proof exceeded 2/5 along a sequence. The new proof works for every large degree, odd or even. The threshold depends on the gap below 65/162. The optimal coefficient remains open.',541)
highlight('A '+link('finite criterion','circulants/lean/Criterion.lean')+
         ' turns one symmetric set with few missing sums into a bound for every sufficiently large degree. The converse only needs a subsequence of odd degrees.')
section(645, 'What an expert should check first',
        'Compare <b>all_degrees</b> with the '+link('graph definition','circulants/README.md')+'. Check how the repair covers missing sums while reserving the half-turn needed for exact degree.',700)
references(('AllDegrees.lean','circulants/lean/AllDegrees.lean'),
           ('Proof guide','circulants/proof.md'),('Finite criterion','circulants/lean/Criterion.lean'),
           ('Lean build log','verification.txt'))
pdf.showPage()
pdf.save()
