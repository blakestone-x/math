"""2283. Exact finite diagnostics. Run python3 -IB verify.py.

These checks supplement the proof. The geometric lemmas, including
the six-letter local obstruction from 1838, are inputs, not reproved
by the script.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations, product

assert __debug__
V = tuple(range(8))


def p(a, b):
    return (a, b) if a < b else (b, a)


def edges(text):
    return frozenset(p(int(a), int(b)) for a, b in text.split())


def meet(e, f):
    a, b = e
    c, d = f
    return bool(set(e) & set(f)) or a < c < b < d or c < a < d < b


def diagonal(e, f):
    a, b, c, d = sorted(e + f)
    return {(a, c), (b, d)}


D = edges("04 14 15 25 26 37")
M = edges("03 05 16 24 27 36 47")
S = edges("01 45 12 56")
# A jump records the starts of two oriented gaps. Gap 7 goes from 7 to 0.
J = ((2, 6), (3, 7))
legs = {J[0]: edges("27 36"), J[1]: edges("03 47")}
ends = {g: {g, (g+1) % 8} for g in V}


def check_geometry():
    assert (14*F(3, 25))**2 < 3 and (16*F(3, 28))**2 < 3
    assert 159*327 > 228**2
    assert 10*(1325-228) < 7*1568 and 2*7**2 < 10**2
    orders = set()
    for perm in permutations(V[1:]):
        order = (0,) + perm
        pairs = [p(order.index(a), order.index(b)) for a, b in D]
        if all(meet(e, f) for e, f in combinations(pairs, 2)):
            orders.add(order)
    swapped = (0, 1, 2, 7, 4, 5, 6, 3)
    assert orders == {s for t in (V, swapped) for s in (t, (0,) + t[:0:-1])}
    marks = {e for e in combinations(V, 2) if e not in D
             and all(meet(e, f) or diagonal(e, f) <= D for f in D)}
    assert marks == M
    gaps = {tuple(sorted(ends[g])) for g in V}
    assert not (gaps & (D | M))
    assert {e for e in gaps if any(all(p(v, x) in D for x in e)
                                   for v in V)} == S
    at = {g: F(2*g+1, 2) for g in V}
    choices = {(g, h) for g, h in combinations(V, 2)
               if all(meet((at[g], at[h]), d) for d in D)}
    assert choices == set(J)
    for jump in J:
        g, h = jump
        assert {m for m in M if not meet((at[g], at[h]), m)} == legs[jump]
        for x, y in ((g, h), (h, g)):
            assert {v for v in V if all(meet(p(at[x], v), d) for d in D)} == ends[y]
    print("active_orders", len(orders), "marks", len(marks), "jumps", sorted(choices))


def reading(word):
    seq = tuple(map(int, word))
    assert len(set(seq)) == 6
    assert sum((seq[(j+1) % 6] - seq[j]) % 8 for j in range(6)) in (8, 40)
    B, P, K, H, Q, R = seq
    assert {p(B, H), p(P, Q), p(K, R)} <= D
    occupied = frozenset((p(B, P), p(H, Q), p(P, K)))
    forbidden = frozenset((p(B, Q), p(P, H))) - D
    assert forbidden <= M
    return occupied, forbidden


def check_readings():
    penalties = {}
    words = ("012456", "456012", "210654", "654210")
    for word in words:
        assert set(word) == set("012456")
        three, forbid = reading(word)
        assert three <= S and len(three) == 3
        assert forbid == (edges("05") if (0, 1) in three and (4, 5) in three
                          else edges("16"))
        penalties[three] = forbid
    for s in range(5):
        for mask in combinations(S, s):
            missing = set().union(*(f for e, f in penalties.items() if e <= set(mask)))
            assert len(missing) == max(s-2, 0)
    for j, word in enumerate(("432075", "234670")):
        occupied, forbidden = reading(word)
        vac = {tuple(sorted(ends[v])) for v in J[1-j]}
        needed = tuple(sorted(ends[J[j][0]]))
        assert occupied == vac | {needed}
        assert forbidden == legs[J[1-j]]
    print("seam_readings", len(words), "ordinary_readings", 2)


def strips(jump, total):
    # Positive rows and columns; no inversions. Use all extremal arms.
    g, h = jump
    for a in range(1, total):
        b = total-a
        first = [(g, j) for j in range(a)]
        second = [(h, j) for j in range(b)]
        for code in product((0, 1), repeat=a*b):
            cuts = {e for z, e in zip(code, product(first, second)) if z}
            if {v for e in cuts for v in e} != set(first+second):
                continue
            if any((i-k)*(j-l) < 0 for ((_, i), (_, j)), ((_, k), (_, l))
                   in combinations(cuts, 2)):
                continue
            arms = {(first[0], h), (first[-1], (h+1) % 8),
                    (second[0], g), (second[-1], (g+1) % 8)}
            yield first+second, cuts, arms


def check_extra_site():
    counts = Counter()
    for jump in J:
        for total in (2, 3):
            for sites, cuts, arms in strips(jump, total):
                assert any(all(v in e for e in cuts) for v in sites)
        for sites, cuts, arms in strips(jump, 4):
            for t in (3, 7):
                good = [v for v in sites if (v, t) not in arms]
                assert any(x[0] == y[0] for x, y in combinations(good, 2))
                counts[1] += 1
    for left, right in product(strips(J[0], 2), strips(J[1], 2)):
        for t in (3, 7):
            for sites, cuts, arms in (left, right):
                assert any((v, t) not in arms for v in sites)
            counts[2] += 1
    print("four_cut_site_witness_tests", sorted(counts.items()))


def check_counts():
    end = Counter()
    for r in (1, 2):
        for c in range(2*r, 12):
            for i in range(12-c):
                for s, o in product(range(5), range(5-2*r)):
                    if s+o > 11-c-i or i > s+o+r-2:
                        continue
                    assert i <= 4
                    if i == 4:
                        assert (r, c) == (1, 2)
                        assert i > s+o+r-2-max(0, s-2)
                        continue
                    b = 11-i
                    for k in range(1, b+1):
                        for q in range(min(8, b-c-o)+1):
                            if q < 9-2*i+k-(i == 3):
                                continue
                            if b <= 8 and k == 1:
                                continue  # no room for a unit cut
                            if i == 1:
                                assert k == 1 and q == 8
                                assert sum(max(j, b-1-j) >= 7 for j in range(b)) < q
                                continue
                            if i == 2 and k == 1:
                                assert b == 9 and q >= 6
                                assert {j for j in range(b) if max(j, b-1-j) >= 7} == {0, 1, 7, 8}
                                assert [(x, y) for x, y in combinations(range(b), 2)
                                        if y-x >= 8] == [(0, 8)]
                                continue
                            assert (i == 2 and r == 1 and c == 2 and o == 0) or (
                                i == 3 and c+o <= 4)
                            if c == 4:
                                assert 11-i-c == 4 and s >= 3 and o == 0
                            if i > s+o+r-2-max(0, s-2):
                                continue
                            assert (i, r, c, o, k, q) == (3, 1, 2, 2, 2, 4)
                            assert i == s+o+r-2-max(0, s-2)
                            end[s] += 1
    assert end == {2: 1, 3: 1, 4: 1}
    print("counts_before_full_arms_contradiction_by_seams", sorted(end.items()))


if __name__ == "__main__":
    check_geometry()
    check_readings()
    check_extra_site()
    check_counts()
