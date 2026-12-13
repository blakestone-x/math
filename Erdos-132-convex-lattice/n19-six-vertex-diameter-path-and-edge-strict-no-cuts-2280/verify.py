"""2280. Finite diagnostics for a six-vertex diameter path and an edge.

No geometric decision depends on floating point. The eight local
implications are inputs from 1838, not newly certified here.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations

assert __debug__
V = tuple(range(8))


def edge(a, b):
    return (a, b) if a < b else (b, a)


def edges(s):
    return frozenset(edge(int(p[0]), int(p[1])) for p in s.split())


def subsets(seq):
    seq = sorted(seq)
    for size in range(len(seq) + 1):
        for ss in combinations(seq, size):
            yield frozenset(ss)


D = edges("04 14 15 25 26 37")
M = edges("03 05 16 24 27 36 47")
S = edges("01 45 12 56")
O = edges("07 34 23 67")
assert S | O == {edge(j, (j+1) % 8) for j in V}
assert not (S | O) & (M | D)
NB = {x: {y for y in V if edge(x, y) in D} for x in V}
pivot = {e: NB[e[0]] & NB[e[1]] for e in S | O}
assert all(not pivot[e] for e in O)
assert all(len(pivot[e]) == 1 for e in S)
assert pivot[0, 1] == {4} and pivot[5, 6] == {2}


def meet(xy, uv):
    x, y = xy
    u, v = uv
    return x in uv or y in uv or x < u < y < v or u < x < v < y


def diagonals(xy, uv):
    a, b, c, d = sorted(xy + uv)
    return (a, c), (b, d)


def first_tests():
    orders = []
    for perm in permutations(V[1:]):
        seq = (0,) + perm
        pairs = [edge(seq.index(a), seq.index(b)) for a, b in D]
        if all(meet(x, y) for x, y in combinations(pairs, 2)):
            orders.append(seq)
    swapped = (0, 1, 2, 7, 4, 5, 6, 3)
    assert set(orders) == {p for t in (V, swapped)
                           for p in (t, (0,) + t[:0:-1])}
    marks = {e for e in combinations(V, 2) if e not in D and
             all(meet(e, f) or set(diagonals(e, f)) <= D for f in D)}
    assert marks == M
    assert 159*327 > 228**2
    assert 10*(1325-228) < 7*1568 and 2*7**2 < 10**2
    assert (14*Fraction(3, 25))**2 < 3
    assert (16*Fraction(3, 28))**2 < 3
    print("anchored_orders", len(orders), "possible_marks", len(marks))


def readings():
    rows = ("012456", "456012", "210654", "654210",
            "432075", "076432", "234670", "670234")
    rules = []
    for word in rows:
        seq = tuple(map(int, word))
        assert len(set(seq)) == 6
        steps = [(seq[(j+1) % 6] - seq[j]) % 8 for j in range(6)]
        assert sum(steps) in (8, 40)  # cyclic or reversed
        B, P, K, F, Q, R = seq
        assert {edge(B, F), edge(P, Q), edge(K, R)} <= D
        used = {edge(B, P), edge(F, Q), edge(P, K)}
        assert len(used) == 3 and (used <= S or used <= O)
        forbidden = {edge(B, Q), edge(P, F)} - D
        assert forbidden and forbidden <= M
        rules.append((used, forbidden))
    assert {frozenset(u) for u, f in rules} == {
        frozenset(t) for g in (S, O) for t in combinations(g, 3)}
    print("six_letter_readings", len(rules))
    return rules


def independent_coloring(marks, forced):
    # One active omitted; the others must split into two independent sets.
    high = D | marks
    for x in set(V) - forced:
        others = set(V) - {x}
        for red in subsets(others):
            blue = others - red
            if all(not (set(e) <= red or set(e) <= blue) for e in high):
                return True
    return False


def close():
    first_tests()
    rules = readings()
    allowed = Counter()
    equality = Counter()
    checks = 0
    bad = 0
    for occupied in subsets(S | O):
        s, o = len(occupied & S), len(occupied & O)
        for marks in subsets(M):
            checks += 1
            if any(u <= occupied and f & marks for u, f in rules):
                continue
            score = s + o - len(M - marks)
            allowed[score] += 1
            assert score <= 4
            if score != 4:
                continue
            equality[s, o] += 1
            assert s >= 2 and o == 2
            assert edges("03 24 27 36 47") <= marks
            assert (0, 5) in marks or (0, 1) in occupied
            assert (1, 6) in marks or (5, 6) in occupied
            forced = set().union(*(pivot[e] for e in occupied))
            bad += independent_coloring(marks, forced)
    print("mark_and_gap_masks", checks, "allowed", sum(allowed.values()))
    print("score_four_by_seams_ordinary", sorted(equality.items()))
    print("two_short_paths_colorable", bad)
    assert equality and not bad
    def positions(n):
        return {x for x in range(n) if any(abs(x-y) >= 7 for y in range(n))}

    assert positions(10) == {0, 1, 2, 7, 8, 9}
    assert positions(9) == {0, 1, 7, 8}
    assert all(abs(x-y) <= 6 for x in set(range(9)) - positions(9)
               for y in range(9))
    assert all(len(set(e) | set(f)) >= 3 for e, f in combinations(O, 2))
    for size in (7, 8):
        assert len(positions(size)) // 2 < 3 - (9-size)
    print("endpoint_slots", [(n, len(positions(n))) for n in range(7, 11)])


if __name__ == "__main__":
    close()
