#!/usr/bin/env python3
"""Exact scalar comparisons in the six-endpoint path argument.

Run: python3 -B verify.py | diff -u replay.txt -
Only monotone algebraic comparisons and alternating Taylor bounds are used.
The geometric proof is in theorem.md.
"""
from fractions import Fraction as F

def sin_lower(x):
    assert 0 <= x <= 1
    return x - x**3 / 6

def cos_lower(x):
    assert 0 <= x <= 1
    return 1 - x**2 / 2 + x**4 / 24 - x**6 / 720

def angle_cutoff(D, a, b, use_sigma):
    # On [0,1], a lower bound for the cosine gives a lower bound
    # for arccos of any strictly smaller argument.
    assert cos_lower(a) > (1+1/D)/2
    assert cos_lower(b) > (3-D*D)/(2*D)
    assert 4*a + 2*b + (D-1 if use_sigma else 0) > F(22,7)

def check():
    angle_cutoff(F('1.18'), F('.39'), F('.82'), False)
    angle_cutoff(F('1.154'), F('.367'), F('.762'), True)
    D, m, p = F('1.154'), F('.175'), F(1,3)
    assert D**2-1 < p < m*m + F('1.732')*m
    assert F('1.732')**2 < 3
    assert (F('1.18') + 3*F('.18'))**2 < 3
    assert 5*F('.18') < 1
    assert (1-F('1.732')/2) < F('.08')*F('1.732')
    # For side-neighbor bound use w/m < 1.155,
    # 4 sin^2(15 degrees) = 2 - sqrt(3).
    assert 3*F('1.155')**2 > 4
    assert F('.155')**2+F('1.155')**2*(2-F('1.732')) < 1
    print("angle, normal and short-level margins: pass")

    assert 2*F('.70')**2 < 1
    for r, s, new_r in (('.70','.455','.89'),('.89','.39','.92')):
        r, s, new_r = map(F, (r, s, new_r))
        assert (1/(2*r)+p)**2 < 4*s**2*(1+p)
        assert s**2 + new_r**2 < 1
    r, s, a = F('.92'), F('.39'), F('.544')
    assert 2*r*a > 1
    assert sin_lower(F('.28')) > a/2
    assert sin_lower(F('.41')) > s
    assert cos_lower(F('.97')) > F('.53')
    assert F('.53')**2 * (4-a*a) > 1
    c = F('.58')
    assert 1-2*F('.53')*s > c
    assert F('.53')*(1+2*s) < 1
    assert 4*c*r*r > 1
    assert ((1-m*m)/D)**2 > F(2,3)
    assert m/(2*r) < F('.10') < c
    print("two-turn palette margins: pass")

if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Enable assertions.")
    check()
