"""Finite combinatorics and scalar certificates for the n=20 path theorem."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations
from math import isqrt

if not __debug__:
    raise RuntimeError("This checker requires assertions.")


def crosses(order, e, f):
    i, j = sorted(order.index(x) for x in e)
    return sum(i < order.index(y) < j for y in f) == 1


assert 5 + 9 * 21 > 190
edges = [(k, k + 1) for k in range(1, 6)]
orders = []
for rest in permutations(range(2, 7)):
    order = (1,) + rest
    if all(crosses(order, e, f) for e, f in combinations(edges, 2)
           if set(e).isdisjoint(f)):
        orders.append(order)
        possible = [e for e in combinations(range(1, 7), 2) if e not in edges
                    and (e[1] - e[0] == 3 or all(crosses(order, e, f)
                         for f in edges if set(e).isdisjoint(f)))]
        assert possible == [(1, 4), (1, 5), (2, 5), (2, 6), (3, 6)]
assert orders == [(1, 3, 5, 2, 4, 6), (1, 6, 4, 2, 5, 3)]
print("Cyclic orders:", len(orders), "active unit pairs at most:", len(possible))


def left_or_between(a, b, c):
    x, y = b[0] - a[0], b[1] - a[1]
    u, v = c[0] - a[0], c[1] - a[1]
    det = x * v - y * u
    return det > 0 or (det == 0 and 0 <= x*u + y*v <= x*x + y*y)


def hull_size(W):
    return sum(all(left_or_between(a, b, c) for c in W)
               for a, b in permutations(W, 2))


H = {(a, b) for a in range(-2, 3) for b in range(-2, 3)
     if a*a + a*b + b*b in (0, 1, 3)}
E1 = H | {(-2, 0), (-2, 2), (0, -2)}
E2 = H | {(-2, 0), (0, 2), (2, -2)}
P = (H - {(-1, -1), (-2, 1)}) | {(2, 0), (0, 2), (-2, 2), (2, 1)}
rows = 0
for parent, maximum in zip((E1, E2, P), (8, 9, 6)):
    hist = Counter(hull_size(W) for W in combinations(sorted(parent), 14))
    assert min(hist) >= 3 and max(hist) == maximum
    rows += sum(hist.values())
    print("Strict hull histogram:", sorted(hist.items()))
assert rows == 255 and 5 + 9 + 6 < 21 and 5 + 2 * 6 < 21


def cos_lo(t):
    assert 0 <= t <= 1
    return 1 - t*t/2 + t**4/24 - t**6/720


def sin_lo(t):
    assert 0 <= t <= 1
    return t - t**3/6


for d, t, g, use_debit in [('1.172', '.3854', '.8039', False),
                            ('1.169', '.3825', '.7972', True)]:
    d, t, g = map(F, (d, t, g))
    assert cos_lo(t) > (1 + 1/d)/2
    assert cos_lo(g) > (3 - d*d)/(2*d)
    assert 4*t + 2*g + use_debit * (d*d - 1)**2/(4*d**3) > F(22, 7)
assert F('1.732')**2 < 3
assert 2*F('.172') < F('1.732')*F('.199')
assert F('1.172') + 2*F('.199') < F('1.732')
assert F('1.172') + 3*F('.172') == F('1.688') < F('1.732')
assert 5*F('.172') < 1
assert 3*14 - 3 - 11 + 12 < 42
for i in range(1, 4):
    b = 14 - i
    assert b // 2 <= 6
    if i < 3:
        assert b + 3*i + i*(i-1)//2 <= 19
    else:
        assert b < 12
        for e in range(4):
            assert b-1 + 9 + e - max(0, e-1) <= 20
assert 6 + 12 + 3 == 21
print("Short-level counts and diameter bounds: pass")


def floor_sqrt(q):
    y = F(isqrt(int(q * 10**16)), 10**8)
    assert y*y <= q < (y + F(1, 10**8))**2
    return y


m0 = F('.1742')
D = F('1.169')
assert 1 + m0*m0 + F('1.732')*m0 > F('1.154')**2
assert 2*sin_lo(F(333, 106*36)) > m0
checks = 0
for j in range(11540, 11690):
    d, upper = F(j, 10000), F(j+1, 10000)
    R = (1 + floor_sqrt(1 - ((3-d*d)/(2*d))**2))/2
    A = R + (1 - 1/d**2)/4
    B = 2*((upper**2 - 1 + m0**2)/(2*upper*m0))**2 - 1
    assert A*A < R and A > B
    assert (A-B)**2 - (1-R)*(1-A*A/R) > F(1, 5000)
    checks += 1
assert checks == 150
print("Minimum guard: 150 intervals, squared slack > 1/5000; chord guard: pass")

p = F('.367')
assert D**2 - 1 < p and 2*F('.70')**2 < 1
r = F('.70')
for s, r1 in [('.464', '.885'), ('.400', '.916'),
              ('.392', '.919'), ('.390', '.920')]:
    s, r1 = F(s), F(r1)
    assert (1/(2*r)+p)**2 < 4*s*s*(1+p)
    assert r1*r1+s*s < 1
    r = r1
a, q, c = F('.544'), F('.53'), F('.58')
assert 1/(2*r) < a < 2*sin_lo(F('.28'))
assert s < sin_lo(F('.41'))
assert 1 < q*q*(4-a*a) and c < 1 - 2*q*s
assert q*(1 + 2*s) < 1 < 4*c*r*r
assert cos_lo(F('.97')) > q
assert F('.56') + 2*F('.41') < F(333, 106)
assert (D*D-1)*(1+2/D) < 1
assert (1-m0*m0)**2/D**2 > (D*D-1)*(1+1/D)
assert m0/(2*r) < F('.10') < c
print("Eight-length comparison guards: pass")
