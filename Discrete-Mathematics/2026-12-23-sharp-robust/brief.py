"""Build the two-page research brief with Python 3 and ReportLab.

On Debian/Ubuntu, install fonts-open-sans and fonts-noto-core. Pass an
output filename as the only argument or run python3 brief.py to write
brief.pdf beside this file. Set TTF_ROOT to override the font directory.
"""
import os
import sys
from math import sqrt, isqrt
from pathlib import Path

from reportlab.lib.colors import HexColor
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics as fm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen.canvas import Canvas
from reportlab.platypus import Paragraph

ROOT = 'https://github.com/blakestone-x/math/blob/main/Discrete-Mathematics/2026-12-23-sharp-robust/'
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
pdf.setTitle('Sharp asymptotics for robust circulants')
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

def header(i, label, title):
    pdf.bookmarkPage(label)
    pdf.addOutlineEntry(title, label)
    text(left, 38, 'DISCRETE MATHEMATICS', 'Bold', 9, ink, tracking=1)
    text(190, 38, '/', 'Body', 10, muted)
    text(206, 38, label.upper(), 'Strong', 9, green, tracking=1)
    text(right, 38, '23 December 2026', 'Strong', 9.5, muted, 'right')
    line(left, 51, right, 51)
    line(left, 51, left+44, 51, green, 2.4)
    assert text(left-1, 94, title, 'Display', 27.8, ink) <= right-left
    dot(left+3, 116, 3, green)
    text(left+12, 119, 'LEAN-VERIFIED', 'Bold', 9.4, green, tracking=.9)
    line(left, 711, right, 711)
    text(left, 756, 'Lean checks the formal theorems. Literature priority remains unconfirmed.',
         'Body', 9.4, muted)
    text(right, 756, f'0{i}   /   02', 'Bold', 9.3, green, 'right')

def section(y, title, content, limit):
    text(left, y, title, 'Bold', 12.5, ink)
    para(y+6, content, limit, size=11.15, leading=16.2)

def refs(links):
    para(720, '   /   '.join(link(*pair) for pair in links), 740,
         size=9.7, leading=13)

header(1, 'Extremal order', 'How large can a robust circulant be?')
para(133, 'Give an undirected circulant exact degree D and diameter two. '
     'Require r internally disjoint paths of length at most two per pair, and '
     'diameter at most two after fewer than j jump types fail.', 194,
     size=12.45, leading=18.2)
rect(left, 203, right-left, 95, tint)
text(left+16, 225, 'MAXIMUM ORDER', 'Bold', 9.1, green, tracking=1.05)
text(left+16, 261, 'C  =  (1 + o(1)) D² / M', 'Display', 22, ink)
text(left+16, 282, 'M = max(r, 2j)', 'Strong', 11.8, green)
line(323, 220, 323, 282, '#A4C6C0')
para(218, 'For any error tolerance, one K works for every M at least K and every '
     'degree D at least MK. In this range a largest graph exists.',
     290, x=340, end=right-15, size=10.85, leading=15.5)
text(left, 325, 'Which requirement controls the order?', 'Bold', 12.5, ink)
for x, s in [(left, 'REQUIREMENTS'), (290, 'r'), (357, 'j'), (421, 'LEADING ORDER')]:
    text(x, 350, s, 'Bold', 9.2, muted, tracking=.75)
for i, row in enumerate([('Paths only', 'L', '0', 'D² / L'),
                         ('Jump failures only', '0', 'L', 'D² / (2L)'),
                         ('Both', 'L', 'L', 'D² / (2L)')]):
    y = 375+26*i
    line(left, y-17, right, y-17)
    for x, s in zip([left,290,357,421],row):
        text(x, y, s, 'Strong' if x==421 else 'Body', 11.25, green if x==421 else body)
line(left, 437, right, 437)
para(444, 'Here L and D/L both grow without bound. A jump type consists of a generator and '
     'its negative. Losing the type removes its edges everywhere.', 479, size=10.25, leading=14.4, col=muted)
section(501, 'Why the factor of two appears',
        'From one vertex, at most D² short paths can reach other vertices. For jump failures, '
        'the two possible orders of a pair of jumps are vulnerable to the same deletion. '
        'Counting unordered pairs gives 2j(N − 1) ≤ D(D + 2) for a graph of order N.', 565)
