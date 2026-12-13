"""Exact signed-shell census for the three-singleton exclusion in R^9."""
from functools import lru_cache
from itertools import combinations, permutations, product
from math import isqrt


@lru_cache(None)
def shell(n):
    if n < 0:
        return frozenset()
    out = set()
    for i in range(isqrt(n // 3) + 1):
        rem = n - i * i
        for j in range(i, isqrt(rem // 2) + 1):
            k = isqrt(rem - j * j)
            if k * k == rem - j * j:
                for u in permutations((i, j, k)):
                    for eps in product((-1, 1), repeat=3):
                        out.add(tuple(a * b for a, b in zip(u, eps)))
    return frozenset(out)


def dot(p, q):
    return sum(a * b for a, b in zip(p, q))


def neg(p):
    return tuple(-a for a in p)


@lru_cache(None)
def transverse(p, n):
    return frozenset(q for q in shell(n) if dot(p, q) == 0)


def shifts(s, t):
    return [(p, v) for p in sorted(shell(s))
            for v in sorted(transverse(p, t - s))]


T = (32, 33, 441, 2466, 2467)
sizes = [len(shell(n)) for n in T]
assert sizes == [12, 48, 270, 720, 168]
print("shells", T, "sizes", sizes)

links = {}
for s, t in combinations(T, 2):
    links[s, t] = shifts(s, t)
    print("signed transverse shifts", s, t, len(links[s, t]))
assert {key for key, pairs in links.items() if not pairs} == {
    (32, 2467), (33, 441), (33, 2467)}

rows = {
    (32, 33, 441): (441, 2467, 2466),
    (32, 33, 2466): (2466, 2467, 441),
    (32, 33, 2467): (32, 441, 2466),
    (32, 441, 2466): (32, 33, 2467),
    (32, 441, 2467): (32, 33, 2466),
    (32, 2466, 2467): (32, 33, 441),
}
assert set(rows) == {C for C in combinations(T, 3) if 32 in C}
for C, (s, t, m) in sorted(rows.items()):
    assert {t, m} == set(T) - set(C)
    assert [a for a in C if links.get((a, t))] == [s]
    shifts_m = [m] + [m - a for a in C] + [m - t]
    assert len(set(shifts_m)) == 5 and 0 not in shifts_m
    print("triple", C, "s,t,m", (s, t, m), "scalar shells", shifts_m)

for s, t in sorted({(s, t) for s, t, m in rows.values()}):
    pairs = links[s, t]
    count = 0
    for p, v in pairs:
        centers = transverse(v, s)
        assert p in centers
        if t - s == 1:
            assert transverse(p, 1) == {v, neg(v)}
        else:
            assert (s, t) in {(32, 441), (441, 2467)}
            assert centers == {p, neg(p)}
        for b in centers:
            for w in transverse(p, t - s):
                assert dot(w, b) == 0
            count += 1
    assert (len(pairs), count) == {
        (32, 33): (24, 96), (32, 441): (48, 96),
        (441, 2467): (144, 288), (2466, 2467): (48, 384),
    }[s, t]
    print("axis test", s, t, "signed (p,v)", len(pairs),
          "signed (p,v,b)", count)

print("All integer checks passed.")
