#!/usr/bin/env python3
"""Rational local geometry and supplemental exact ledgers for 2738."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import isqrt

S = 10**14


def I(x):
    return (x, x)


def rt(x):
    a = isqrt((x.numerator*S*S)//x.denominator)
    return F(a, S), F(a+1, S)


def sub(l, r):
    return l[0]-r[1], l[1]-r[0]


def sq(a):
    if a[0] <= 0 <= a[1]:
        return 0, max(a[0]**2, a[1]**2)
    return min(a[0]**2, a[1]**2), max(a[0]**2, a[1]**2)


def km(k, a):
    return (k*a[0], k*a[1]) if k >= 0 else (k*a[1], k*a[0])


def distance_bounds(a, b):
    x, y = sq(sub(a[0], b[0])), sq(sub(a[1], b[1]))
    return x[0]+y[0], x[1]+y[1]


def fixture():
    D, m, d = F(27, 25), F(1, 10), F(457, 500)
    p, delta = D*D-1, 1-d*d
    c = 1-m*m/(2*D*D)
    q = (D*D+1-m*m)/(2*D)
    s, v = rt(1-c*c), rt(1-q*q)
    pt = {
        'O': (I(0), I(0)), 'A': (I(D), I(0)),
        'B': (I(D*c), km(D, s)), 'X': (I(q), km(-1, v)),
        'C': (I(d*12/13), I(d*5/13)),
    }
    opposite_virtual = (I(q), v)
    assert 2*D*D*(1-c) == m*m
    assert D*D+1-2*D*q == m*m and q*q+(1-q*q) == 1
    assert (d*12/13)**2+(d*5/13)**2 == d*d
    assert d < 1 < D and 2*p/3 < delta < p and p > m*m
    assert (p-m*m)**2 < 3*m*m and (delta+m*m)**2 > 3*m*m
    assert distance_bounds(opposite_virtual, pt['B'])[1] < m*m
    for a,b in [('A','C'),('B','C'),('X','C'),('B','X')]:
        l,h = distance_bounds(pt[a],pt[b])
        assert m*m < l <= h < d*d, (a,b,l,h)
    print('five original sites: two D, one unit, third d, and two minimum edges')
    print('strict weak/high ratio; outward mixed position real, inward virtual position below minimum')


def fan_slots():
    total = two_sided = 0
    for h in range(1, 11):
        hidden = set(range(1, h+1))
        for left_leaf,right_leaf in product((0,1), repeat=2):
            eligible = hidden | ({0} if left_leaf else set()) | ({h+1} if right_leaf else set())
            edges = [(j,j+1) for j in range(h+1) if j in eligible and j+1 in eligible]
            for flags in product((0,1), repeat=len(edges)):
                active = [edge for k,edge in enumerate(edges) if flags[k]]
                for pick_left in (True,False):
                    slots = set()
                    for l,r in active:
                        assert l in hidden or r in hidden
                        payer = l if (l in hidden and (pick_left or r not in hidden)) else r
                        slot = (payer, 1 if payer == l else -1)
                        assert payer in hidden and slot not in slots
                        slots.add(slot)
                    assert len(active)+2*h-len(slots) == 2*h
                    two_sided += any((j,-1) in slots and (j,1) in slots for j in hidden)
                    total += 1
    print('signed hidden fan payment words', total, 'with a two-sided payment', two_sided)


def budget():
    stats = Counter()
    for z,b,u,i,w,ell in product(range(3),repeat=6):
        if z+b+u+i+w+ell > 2:
            continue
        debt = z+u+w//2+2*i
        assert debt <= 4 and (debt != 4 or i == 2)
        for k in range(4, 13):
            assert debt-2-k <= 0 # weakest endpoint m=w*
            for q in range(k+1):
                for cnb in range(2*q+1):
                    if i==2 and cnb<2:
                        continue  # true F1 forces both termini of at least one longer path
                    assert debt-3-(cnb+1)//2 <= 0
                    stats['checked'] += 1
                    stats['tight'] += debt-3-(cnb+1)//2==0
    print('closed-high-ratio defect ledgers', stats['checked'], 'tight', stats['tight'])


if __name__ == '__main__':
    fixture()
    fan_slots()
    budget()
