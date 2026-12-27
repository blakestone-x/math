"""Exact finite identities for carriers.md. Python 3.10+, no packages.

These tests exercise the eliminations and exceptional cases. They do not prove
irreducibility, exclude analytic additive coordinates or test the asymptotic.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product


def sq(x):
    return x[0]**2+x[1]**2


def sub(x, y):
    return x[0]-y[0], x[1]-y[1]


def dot(x, y):
    return x[0]*y[0]+x[1]*y[1]


def unit(t):
    t = Q(t)
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)


def point(c, d, a):
    return c[0]+d[0]*a, c[1]+d[1]*a


def line_data(x, b, db, c, dc):
    p = dot(sub(x, b), db)
    q = dot(sub(x, c), dc)
    h = sq(sub(x, c))-q*q-sq(sub(x, b))+p*p
    return p, q, h


def line_elimination():
    total, nonzero_h, full = 0, 0, 0
    for b, c, db, dc in product([(0, 3), (0, 0)], [(2, 1), (0, -3)],
                                 [unit(0), unit(Q(1, 2))],
                                 [unit(0), unit(Q(-1, 2))]):
        for u, uu, w, ww in product(range(-2, 3), repeat=4):
            if u == uu:
                continue
            x, xx = (u, 0), (uu, 0)
            p, q, h = line_data(x, b, db, c, dc)
            pp, qq, hh = line_data(xx, b, db, c, dc)
            v = ((w-q)**2-(ww-qq)**2 + pp*pp-p*p + h-hh)/(2*(pp-p))
            y, z, zz = point(b, db, v), point(c, dc, w), point(c, dc, ww)
            f = sq(sub(x, y))-sq(sub(x, z))
            ff = sq(sub(xx, y))-sq(sub(xx, zz))
            assert f == ff == (v-p)**2-(w-q)**2-h
            total += 1
            nonzero_h += int(h != 0 and hh != 0)
            full += int(f == 0)
    assert nonzero_h and full
    print("Line elimination, nonexceptional tests, equalities:", total, nonzero_h, full)


def circle_elimination():
    total, full, tangent = 0, 0, 0
    dirs = [unit(Q(i, 2)) for i in range(-4, 5)]+[(-1, 0)]
    # The equations before division by ||x-b|| are rational.
    for a, b, c, radius, r, s in [
        ((0, 0), (0, 0), (0, 0), 5, 4, 2),
        ((0, 0), (0, 0), (1, 0), 1, 1, 1),
        ((0, 0), (0, 0), (2, 0), 1, 1, 1),
        ((1, 0), (3, 2), (2, 1), 5, 2, 3),
        ((0, 0), (2, 0), (-2, 0), 2, 2, 2),
    ]:
        def data(x, wd):
            h = sub(x, b)
            z = point(c, wd, s)
            ell = Q(sq(h)+r*r-sq(sub(x, z)), 2*r)
            return h, ell

        for d, dd in product(dirs, repeat=2):
            x, xx = point(a, d, radius), point(a, dd, radius)
            h, hh = sub(x, b), sub(xx, b)
            det = h[0]*hh[1]-h[1]*hh[0]
            if not det or x == c or xx == c:
                continue
            for wd, wwd in product(dirs, repeat=2):
                _, ell = data(x, wd)
                _, ell2 = data(xx, wwd)
                q = ((hh[1]*ell-h[1]*ell2)/det, (h[0]*ell2-hh[0]*ell)/det)
                assert dot(q, h) == ell and dot(q, hh) == ell2
                f = sq(hh)*ell**2-2*dot(h, hh)*ell*ell2+sq(h)*ell2**2-det**2
                assert f == (sq(q)-1)*det**2
                total += 1
                if not f:
                    y, z, zz = point(b, q, r), point(c, wd, s), point(c, wwd, s)
                    assert sq(sub(x, y)) == sq(sub(x, z))
                    assert sq(sub(xx, y)) == sq(sub(xx, zz))
                    full += 1
                    tangent += int(ell**2 == sq(h))
    assert full and tangent
    print("Circle elimination, equalities, tangent instances:", total, full, tangent)


def retained_counts():
    dirs = [unit(i) for i in range(-7, 8)]+[(-1, 0)]
    circles = [((0, 0), 1), ((0, 0), 2), ((1, 0), 1), ((1, 1), 1)]
    assignment = {point(c, d, r): c for c, r in circles for d in dirs}
    n, total, count = len(assignment), 0, 0
    for x in assignment:
        entries = Counter((c, sq(sub(x, y))) for y, c in assignment.items()
                          if x != y and x != c)
        assert max(entries.values()) <= 2
        total += sum(entries.values())
        count += int(x in assignment.values())
    assert count > 0 and n*n-2*n <= total < n*(n-1)
    print("Mixed circle points, centers among pins, retained pairs:", n, count, total)
    assert Q(12, 7)+Q(2, 9)*Q(9, 7) == 2
    assert Q(7, 18)*Q(9, 7) == Q(1, 2)


if __name__ == "__main__":
    line_elimination()
    circle_elimination()
    retained_counts()
