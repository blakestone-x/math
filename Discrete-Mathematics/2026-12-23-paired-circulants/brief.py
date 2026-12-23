"""Build the two-page research brief with Python 3 and ReportLab.

On Debian/Ubuntu, install fonts-open-sans and fonts-noto-core fonts-dejavu-core. Pass an
output filename as the only argument or run python3 brief.py to write
brief.pdf beside this file. Set TTF_ROOT to override the font directory.
"""
import os
import sys
from math import sqrt
from pathlib import Path

from reportlab.lib.colors import HexColor
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics as fm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen.canvas import Canvas
from reportlab.platypus import Paragraph

ROOT = 'https://github.com/blakestone-x/math/blob/main/Discrete-Mathematics/2026-12-23-paired-circulants/'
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
pdf.setTitle('Undirected circulants of diameters two and three')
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

def header(i, label, title, result="LEAN-VERIFIED", color=green):
    pdf.bookmarkPage(label)
    pdf.addOutlineEntry(title, label)
    text(left, 38, 'DISCRETE MATHEMATICS', 'Bold', 9, ink, tracking=1)
    text(190, 38, '/', 'Body', 10, muted)
    text(206, 38, label.upper(), 'Strong', 9, green, tracking=1)
    text(right, 38, '23 December 2026', 'Strong', 9.5, muted, 'right')
    line(left, 51, right, 51)
    line(left, 51, left+44, 51, green, 2.4)
    assert text(left-1, 94, title, 'Display', 27.8, ink) <= right-left
    dot(left+3, 116, 3, color)
    text(left+12, 119, result, 'Bold', 9.4, color, tracking=.9)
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

fm.registerFont(TTFont('Math', str(fonts / 'dejavu/DejaVuSans.ttf')))
source = ('Bevan, Erskine and Lewis, p. 2', 'https://arxiv.org/pdf/1506.04962#page=2')
old = ROOT.split('2026-12-23-paired')[0] + '2026-12-23-parity/lean/RootTwo.lean'
quote = '“CC(d, k) is the largest order of an undirected circulant graph with degree d and diameter k.”'

def comparison(k, formula):
    line(left, 468, right, 468)
    line(295, 481, 295, 556)
    text(left, 490, 'PUBLISHED DEFINITION', 'Bold', 9, muted, tracking=.7)
    text(311, 490, 'LEAN STATEMENT  /  ' + ('CUBIC' if k == 3 else 'PREVIOUS BOUND'),
         'Bold', 9, muted, tracking=.7)
    para(497, quote, 559, end=280, size=10.4, leading=14.1)
    text(311, 512, formula, 'Math', 10.55, ink)
    text(311, 530, '∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ,', 'Math', 10.55, ink)
    last = 'c * (D : ℝ)^' + str(k) + ' < (N : ℝ) ∧ Exact' + ('Three' if k == 3 else 'Two') + ' N D'
    text(311, 548, last, 'Math', 10.55, ink)

header(1, 'Diameter three', 'A larger circulant in three jumps')
para(133, 'For every real c below <b>99/1024</b>, every sufficiently large degree D admits '
     'an undirected circulant with more than cD³ vertices and diameter exactly three. '
     'This includes even and odd degrees.', 193, size=12.3, leading=18.1)

rect(left, 201, right-left, 130, tint)
text(60, 221, 'COEFFICIENT OF D³', 'Bold', 9.2, green, tracking=.8)
text(551, 221, 'Lower bounds through all large degrees', 'Strong', 9.5, muted, 'right')
for i, (name, z) in enumerate([('Bevan et al.  ·  Theorem 8(a)', 7 / 125),
                                ('Earlier informal proof', (sqrt(3) - 1) / 8),
                                ('Paired construction', 99 / 1024)]):
    y = 243 + i*24
    col = [muted, '#688F93', green][i]
    text(60, y, name, 'Strong' if i == 2 else 'Body', 10.45, ink)
    rect(223, y-8, 235, 8, '#D4E6E3')
    rect(223, y-8, 235*z*6, 8, col)
    text(551, y, f'{z:.7f}', 'Strong', 10.9, col, 'right')
text(223, 314, '0', 'Body', 9.5, muted)
text(458, 314, '1/6   counting upper bound', 'Body', 9.5, muted, 'right')
section(357, 'How two sets share the work',
        'Each set has its own coordinates and a common cyclic factor with a parity map. '
        'One jump supplies the target parity and the coordinates private to its set. '
        'The other set supplies the remaining even part with two jumps. A signed pattern '
        'modulo 99 makes both sets work over the same group.', 454)
comparison(3, '(c : ℝ) (hc : c < 99/1024) :')
section(584, 'First check for an expert',
        'In WingSet.lean check that every projected target has a representative of the '
        'required parity, including the exceptions to modular division. In Join.lean '
        'check why the other set then covers the residual target.', 648)
para(657, '<b>Scope.</b> The lower coefficient rises by about 5.65% over the repo’s earlier '
     'informal bound. Neither the optimal coefficient nor a practical degree threshold follows.',
     704, size=10.7, leading=15.6)
refs([source, ('Cubic.lean', 'lean/Cubic.lean'), ('ExactThree', 'lean/Diameter.lean'),
      ('Proof guide', 'proof.md'), ('Kernel replay', 'kernel.txt')])
pdf.showPage()

header(2, 'Diameter two', 'The ordinary bound still stands',
       'FAILED   /   STRICT IMPROVEMENT', amber)
para(133, 'Can every sufficiently large degree D support a diameter-two undirected '
     'circulant with more than cD² vertices for some c above '
     '<font name="Math">√2 − 1</font>? The tested constructions did not reach that target.',
     194, size=12.3, leading=18.1)
rect(left, 201, right-left, 119, tint)
text(61, 223, 'PREVIOUS LOWER COEFFICIENT', 'Bold', 9.1, green, tracking=.7)
text(61, 260, '√2 − 1', 'Math', 24, ink)
text(61, 291, '0.41421356…', 'Strong', 12.4, green)
line(268, 217, 268, 304, '#A4C6C0')
para(219, 'The counting upper coefficient is <b>1/2</b>. Iterating the '
     'existing parity formula 2x/(1 + x)² from below cannot cross the '
     'lower coefficient. This obstruction applies to that formula alone.',
     308, x=284, end=549, size=10.85, leading=15.9)
section(350, 'LEAN-VERIFIED   /   A necessary contribution from odd jumps',
        'Fix a positive gap ε. Suppose a coefficient strictly above '
        '<font name="Math">√2 − 1 + ε</font> works through all large degrees. '
        'We can then choose circulants of even order above that threshold with '
        'more than <b>ε²(D + 1)²/16</b> even targets that require two odd jumps. '
        'We proved an equivalent finite test. Our search found no passing set.',
        456)
comparison(2, '(c : ℝ) (hc : c < Real.sqrt 2 - 1) :')
section(584, 'First check for an expert',
        'Adjoin zero to the jumps before counting which even targets have no even '
        'representation. Check how compression improves the coefficient when too '
        'few targets require odd jumps. That step may change the graph family.', 648)
para(657, '<b>LEAN-VERIFIED.</b> A proposed family approaching 4/9 fails because two '
     'pairs must collide. This proof assumes distinct columns for the sums it tests.',
     704, size=10.7, leading=15.6)
follow = ROOT.replace('paired-circulants', 'odd-sums')
refs([source, ('RootTwo.lean', old), ('Finite test', follow + 'lean/Hunt.lean'),
      ('Proof', follow + 'proof.md'), ('Collision theorem', follow + 'columns.md')])
pdf.showPage()
pdf.save()
