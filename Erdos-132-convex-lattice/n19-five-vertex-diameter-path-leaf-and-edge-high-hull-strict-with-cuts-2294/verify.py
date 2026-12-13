"""2294: strict minimum, a P5 with one extra leaf, an edge and cuts.

Standard library, python3 -IB verify.py. The finite code audits the
literal geometric inputs and branch counts. It does not re-run 1838.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations

assert __debug__
V = tuple(range(8))
PAIRS = tuple(combinations(V, 2))


def edge(a, b):
    return (a, b) if a < b else (b, a)


def edges(s):
    return frozenset(edge(int(x), int(y)) for x, y in s.split())


def show(E):
    return " ".join(str(x)+str(y) for x, y in sorted(E))


def meet(e, f):
    a, b = e
    c, d = f
    return bool(set(e) & set(f)) or a < c < b < d or c < a < d < b


def diagonals(e, f):
    a, b, c, d = sorted(e+f)
    return {(a, c), (b, d)}


def order_checks(label, diam, possible, hidden, pivot, separate):
    observed = set()
    for perm in permutations(V[1:]):
        seq = (0,) + perm
        chords = [edge(seq.index(x), seq.index(y)) for x, y in diam]
        if all(meet(e, f) for e, f in combinations(chords, 2)):
            observed.add(seq)
    expected = set()
    for swap in (False, True):
        for siblings in ((False, True) if label == "S" else (False,)):
            t = list(V)
            if swap:
                x, y = separate
                t[x], t[y] = t[y], t[x]
            if siblings:
                t[0], t[1] = t[1], t[0]
            for a in (t, t[::-1]):
                j = a.index(0)
                expected.add(tuple(a[j:]+a[:j]))
    assert observed == expected
    assert possible == {e for e in PAIRS if e not in diam and all(
        meet(e, d) or diagonals(e, d) <= diam for d in diam)}
    nb = {v: {w for w in V if edge(v, w) in diam} for v in V}
    assert sorted(nb[pivot], key=lambda x: (x-pivot) % 8)[1] == hidden
    sequence = [x for x in V if x != hidden]
    gaps = {edge(x, y) for x, y in zip(sequence, sequence[1:]+sequence[:1])}
    assert not (gaps & (diam | possible))
    seams = {e for e in gaps if nb[e[0]] & nb[e[1]]}
    return len(observed), nb, seams, gaps - seams


def setup(label):
    if label == "C":
        diam = edges("04 14 15 16 26 37")
        possible = edges("03 05 25 27 36 47")
        hidden, pivot, separate = 5, 1, (3, 7)
        induced = edges("04 26 37")
        jumps = ((2, 6), (3, 7))
        lost = (edges("27 36"), edges("03 47"))
        readings = ("432076", "076432", "234670", "670234")
        assert edges("04 15 26 37") <= diam
    else:
        diam = edges("05 15 25 26 36 47")
        possible = edges("04 16 35 37 46 57")
        hidden, pivot, separate = 1, 5, (4, 7)
        induced = edges("05 36 47")
        jumps = ((3, 6), (4, 7))
        lost = (edges("37 46"), edges("04 57"))
        readings = ("345670", "670345", "076543", "543076")
    inside = set().union(*induced)
    assert len(inside) == 6 and {e for e in diam if set(e) <= inside} == induced
    count, nb, seams, ordinary = order_checks(
        label, diam, possible, hidden, pivot, separate)
    at = [F(2*x+1, 2) for x in V]
    options = {(x, y) for x, y in PAIRS if all(
        meet((at[x], at[y]), d) for d in diam)}
    assert options == set(jumps)
    shores = []
    for j, (x, y) in enumerate(jumps):
        assert {e for e in possible if not meet((at[x], at[y]), e)} == lost[j]
        ends = (edge(x, (x+1) % 8), edge(y, (y+1) % 8))
        for g, other in ((x, ends[1]), (y, ends[0])):
            assert {v for v in V if all(meet(edge(at[g], v), d) for d in diam)} == set(other)
        shores.append(ends)
    assert set().union(*shores) == ordinary
    assert len(seams) == 3 and len(ordinary) == 4
    rules = {}
    for word in readings:
        seq = tuple(map(int, word))
        U, P, K, H, Q, R = seq
        assert len(set(seq)) == 6
        assert sum((seq[(j+1) % 6] - seq[j]) % 8 for j in range(6)) in (8, 40)
        assert {edge(U, H), edge(P, Q), edge(K, R)} <= diam
        occupied = frozenset((edge(U, P), edge(H, Q), edge(P, K)))
        assert len(occupied) == 3 and occupied <= ordinary
        rules[occupied] = {edge(U, Q), edge(P, H)}
    for j in (0, 1):
        for support in shores[j]:
            assert rules[frozenset(shores[1-j]) | {support}] == lost[1-j]
    print(label, "anchored_orders", count, "jumps", jumps, "readings", len(rules))
    return diam, possible, nb, seams, shores, lost


def budgets(label):
    rows = set()
    eps = int(label == "S")
    for r in (1, 2):
        for c in range(2*r, 12):
            for i in range(12-c):
                b = 11-i
                for o in range(5-2*r):
                    for s in range(4):
                        if s+o > b-c:
                            continue
                        slack = s+o+r-3-i
                        if slack < 0:
                            continue
                        assert i <= 3
                        for k in range(1, b+1):
                            lower = 9-2*i+k-eps-(i == 3)
                            upper = min(8, b-c-o)
                            if upper < lower:
                                continue
                            assert i > 0 and lower > 0
                            if c == 2 and o == 2:
                                assert i >= 2 and slack <= 1
                                continue  # full endpoint reading forces two lost marks
                            if label == "C":
                                if i == 1:
                                    assert k == 1 and lower == 8
                                    continue
                                if i == 2 and k == 1:
                                    assert lower == 6
                                    continue
                                if i == 3 and k == 1:
                                    assert b == 8
                                    continue
                                raise AssertionError(("C survivor", r, c, i, o, s, k))
                            if s == 3 and slack == 0:
                                continue  # both reflection marks forced
                            rows.add((r, c, i, o, s, k, lower, upper, slack))
    return sorted(rows)


def positions(diam, marks, supports, forced):
    # Distinguish the first and second cut sites by their *support*
    # gaps, not the shores on which they lie. Reverse the path if needed.
    for xyz in permutations(range(10), 3):
        if xyz[1]-xyz[0] < 6:
            continue
        empty = [j for j in range(10) if j not in xyz]
        legal = {a: [j for j in empty if all(
            a not in g or abs(t-j) >= 5 for t, g in zip(xyz, supports))]
                 for a in V}
        for omitted in sorted(set(V) - forced):
            order = sorted(set(V) - {omitted}, key=lambda a: (len(legal[a]), a))
            chosen = {}

            def visit(j):
                if j == 7:
                    yield dict(chosen)
                    return
                a = order[j]
                for t in legal[a]:
                    for b, v in chosen.items():
                        e = edge(a, b)
                        need = 5 if e in diam else 4 if e in marks else 1
                        if abs(t-v) < need:
                            break
                    else:
                        chosen[a] = t
                        yield from visit(j+1)
                        del chosen[a]

            yield from visit(0)


def endgame(data):
    diam, possible, nb, seams, shores, lost = data
    totals = Counter()
    for j in (0, 1):
        for extra in sorted(shores[1-j]):
            supports = shores[j] + (extra,)
            for s in (2, 3):
                for selection in combinations(sorted(seams), s):
                    forced = set().union(*(nb[x] & nb[y] for x, y in selection))
                    assert len(forced) == s
                    for missing in combinations(sorted(possible - lost[j]), s-2):
                        marks = possible - lost[j] - set(missing)
                        if edges("02 23") <= set(selection) and edges("16 35") <= marks:
                            continue  # reflection
                        totals["masks"] += 1
                        for chosen in positions(diam, marks, supports, forced):
                            totals["positions"] += 1
                            if 0 not in chosen or 1 not in chosen or abs(chosen[0]-chosen[1]) == 9:
                                totals["survivors"] += 1
    print("masks", totals["masks"], "position_assignments", totals["positions"],
          "after_sibling", totals["survivors"])
    assert (totals["masks"], totals["positions"], totals["survivors"]) == (16, 166, 0)


if __name__ == "__main__":
    assert 159*327 > 228**2 and 10*(1325-228) < 7*1568
    assert (14*F(3,25))**2 < 3 and (16*F(3,28))**2 < 3
    assert 4**2*3 < 7**2
    setup("C")
    data = setup("S")
    assert not budgets("C")
    rows = budgets("S")
    print("S budgets before mark choices r c i o s k qmin qmax slack", rows)
    assert rows == [(1,2,1,1,2,1,7,7,0),(1,2,1,1,3,1,7,7,1)]
    endgame(data)
