"""Exact first-relaxation search for rank 14/15 loop-completed trees."""
from fractions import Fraction as F
from collections import Counter
from functools import lru_cache

D = 6
P, H = "P", "H"

def close(v):
    return 0 if isinstance(v, str) else int(v > 0) - int(v < 0)

def plus(a, b):
    return P if P in (a, b) else H if H in (a, b) else a + b

def prune(states):
    best = {}
    for r, q, s in states:
        if q <= D:
            best[r, q] = max(s, best.get((r, q), -10**6))
    return [
        (r, q, s) for (r, q), s in best.items()
        if isinstance(r, str)
        or not any(p == q and not isinstance(v, str) and v > r and t >= s
                   for (v, p), t in best.items())
    ]

def calc(children=(), loop=False):
    states = [(F(3 if loop else 1) + 2*k, k, -k) for k in range(D+1)]
    if loop:
        states.append((P, 1, 0))
    for child in children:
        out = []
        for r, q, s in states:
            for v, p, t in child:
                if q+p > D:
                    continue
                c = close(v)
                delta = F(0) if isinstance(v, str) else -1/v if v else H
                out.append((plus(r, delta), q+p, s+t+c))
                out.append((plus(r, v), q+p+1, s+t))
                out.append((r, q+p+1, s+t+c-1))
        states = prune(out)
    return states

L = calc(loop=True)

@lru_cache(None)
def shapes(n):
    if n == 1:
        return ((),)
    out = [(u,) for u in shapes(n-1)]
    for j in range(1, (n-1)//2+1):
        k = n-1-j
        out.extend((u, v) for u in shapes(j) for v in shapes(k)
                   if j < k or u <= v)
    return tuple(out)

@lru_cache(None)
def subtree(u):
    return calc(tuple(subtree(v) for v in u) + (L,)*(2-len(u)))

expected = {12: {18:273, 19:172, 20:6}, 13: {19:242, 20:675, 21:66}}
for n in (12, 13):
    z = Counter(
        max(s+close(r) for r, q, s in calc((subtree(u), L, L)))
        for u in shapes(n-1)
    )
    assert z == expected[n], (n, z)
    print(n, sorted(z.items()))
