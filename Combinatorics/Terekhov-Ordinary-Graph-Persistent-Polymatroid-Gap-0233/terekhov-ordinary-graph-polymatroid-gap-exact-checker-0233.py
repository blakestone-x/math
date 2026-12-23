#!/usr/bin/env python3
"""Exact 25-inequality polymatroid certificate and eight-edge seed replay."""
from itertools import combinations, permutations
from functools import lru_cache
from collections import Counter
n = 7
edges = list(combinations(range(n), 2))
edge_bit = {e: 1 << i for i, e in enumerate(edges)}
full = (1 << len(edges)) - 1
H = 478
seed = 2271
perms = list(permutations(range(n)))
images = [[edge_bit[tuple(sorted((p[u], p[v])))] for u, v in edges]
          for p in perms]
def image(mask, mapping):
    out = 0
    while mask:
        e = mask & -mask
        out |= mapping[e.bit_length()-1]
        mask ^= e
    return out
copies = sorted({image(H, mapping) for mapping in images})
@lru_cache(None)
def closure(mask):
    while True:
        new = mask
        for h in copies:
            d = h & ~mask
            if d and not d & (d-1):
                new |= d
        if new == mask:
            return mask
        mask = new
@lru_cache(None)
def key(mask):
    c = closure(mask)
    return min(image(c, mapping) for mapping in images)
assert H.bit_count() == 7 and seed.bit_count() == 8
assert closure(seed) == full
# (positive multiplier, base mask, first edge bit, second edge bit).
# f=0: rho(A+e)-rho(A)<=1.
# f!=0: rho(A+e+f)+rho(A)-rho(A+e)-rho(A+f)<=0.
rows = [
(22,0,1,0),(13,0,1,2),(4,1,2,32768),(13,3,32768,0),
(4,3,128,2048),(4,68,8,32768),(4,69,8,16),(4,69,2048,4096),
(9,76,1,0),(1,77,128,0),(8,92,128,0),(4,92,32,32768),
(4,92,32,131072),(4,93,2048,0),(6,124,128,4096),
(2,124,32768,65536),(4,202,16,512),(1,203,1048576,0),
(4,206,16,0),(6,250,4,2048),(6,250,4,32768),(4,2248,512,0),
(6,2297,2,4),(4,2353,8,512),(3,2857,16,1024)]
coeff = Counter()
rhs = 0
for w, A, e, f in rows:
    assert w > 0 and 0 <= A <= full and e > 0 and e & (e-1) == 0
    assert e <= full and A & e == 0
    if f:
        assert f <= full and f & (f-1) == 0 and not (A & f) and e != f
        ts = [(A,1),(A|e|f,1),(A|e,-1),(A|f,-1)]
    else:
        ts = [(A|e,1),(A,-1)]
        rhs += w
    for mask, c in ts:
        coeff[key(mask)] += w*c
assert {m:c for m,c in coeff.items() if c} == {0:-9, full:9}
assert rhs == 66
print('EXACT GRAPH GAP CERTIFICATE PASS: 9 rho(K7)<=66, eight-edge seed fills K7.')
