"""Exact scalar and ledger checks for the strict P5 + P4 cut argument."""
from fractions import Fraction as F
from itertools import combinations

if not __debug__:
    raise RuntimeError("Assertions must be enabled")

D = F(11, 10)
alpha, beta = F(425, 1000), F(3, 10)
assert 1-alpha**2/2 > 1/D
assert 1-beta**2/2 > (1+1/D)/2
assert 6*alpha+2*beta > F(22, 7)  # > pi
W = F(116, 1000)
assert 4*(D-1)**2 < 3*W**2
assert 6*W < 1 and (1+W)**2 < 2
assert (D/(D-1))*(1-D*(D-1)/4) > 9
print("strict scalar margins: pass")

# The cover correction is maximized over all simple graphs on i sites.
def correction(i):
    V = set(range(i))
    E = list(combinations(V, 2))
    ans = 0
    for mask in range(1 << len(E)):
        G = [e for j, e in enumerate(E) if (mask >> j) & 1]
        tau = min(t for t in range(i+1) for cover in combinations(V, t)
                  if all(set(cover).intersection(e) for e in G))
        ans = max(ans, len(G)-tau)
    return ans

excess = [correction(i) for i in range(4)]
assert excess == [0, 0, 0, 1]
print("cover excess", excess)

rows = []
for r in [1, 2]:
    for c in range(2*r, 11):
        for i in range(11-c):
            b = 10-i
            unit = 7-2*r+4*r+c-r+2*(b-c)
            if unit < 20:
                continue
            assert i <= 3
            for k in range(1, b+1):
                for q in range(1+min(9, b-c)):
                    short = q+b-k+3*i+excess[i]
                    if short < 20:
                        continue
                    assert i == 3 and b == 7
                    if k == 1:  # even the full path has total length < 1
                        continue
                    rows.append((r, c, i, k, q, unit, short))
print("r c i k q unit minimum", rows)
assert rows == [(1, 2, 3, 2, 5, 20, 20)]

for split in range(1, 7):
    path_edges = [(j-1, j) for j in range(1, 7) if j != split]
    assert not any(all(not set(e) <= set(T) for e in path_edges)
                   for T in combinations(range(7), 5))
print("independent five-subsets of two paths on seven vertices: none")
