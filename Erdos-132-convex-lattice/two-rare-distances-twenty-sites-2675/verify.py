"""Independent small-integer checks of the synthesis, not the imported geometry."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

N = 20
assert 2 + 9 * (N + 1) > comb(N, 2)
assert F(4, 3) < F(116, 100) ** 2

# Every abstract ledger row including nongeometric parameter choices.
def row(h, beta, e, weak, r):
    f = h - beta
    if h == 1:
        return "2563"
    if h == 2:
        return ("2564(i)", "2570", "2572")[r]
    if f == 0:
        return "2564(ii)"
    if beta == e:
        return "2183" if h == 3 else "2086"
    if not weak:
        return "strict"
    if not r:
        return "2569"
    if beta == 1:
        assert f >= 2
        return "2574" if f == 2 else "2578"
    if (beta >= 2 and f >= 2) or (beta >= 3 and f == 1):
        return "2581"
    assert (beta, f) == (2, 1)
    return "weak-last"

counts = Counter(
    row(h, beta, e, weak, r)
    for h in range(1, 1 + N // 2)
    for beta in range(h + 1)
    for e in range(beta + 1)
    for weak in (False, True)
    for r in range(h + 1)
)
assert len(counts) == 13
print("abstract branches:", " ".join(k + "=" + str(v) for k, v in sorted(counts.items())))

# Maximum edges minus vertex cover among graphs on i <= 4 without K4.
def ell(i):
    pairs = list(combinations(range(i), 2))
    ans = 0
    for mask in range(1 << len(pairs)):
        edges = [(x, y) for k, (x, y) in enumerate(pairs) if (mask >> k) & 1]
        if len(edges) == 6:
            continue
        tau = min(sum(v) for v in product((0, 1), repeat=i)
                  if all(v[x] or v[y] for x, y in edges))
        ans = max(ans, len(edges) - tau)
    return ans

excess = list(map(ell, range(5)))
assert excess == [0, 0, 0, 1, 3]
print("maximum internal excess:", excess)

# Overcount strict profiles: take g=r, drop missing-arm, switch and leg
# debits. Do not assume a geometric realization or use (5) as a filter.
survivors = []
for h in range(3, 11):
    for beta in range(1, h + 1):
        for e in range(beta):        # a nonstar is present
            base = 2 * h + 2 * beta - e
            for a in range(max(base, 9), N + 1):
                for u in range(a - base + 1):
                    for i in range(N - a + 1):
                        b = N - a - i
                        for r in range(h + 1):
                            for c in (range(2 * r, b + 1) if r else [0]):
                                for j in range(max(0, 1 + beta + u + i - r),
                                               1 + min(2 * (h - r), b - c)):
                                    assert 2 <= b <= 11 and i <= 4
                                    upper = (u + e) + (b - c - j) + (b - 1) + 3*i + excess[i]
                                    if upper > N:
                                        slack = j + r - (1 + beta + u + i)
                                        assert slack == 0
                                        survivors.append((h, beta, e, a, u, i, b, r, c, j))
assert survivors == [(3, 1, 0, 9, 0, 4, 7, 0, 0, 6)]
print("strict before seven-site obstruction (h,beta,e,a,u,i,b,r,c,j):", survivors)

# Three jumps, each touching a multiedge block. Entries give
# (kind, selections, missing legs or arms, score), excluding F2.
states = [("V", j, d, j - d) for j in range(3) for d in range(3) if (j, d) != (2, 0)]
states += [("C", 0, d, 1 - d) for d in range(5)]
accepted = []
for profile in product(states, repeat=3):
    if not any(v[0] == "C" for v in profile):
        continue
    score = sum(v[-1] for v in profile)
    if score < 3:
        continue
    assert score == 3
    assert all(v in {("V", 1, 0, 1), ("V", 2, 1, 1), ("C", 0, 0, 1)} for v in profile)
    accepted.append(profile)
assert len(accepted) == 3**3 - 2**3
print("weak saturated ordered score profiles:", len(accepted))

# Six-letter test: three doubles, at most two external terminal mates.
assert N - 6 - 3 - 2 >= 6
# Four nonsingleton shores and two paths of at least 4 and 2 edges.
assert 4 + 2 + 4 + 4 * 2 == 18
# Upper bound on cos(chi+psi) at p=1/8 via a lower radical bound.
p = F(1, 8)
assert 8 - p > F(14, 5) ** 2
assert (2 - p - p * F(14, 5)) / (2 * (1 + p)) < F(7, 10)
assert F(7, 10)**2 < F(1, 2)
print("auxiliary capacity, hull threshold and strict angular test: OK")
