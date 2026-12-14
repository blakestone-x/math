"""Supplementary exact layout checks: no realizability or geometry inference."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

assert __debug__, "Run with assertions enabled."
assert F(7, 18)**2 < F(23, 144)
assert 2 * F(6, 5)**2 < 3
assert 1 / F(6, 5) > F(9, 10)**2
assert 1 + F(81, 100) * F(1, 5) < F(117, 100)
assert F(117, 100)**2 - F(9, 10)**2 < 1
assert F(6, 5) * F(117, 100) < 2 * F(9, 10) * F(4, 5)
assert F(122, 100)**2 < F(3, 2)
assert (F(97, 50) - F(6, 5))**2 < F(14, 25)
assert F(11, 5) / F(97, 50) < F(114, 100)
assert F(3, 4) < F(87, 100)**2

ACTIVE = set("1234567")
BASE = ["12", "23", "34", "45", "67", "14", "25"]


def pair(x, y):
    return frozenset((x, y))


def stairs(word, l, r, letters):
    G, H = [l + "0"], [r + "0"]
    cuts = [(G[0], H[0])]
    for s in word:
        if s == "L":
            G.append(l + str(len(G)))
        else:
            H.append(r + str(len(H)))
        cuts.append((G[-1], H[-1]))
    B, C, W, T = letters
    arms = [(B, H[0]), (C, H[-1]), (W, G[0]), (T, G[-1])]
    opposed = {pair(x, y) for x in [B, *G, C] for y in [W, *H, T]}
    return G, H, cuts, arms, opposed


def flanks(order, high):
    adj = {v: set() for v in order}
    for x, y in high:
        adj[x].add(y)
        adj[y].add(x)
    fl = {}
    for j, z in enumerate(order):
        rest = order[j+1:] + order[:j]
        code = [i for i, x in enumerate(rest) if x in adj[z]]
        assert code == list(range(code[0], code[-1] + 1))
        assert 0 < code[0] <= code[-1] < len(rest)-1
        fl[z] = {rest[code[0]-1], rest[code[-1]+1]}
    return {pair(x, y) for x in fl for y in fl[x] if x in fl[y]}


totals, maximum = Counter(), Counter()
for k in range(12):
    for w in product("LR", repeat=k):
        for j in range(k+1):
            X, Y, c, a, J = stairs(w[:j], "X", "Y", "5647")
            Z, T, d, b, K = stairs(w[j:], "Z", "T", "6271")
            hull = ["1", "3", "5", *X, "6", *Z, "2", "4", *Y, "7", *T]
            assert J & K == {pair("6", "7")}
            F0 = flanks(hull, [*BASE, *c, *d, *a, *b])
            external = {pair(Y[0], "3"), pair(X[0], "2"),
                        pair(Z[-1], "3"), pair(T[-1], "4"),
                        pair(X[-1], T[0]), pair(Y[-1], Z[0])}
            assert F0 - (J | K) == external
            assert len(external) == 6
            route = [("5", "3"), ("4", "2"), ("1", "3"), ("2", "4"),
                     ("6", X[-1]), ("7", T[0]), ("6", Z[0]), ("7", Y[-1])]
            assert len(set(route)) == 8
            nbrs = {z: {hull[i-1], hull[(i+1) % len(hull)]}
                    for i, z in enumerate(hull)}
            assert all(v in nbrs[u] for u, v in route)
            for R, cuts, legs in [(J, c, ("57", "64")), (K, d, ("61", "27"))]:
                inner = F0 & R
                e2 = sum(not (p & ACTIVE) for p in inner)
                e1 = sum(len(p & ACTIVE) == 1 for p in inner)
                e0 = sum(p <= ACTIVE for p in inner)
                if len(cuts) == 1:
                    assert e2 == e1 == 0 and inner <= {pair(*p) for p in legs}
                    assert len(inner) <= 2
                else:
                    assert e2 <= len(cuts)-2 and e1 <= 2 and e0 == 0
                    assert len(inner) <= len(cuts)
            totals[k] += 1
            maximum[k] = max(maximum[k], len(F0))
    assert totals[k] == (k+1)*2**k

# Per-block capacity bounds with arbitrarily many extra unused singles.
for s0 in range(18):
    for a0, b0 in product(range(3), range(5)):
        if 2*a0+b0 <= 4 and b0 <= 2*s0:
            assert a0+b0 <= 2+s0
    for a0, b0 in product(range(2), range(3)):
        if a0+b0 <= 2 and b0 <= 2*s0:
            assert a0+b0 <= 1+s0

print("Exact scalar margins: PASS")
print("Cut-word split counts:", list(totals.values()), "total", sum(totals.values()))
print("Maximum raw mutual HH flanks:", list(maximum.values()))
print("Six external pairs and eight distinct slots in every row; internal bounds PASS.")
