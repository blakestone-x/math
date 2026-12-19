"""Check the common adjacent-rank sequence and the directional speed constant.

Use Python 3.11+ with assertions enabled. The root validation and all signs
inside the larger local state cube are part of the directional heat paper.
This calculation uses only its certified 1e-22 root box.
"""
from fractions import Fraction
from itertools import combinations
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable assertions.")
here = Path(__file__).resolve().parent
root = here.parent
sys.path.insert(0, str(root/'2026-12-19-local'))
from certify import S, box, pm, logistic

source = root/'2026-12-19-directional-heat'/'stationary.txt'
v, a, b, d, e, A, B, C, D, l = (box(t)+pm(box('1e-22'))
                                for t in source.read_text().split())
prices = [(v*(1-2*l), -l), (A, B), (C, D), (box(0), box(0))]
logits = [(v, box('.5')), (a, b), (d, e), (v, box(1))]
pairs = list(combinations(range(4), 2))


def order(lines):
    perm = sorted(range(4), key=lambda i: -lines[i][1].l)
    assert all(lines[i][1].l > lines[j][1].h for i, j in zip(perm, perm[1:]))
    return perm


def label(perm):
    return ''.join('HABC'[i] for i in perm)


def value(line, point):
    return line[0]+point*line[1]


events = []
orders = [order(prices), order(logits)]
assert list(map(label, orders)) == ['ACHB', 'CABH']
for family, lines in enumerate([prices, logits]):
    for i, j in pairs:
        slope = lines[i][1]-lines[j][1]
        x = (lines[j][0]-lines[i][0])/slope
        events.append((x, family, i, j, abs(slope)))
events.sort(key=lambda item:item[0].l)
assert all(x[0].h < y[0].l for x, y in zip(events, events[1:]))
assert events[0][0].l > -6*S and events[-1][0].h < 20*S
count = [[], []]
total = box(0)
print('family   crossing x     ranks       left orders      slope magnitude')
for x, family, i, j, slope in events:
    perm, other = orders[family], orders[1-family]
    u, w = sorted([perm.index(i), perm.index(j)])
    assert w == u+1
    count[family].append(u+1)
    r, s = other[u], other[w]
    if family:
        f = logistic(value(logits[i], x))
        slope *= f*(1-f)*abs(value(prices[r], x)-value(prices[s], x))
    else:
        slope *= abs(logistic(value(logits[r], x))-logistic(value(logits[s], x)))
    assert slope.l > 0
    total += slope
    print(f"{('price','logit')[family]:<7} {x.l/S:14.9f}    {u+1}{w+1}       "
          f"{label(orders[0])}   {label(orders[1])}       {slope.l/S:.12g}")
    perm[u], perm[w] = perm[w], perm[u]

assert count[0] == count[1] == [3, 1, 2, 3, 1, 2]


def atan(x):
    # Alternating Taylor series at 0 < x < 1.
    assert 0 < x < 1
    z = sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(40))
    return z, z+x**81/81


# Machin's formula.
al, ah = atan(Fraction(1, 5))
bl, bh = atan(Fraction(1, 239))
pilo, pihi = 16*al-4*bh, 16*ah-4*bl
low = (pilo**2/8-1)*total.l/S
high = (pihi**2/8-1)*total.h/S
print('sum of slopes', total.l/S, total.h/S)
print('speed lower coefficient', float(low), float(high))
assert Fraction('0.0262143474690038') < low <= high < Fraction('0.0262143474690039')
print('Certified 0.0262143474690038 < coefficient < 0.0262143474690039')
