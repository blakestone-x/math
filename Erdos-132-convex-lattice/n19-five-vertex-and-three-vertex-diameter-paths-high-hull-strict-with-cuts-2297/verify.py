"""Strict P5 plus P3 with cuts. Python 3 standard library; assertions required.

The six applications of 1838 use its local statement as an input.
No vertex without a support is placed in the support words.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations, product

assert __debug__
V = tuple(range(8))
PAIRS = tuple(combinations(V, 2))


def edge(a, b):
    return (a, b) if a < b else (b, a)


def edges(text):
    return frozenset(edge(int(a), int(b)) for a, b in text.split())


def meet(e, f):
    a, b = e
    c, d = f
    return bool(set(e) & set(f)) or a < c < b < d or c < a < d < b


def diagonals(e, f):
    a, b, c, d = sorted(e+f)
    return {(a, c), (b, d)}


D = edges("04 14 15 25 36 37")
M = edges("03 05 24 26 35 47")
S = edges("01 12 45 67")
JUMPS = (((2, 3), (5, 6)), ((3, 4), (0, 7)))
LEGS = (edges("26 35"), edges("03 47"))
NB = {a: {b for b in V if edge(a, b) in D} for a in V}
PIVOT = {s: next(iter(NB[s[0]] & NB[s[1]])) for s in S}


def setup():
    observed = set()
    for tail in permutations(V[1:]):
        t = (0,) + tail
        chords = [edge(t.index(x), t.index(y)) for x, y in D]
        if all(meet(e, f) for e, f in combinations(chords, 2)):
            observed.add(t)
    expected = set()
    for path, leaves in product((False, True), repeat=2):
        t = list(V)
        if path:
            t[0], t[2] = t[2], t[0]
            t[4], t[5] = t[5], t[4]
        if leaves:
            t[6], t[7] = t[7], t[6]
        for u in (t, t[::-1]):
            j = u.index(0)
            expected.add(tuple(u[j:]+u[:j]))
    assert observed == expected
    assert {e for e in PAIRS if e not in D and
            all(meet(e, d) or diagonals(e, d) <= D for d in D)} == M
    assert {e for e in D if 1 not in e and 7 not in e} == edges("04 25 36")
    gaps = {edge(v, (v+1) % 8) for v in V}
    assert gaps == S | set().union(*JUMPS)
    assert not gaps & (M | D)
    assert {e for e in gaps if NB[e[0]] & NB[e[1]]} == S
    assert len(set(PIVOT.values())) == 4
    at = tuple(F(2*x+1, 2) for x in V)
    starts = ((2, 5), (3, 7))
    assert {(a, b) for a, b in PAIRS if all(
        meet((at[a], at[b]), e) for e in D)} == set(starts)
    for j, (a, b) in enumerate(starts):
        assert {e for e in M if not meet((at[a], at[b]), e)} == LEGS[j]
        for side, start in enumerate((a, b)):
            assert edge(start, (start+1) % 8) == JUMPS[j][side]
            assert {u for u in V if all(meet(edge(u, at[start]), e) for e in D)} == set(
                JUMPS[j][1-side])
    # w < 4/3 - 2/sqrt(3) < .18, and 2(2.16)^2*.18 < sqrt(3).
    assert (F(4,3)-F(18,100))**2 < F(4,3)
    assert (2*F(216,100)**2*F(18,100))**2 < 3
    assert 4**2*3 < 7**2
    rules = []
    for word in ("701345", "107543", "456013", "123456", "321654", "543216"):
        a = tuple(map(int, word))
        U, P, K, H, Q, R = a
        assert len(set(a)) == 6
        assert sum((a[(i+1) % 6]-a[i]) % 8 for i in range(6)) in (8,40)
        assert {edge(U, H), edge(P, Q), edge(K, R)} <= D
        need = {edge(U, P), edge(H, Q), edge(P, K)}
        lost = {edge(U, Q), edge(P, H)} - D
        assert len(need) == 3 and need <= gaps and lost and lost <= M
        rules.append((need, lost))
    print("anchored_orders", len(observed), "marks", len(M), "readings", len(rules))
    return rules


def masks(rules):
    for r in (1, 2):
        for jumps in combinations(range(2), r):
            pool = M - set().union(*(LEGS[j] for j in jumps))
            vacant = set().union(*(JUMPS[j] for j in range(2) if j not in jumps))
            assert len(pool) == 6-2*r
            for i in (1, 2, 3):
                b = 11-i
                for c in range(2*r, b+1):
                    for k in range(1, b+1):
                        for s in range(5):
                            for selected in combinations(sorted(S), s):
                                eps = int((6, 7) not in selected or s == 1)
                                lower = max(s, 9-2*i+k-eps-(i == 3))
                                for o in range(len(vacant)+1):
                                    upper = min(8, b-c-o)
                                    slack = s+o+r-3-i
                                    if lower > upper or slack < 0:
                                        continue
                                    for ordinary in combinations(sorted(vacant), o):
                                        used = set(selected+ordinary)
                                        for h in range(min(slack, len(pool))+1):
                                            for marks in combinations(sorted(pool), len(pool)-h):
                                                def forbidden(gaps):
                                                    return any(n <= gaps and f & set(marks)
                                                               for n, f in rules)
                                                if c <= 3 and forbidden(used):
                                                    continue
                                                needed = 0
                                                if c == 2:
                                                    needed = sum(forbidden(used | {e})
                                                                 for e in JUMPS[jumps[0]])
                                                for f in range(needed, slack-h+1):
                                                    # Remaining slack may include cut deficit.
                                                    assert not h and not f and slack == 0
                                                    assert (c, r) in ((2,1), (3,1), (4,2))
                                                    assert lower == upper == b-c-o
                                                    yield jumps, i, c, k, selected, ordinary


def words(row):
    jumps, i, c, k, selected, ordinary = row
    # Each token is (tuple of active supports, matched active or None,
    # (jump, support side) if a cut token, otherwise None).
    forced = {PIVOT[e] for e in selected}
    base = [(e, PIVOT[e], None) for e in selected]
    base.extend((e, None, None) for e in ordinary)
    singles = 11-i-c-len(ordinary)-len(selected)
    for split in ((0, 1) if c == 3 else (None,)):
        fixed = base.copy()
        for j in jumps:
            for side, e in enumerate(JUMPS[j]):
                if side == split:
                    fixed.extend(((a,), None, (j, side)) for a in e)
                else:
                    fixed.append((e, None, (j, side)))
        for active in combinations(sorted(set(V)-forced), singles):
            for supports in product(*(sorted(NB[v]) for v in active)):
                tokens = fixed+[((u,), v, None) for u, v in zip(supports, active)]
                assert len(tokens) == 11-i
                runs = [[] for _ in V]
                tails = [[] for _ in V]
                for token in tokens:
                    e = token[0]
                    if len(e) == 1:
                        runs[e[0]].append(token)
                    else:
                        tails[7 if e == (0,7) else e[0]].append(token)
                assert all(len(t) <= 1 for t in tails)
                for blocks in product(*(permutations(run) for run in runs)):
                    yield tuple(t for u in V for t in list(blocks[u])+tails[u])


@lru_cache(None)
def paths(b, k):
    answer = []
    for breaks in combinations(range(b), k):
        steps = [[99]*b for _ in range(b)]
        for x in range(b):
            y = x
            while True:
                steps[x][y] = steps[y][x] = (y-x) % b
                if y in breaks:
                    break
                y = (y+1) % b
        answer.append(steps)
    return answer


def test(row, tally):
    jumps, i, c, k, selected, ordinary = row
    b = 11-i
    for word in words(row):
        tally["words"] += 1
        contacts = [s for s, v, tag in word]
        H = {v: x for x, (s, v, tag) in enumerate(word) if v is not None}
        assert len(H) == b-c-len(ordinary)
        linked = [(x, y) for x, y in combinations(range(b), 2)
                  if word[x][2] and word[y][2] and word[x][2][0] == word[y][2][0]
                  and word[x][2][1] != word[y][2][1]]
        assert len(linked) == c-len(jumps)
        near = [(x, y) for p, x in H.items() for y, t in enumerate(contacts) if p in t]
        for d in paths(b, k):
            tally["breaks"] += 1
            if any(d[x][y] < 6 for x, y in linked):
                continue
            tally["cuts"] += 1
            if any(d[x][y] < 5 for x, y in near):
                continue
            tally["supports"] += 1

            def hit(a, pivot, b):
                return (a in H and b in H and d[H[a]][H[b]] == 1 and
                        pivot in contacts[H[a]] and pivot in contacts[H[b]])

            if any(hit(a, v, u) and hit(v, u, f) for u, v in D
                   for a in NB[v]-{u} for f in NB[u]-{v}):
                continue
            tally["survivors"] += 1


if __name__ == "__main__":
    rules = setup()
    count = Counter()
    profiles = Counter()
    for row in masks(rules):
        profiles[(row[1], row[2], row[3])] += 1
        test(row, count)
    print("profiles_by_i_c_k", sorted(profiles.items()))
    print("masks", sum(profiles.values()))
    for key in ("words", "breaks", "cuts", "supports", "survivors"):
        print(key, count[key])
    assert sum(profiles.values()) == 17
    assert count["supports"] == 19 and count["survivors"] == 0