section(584, 'What the construction achieves',
        'In the range 2j ≥ r the jump requirement dominates. The construction reaches the '
        'leading order even with 2j paths per pair. The proof works for odd and even '
        'degrees and places no logarithmic lower bound on M.', 645)
para(654, '<b>First check.</b> Compare the path definition with section 1 of the source. '
     'The Lean predicate counts each common neighbor once and includes the direct '
     'edge once for adjacent endpoints. Fixed r and j lie outside this limit.', 707,
     size=10.65, leading=15, col=muted)
refs([('Source and Lean comparison','README.md'),('Maximum theorem','lean/Optimum.lean'),
      ('Upper bounds','lean/SharpTradeoff.lean'),('Proof guide','proof.md')])
pdf.showPage()

header(2, 'Mixed failures', 'How many paths survive a failure?')
para(133, 'Choose any coefficient c below one half. For all sufficiently large m and '
     'D/m, one graph has order above cD²/m and at least 2m common neighbors '
     'per pair. The next guarantee holds on that same graph.', 195, size=12.45, leading=18.2)
rect(left, 204, right-left, 92, tint)
text(left+16, 226, 'FAILURE BUDGET', 'Bold', 9.1, green, tracking=1.05)
text(left+16, 262, '2f + b < 2m', 'Display', 23, ink)
text(left+16, 282, 'f jump types, b vertices', 'Strong', 10.9, green)
line(255, 220, 255, 281, '#A4C6C0')
para(218, 'After f jump types fail, at least 2(m − f) middle vertices remain per pair. '
     'Removing b further vertices under this budget leaves a two-step path between '
     'any surviving endpoints.', 290, x=273, end=right-15, size=10.9, leading=15.7)
section(323, 'A strict improvement starting at m = 2,048',
        'The normalized order mN/D² exceeds 0.415 for every m at least 2,048 and '
        'D at least mK, with one K. This exceeds the earlier 0.41421356… bound. '
        'The construction gives no improvement for m = 1.', 382)
text(left, 409, 'FIXED m', 'Bold', 9.2, muted, tracking=.7)
text(145, 409, 'LOWER COEFFICIENTS', 'Bold', 9.2, muted, tracking=.7)
text(right, 409, 'CEILING   0.500', 'Bold', 9.2, muted, 'right', tracking=.7)
x0,x1=145,472
def scale(value):
    return x0+(x1-x0)*(value-0.4)/0.1
for i, m in enumerate([2048,10000,100000,1000000]):
    y = 432+23*i
    n=2*m+296
    R=isqrt(2*m-1)+1
    v=m*n/(n+4*R)**2
    text(left,y,f'{m:,}','Body',10.8)
    rect(x0,y-8,x1-x0,6,'#E5EEEE')
    rect(x0,y-8,scale(v)-x0,6,green)
    text(right, y, f'{int(v*100000)/100000:.5f}', 'Strong',10.8,ink, 'right')
line(scale(sqrt(2)-1),419,scale(sqrt(2)-1),506,amber,1.25)
para(513, 'Bars start at 0.400. The copper line marks the earlier coefficient. Values are '
     'rounded down from the fixed-m formula and require very large degrees.', 546,
     size=10.05,leading=14.25,col=muted)
section(575, 'Why a single failure costs at most two paths',
        'Choose two-step routes so that neither the first jumps nor the second jumps '
        'contain both signs of a generator. This leaves only one vulnerable route in each '
        'position. A fourth-degree polynomial bounds the number of conflicting labels.', 637)
para(651, '<b>First check.</b> The leading coefficient stays nonzero after reduction modulo '
     'a prime factor. Two exceptional classes use a separate construction. The mixed '
     'budget strengthens the earlier separate guarantees.', 706,
     size=10.65, leading=15, col=muted)
refs([('Source and Lean comparison','mixed.md'),('Mixed failures','lean/Mixed.lean'),
      ('Fixed bound','lean/FixedMultiplicity.lean'),('Verification','verification.txt')])
pdf.showPage()
pdf.save()
