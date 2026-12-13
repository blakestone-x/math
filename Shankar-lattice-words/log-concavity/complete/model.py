"""Independent tests of (1), (2), (3), (4) and cut curvature for small rows."""
from collections import Counter
from functools import cache
from fractions import Fraction as F
from math import comb

if not __debug__:
    raise RuntimeError("Enable assertions")


def direct(k):
    @cache
    def visit(a, b, c, prev, blocked):
        if c == k:
            return Counter({0: 1})
        out = Counter()
        for i, ok in enumerate((a < k and not blocked, b < a, c < b), 1):
            if ok:
                child = visit(a+(i == 1), b+(i == 2), c+(i == 3), i,
                              blocked or (i == 2 and c > 0))
                for j, value in child.items():
                    out[j+(prev > i)] += value
        return out
    return visit(0, 0, 0, 0, False)


def choices(x, y, s):
    for a in range(x+1):
        for b in range(y+1):
            if 0 <= s-a-b <= x+1:
                yield a, b, comb(x, a)*comb(y, b)*comb(x+1, s-a-b)


def cut(k, x):
    y = k-x
    if not x*y:
        return [0]+[comb(k, j)*comb(k, j+1)//k for j in range(k)]+[0]
    U, D = k+x+1, k+y+1
    row, inv = [0], [0]
    for s in range(1, min(U, D)):
        mass = numerator = 0
        for H, ip, a in choices(x, y, s):
            for hp, I, b in choices(y, x, s):
                if H > I and hp > ip:
                    mass += a*b*(H-I)*(hp-ip)
                    numerator += a*b*(x-H)*(hp-ip)
        Xs = F(numerator, mass)
        row.append(mass//(x*y))
        inv.append(Xs)
        assert row[-1]*x*y == mass > 0
        if U >= D:
            rate = sum(F(x*(r-x)*s*(r-s), r*(r-1)) for r in (U, D))
            lower = (Xs-F((U-D)*x, D))*F(s, U)
            assert lower < 1 or lower*(lower-1) <= 2*rate/U
    row.append(0)
    degree = len(row)-3
    for s in range(1, len(row)-1):
        j = s-1
        assert (row[s]**2*j*(degree-j)
                >= row[s-1]*row[s+1]*(j+1)*(degree-j+1))
        assert row[s-1]*(U-s+1)*(D-s+1) >= row[s]*s*(s-2)
        if U >= D:
            assert row[s+1]*(s+1)**2 >= row[s]*(
                (U-s)*(D-s)-(U+D-2*s)-(U-D)*inv[s])
    return row


for k in range(1, 17):
    rows = [cut(k, x) for x in range(k+1)]
    assert rows == rows[::-1]
    Q = direct(k)
    for j in range(3*k//2+1):
        cost = comb(k, j+1)*comb(2*k-1, j)
        if j:
            cost -= comb(k, j+2)*comb(2*k-1, j-1)
        assert sum(r[j+1] for r in rows if len(r) > j+1) == Q[j]+cost
print('Direct words, sample counts, correction and cut bounds agree for k=1..16.')
