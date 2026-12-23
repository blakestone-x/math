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

ROOT = 'https://github.com/blakestone-x/math/blob/main/Discrete-Mathematics/2026-12-23-frontiers/'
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
    text(left, 752, 'Lean checked the formal theorems. The informal arguments await expert review.',
         'Body', 9.2, muted)
    text(right, 752, f'0{i}   /   02', 'Bold', 9.3, green, 'right')

def section(y, title, content, limit):
    text(left, y, title, 'Bold', 12.2, ink)
    para(y+7, content, limit)

def informal(s):
    line(left, 552, right, 552)
    text(left, 573, 'INFORMAL PROOF', 'Bold', 9.15, amber, tracking=.9)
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
    # Rows are X and its remaining point. Columns are Y and its remaining point.
    x, y, step = 84, 286, 28
    for i, j, h, w, color in [(0,0,3,2,green), (0,2,3,1,blue), (3,0,1,2,amber)]:
        rect(x+step*j+2, y+step*i+2, w*step-4, h*step-4, color)
        for a in range(h):
            for b in range(w):
                dot(x+step*(j+b+.5),y+step*(i+a+.5),3.2,'#FFFFFF')
    cx, cy = x+2.5*step, y+3.5*step
    dot(cx, cy, 4.4, muted)
    dot(cx, cy, 3.1, tint)
    text(x+1.5*step, 414, '1 unused point', 'Strong', 9.6, muted, 'center')
    text(210, 297, 'The last 12 elements', 'Display', 17.5, ink)
    para(307, 'Seventy cosets of size 6 cover 420 elements. The last three cosets fit into a 4 × 3 rectangle, leaving just one element uncovered.', 360, x=210, end=550, size=11.1, leading=15.7)
    for j, (color, label, idx) in enumerate([(green, '6 elements', 72), (blue, '3 elements', 144), (amber, '2 elements', 216)]):
        x = 210 + 113*j
        rect(x, 376, 3, 32, color)
        text(x+10, 387, label, 'Bold', 10.5, color)
        text(x+10, 404, 'Index ' + str(idx), 'Body', 10.4, body)

def graph():
    # The symmetric set {±1, ±5} in Z/13Z has diameter exactly two.
    n, jumps = 13, [1, 5, 8, 12]
    assert len(set((a+b)%n for a in [0]+jumps for b in [0]+jumps)) == n
    xy = [(131+60*sin(2*pi*i/n),350-60*cos(2*pi*i/n)) for i in range(n)]
    for i, point in enumerate(xy):
        for k in (1,5):
            line(*point, *xy[(i+k)%n], '#A1BEBB', .89)
    for i, j in [(0,5), (5,10)]:
        line(*xy[i], *xy[j], amber, 2.25)
    for i, (x, y) in enumerate(xy):
        dot(x, y, 9.1, tint)
        dot(x, y, 8.1, amber if i in (0,5,10) else green)
        text(x, y+2.9, str(i), 'Bold', 8.25, '#FFFFFF', 'center')
    text(220, 298, 'A small example with 13 vertices', 'Display', 16.8, ink)
    para(309,'From each vertex, move 1 or 5 places in either direction around the circle. Every vertex has four neighbors, and every pair is at most two steps apart.', 377, x=220, end=547, size=11.1, leading=15.7)
    para(381,'<b>Vertex 10</b> is out of reach in one jump from 0. Two jumps of 5 get there via vertex 5.', 424, x=220, end=547, size=10.9, leading=15.3, col=amber)

header(1, 'Group theory', 'Sun’s conjecture fails at 73 cosets',
       'A group of 432 elements has 73 disjoint left cosets. Every pair of subgroup indices has greatest common divisor <b>72</b>, one short of Sun’s bound.')
section(191, 'The question',
        'A left coset is a translated copy of a subgroup. The subgroup’s index counts how many such copies partition the group. For <i>k</i> ≥ 2 disjoint left cosets of finite-index subgroups, must two of their indices have greatest common divisor at least <i>k</i>?', 254)
tiles()
section(462, 'Why it matters',
        link('Sun’s Conjecture 1.2', 'https://arxiv.org/pdf/math/0501451#page=7') +
        ' proposed this bound for every group. ' +
        link('Ke Xiang', 'https://doi.org/10.5281/zenodo.24818450') +
        ' previously reported a counterexample with 2,161 cosets. Here 71 cosets have index 72, one has index 144 and one has index 216. Even the two larger indices have greatest common divisor 72. The case of the integers is separate.', 541)
informal('A separate '+link('argument for small families', 'cosets/seven_proof.md')+
         ' supports Sun’s bound for 2 ≤ <i>k</i> ≤ 7 in every group. The smallest possible size of a counterexample remains undetermined here.')
section(645, 'What an expert should check first',
        'Compare Sun’s statement with <b>Packing.Sun</b>. In <b>actualIndex</b> and <b>separated</b>, check that the indices belong to genuine subgroups and that each point belongs to at most one coset.', 700)
references(('Counterexample.lean','cosets/lean/Counterexample.lean'),
           ('Construction','cosets/paper.md'), ('Python check','cosets/check.py'),
           ('Lean build log','cosets/lean-verification.txt'))
pdf.showPage()

header(2, 'Graph theory', 'Circulants beat the 3/8 prediction',
       'For arbitrarily large degrees <i>d</i>, an undirected circulant graph can have <b>more than 2<i>d</i>²/5 vertices</b> and diameter exactly two.')
section(191, 'The question',
        'Arrange vertices in a circle. Give every vertex the same set of allowed jumps in both directions, with <i>d</i> neighbors in total. How many vertices can the graph have if any two can reach each other in at most two jumps and some pair needs both?', 254)
graph()
section(462, 'Why it matters',
        link('Lewis, p. 15','https://arxiv.org/pdf/1506.02844#page=15') +
        ' suggested that the '+link('largest number of vertices', 'https://arxiv.org/pdf/1506.04962#page=2')+
        ' divided by <i>d</i>² might approach 3/8 (0.375). The construction exceeds 2/5 (0.400) for degrees beyond any chosen threshold. That fixed gap rules out the predicted limit. Lewis’s upper bounds for specific families still stand.', 541)
informal('A '+link('separate proof', 'circulants/parity.md')+
         ' gives a stronger bound for <b>all sufficiently large degrees</b>. For any ε &gt; 0, the maximum eventually reaches at least (√2 − 1 − ε)<i>d</i>², where √2 − 1 ≈ 0.4142.')
section(645, 'What an expert should check first',
        'Compare <b>above_two_fifths</b> with '+link('ExactTwo', 'circulants/lean/Graph.lean')+
        '. Verify the degree quantifier and the witness requiring two jumps. Then check how '+link('two consecutive zero coefficients', 'circulants/lean/MixedPair.lean')+' absorb a carry.', 700)
references(('Main.lean','circulants/lean/Main.lean'),
           ('Theorem and definitions','circulants/README.md'),
           ('Prior work','circulants/prior.md'), ('Lean build log','circulants/lean-verification.txt'))
pdf.showPage()
pdf.save()
