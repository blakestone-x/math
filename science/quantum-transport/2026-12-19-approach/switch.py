"""Verify a change of the optimizing cut using exact tangent bounds.

Python 3.11+, assertions enabled. The sibling four.py verifies the unit
calculation on import and provides the outward integer interval arithmetic.
switch-data.txt contains untrusted centers for three-point tangent checks.
"""
from itertools import combinations
from pathlib import Path
from four import I, SCALE, display, exp, sqrt, v, val

assert __debug__


def objective(x, y, l, m, c01, c02, c12, sign):
    D = val(max(l, m))
    factors = (sqrt(D/l/c01), sqrt(D/m/c02), sqrt((D/l+D/m)/c12))
    f = fx = fy = val(0)
    for q, a, k in zip((l+x, m-x, x), (1, -1, 1), factors):
        z = a*sign
        u = z*y/q
        E = exp(u/2)
        pos, neg = E*(1+3/v), (1-3/v)/E
        H, Hp = (pos+neg)/2, (pos-neg)/4
        f = f+k*q*q*H
        fx = fx+k*a*(2*q*H-z*y*Hp)
        fy = fy+k*z*q*Hp
    root = sqrt(y)
    return f/root, fx/root, (fy-f/(2*y))/root


def enclosure(key, sign, strip, center):
    l, m = key[:2]
    left, right = (None, -l, 0, m, None)[strip:strip+2]
    x, y = center
    eps = val('1e-32')
    grad, lower = [], []
    for i, j in ((1, 0), (0, 1), (-1, -1)):
        a, b = x+i*eps, y+j*eps
        assert left is None or a.lo > left*SCALE
        assert right is None or a.hi < right*SCALE
        assert b.lo > 0
        f, fx, fy = objective(a, b, *key, sign)
        grad.append((fx, fy))
        lower.append((f-a*fx-b*fy).lo)
    for (p, q), (r, s) in zip(grad, grad[1:]+grad[:1]):
        assert (p*s-q*r).lo > 0
    return I(min(lower), objective(x, y, *key, sign)[0].hi)


def group(R, S):
    a, b, c = R
    l, m = (sum(min(n, o) for o in S) for n in (b, c))
    key = (l, m, min(a, b), min(a, c), min(b, c))
    if key not in cache:
        values = [enclosure(key, s, i, centers.pop((*key, s, i)))
                  for s in (1, -1) for i in range(4)]
        out = I(min(r.lo for r in values), min(r.hi for r in values))
        display('D'+str(key), out, 20)
        cache[key] = out
    return key


centers, cache = {}, {}
for line in Path(__file__).with_name('switch-data.txt').read_text().splitlines():
    *params, x, y = line.split()
    idx = tuple(map(int, params))
    assert idx not in centers
    centers[idx] = val(x), val(y)

probes = (3, 4, 9, 12)
cuts = {}
for b, c in combinations(probes, 2):
    R = (5, b, c)
    S = (6,)+tuple(n for n in probes if n != b and n != c)
    score = sum(min(i, j) for i in R for j in S)
    assert score <= 42
    if score == 42:
        cuts[(b, c)] = group(R, S), group(S, R)
assert not centers and set(cuts) == {(3, 9), (3, 12), (4, 9), (4, 12)}
assert all(cuts[b, 9] == cuts[b, 12] for b in (3, 4))

H3, C3 = map(cache.get, cuts[3, 9])
H4, C4 = map(cache.get, cuts[4, 9])
assert H3.lo > H4.hi and C4.lo > C3.hi
ratio = (H3-H4)/(C4-C3)
assert ratio.lo > SCALE
display('switch in sqrt(T_H/T_C)', ratio, 18)
display('switch in T_H/T_C', ratio*ratio, 18)
