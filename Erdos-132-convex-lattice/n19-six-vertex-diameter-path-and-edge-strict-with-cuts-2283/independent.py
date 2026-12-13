"""Independent recheck of 2283: build the complete cyclic (A,C) order,
reconstruct cuts and all arm masks by crossing, then quantify the witnesses."""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from fractions import Fraction as Q

assert __debug__
V = tuple(range(8))
D = {(0, 4), (1, 4), (1, 5), (2, 5), (2, 6), (3, 7)}
P = set(V)-{3, 7}


def pair(x, y):
    return tuple(sorted((x, y)))


def masks(s):
    for size in range(len(s)+1):
        yield from map(set, combinations(sorted(s), size))


def meet(e, f, pos):
    if set(e) & set(f):
        return True
    a, b = sorted(pos[x] for x in e)
    return sum(a < pos[x] < b for x in f) == 1


def readings(contacts):
    # contacts lists the true two-letter supports among all eight actives.
    result = set()
    for six in combinations(V, 6):
        for orient in (six, six[::-1]):
            for j in range(6):
                a, b, k, f, g, z = orient[j:]+orient[:j]
                if not {pair(a, f), pair(b, g), pair(k, z)} <= D:
                    continue
                req = {pair(a, b), pair(f, g), pair(b, k)}
                if req <= set(contacts):
                    result |= {pair(a, g), pair(b, f)} & marks
    return result


orders = []
for perm in permutations(V):
    if perm[0] == 0 and all(meet(d, e, {x: j for j, x in enumerate(perm)})
                            for d, e in combinations(D, 2)):
        orders.append(perm)
base_orders = [V, (0, 1, 2, 7, 4, 5, 6, 3)]
assert set(orders) == {z for u in base_orders for z in (u, (0,)+u[:0:-1])}
marks = set()
for e in set(combinations(V, 2))-D:
    noncrossing = [sorted(d+e) for d in D if not meet(d, e, V)]
    if all({(a, c), (b, f)} <= D for a, b, c, f in noncrossing):
        marks.add(e)
assert len(marks) == 7
adj = {pair(x, (x+1) % 8) for x in V}
assert not adj & (D | marks)
seams = {e for e in adj if any(all(pair(t, y) in D for t in e) for y in V)}
assert len(seams) == 4 and all(set(e) <= P for e in seams)
for s in masks(seams):
    bad = readings(s)
    assert len(bad) >= len(s)-2
    assert bad <= {(0, 5), (1, 6)}
print('active orders, mark superset, seam masks:', len(orders), len(marks), 2**len(seams))
assert Q(159*327) > (1325-1568*Q(7, 10))**2 and 2*Q(7, 10)**2 < 1
assert (14*Q(3,25))**2 < 3 and (16*Q(3,28))**2 < 3

n = Counter()
for c in (2, 3, 4):
    C = tuple(range(8, 8+c))
    for at in combinations_with_replacement(V, c):
        H = tuple(y for x in V for y in
                  (x, *(v for v, g in zip(C, at) if g == x)))
        pos = {x: j for j, x in enumerate(H)}
        possible = {e for e in combinations(C, 2) if all(meet(e, d, pos) for d in D)}
        for cuts in masks(possible):
            if {v for e in cuts for v in e} != set(C):
                continue
            if not all(meet(e, f, pos) for e, f in combinations(cuts, 2)):
                continue
            gaps = {pair(at[x-8], at[y-8]) for x, y in cuts}
            assert gaps <= {(2, 6), (3, 7)}
            r = len(gaps)
            assert len(cuts) <= c-r and c >= 2*r
            forbidden = {m for m in marks if any(not meet(m, e, pos) for e in cuts)}
            assert len(forbidden) == 2*r and not forbidden & {(0, 5), (1, 6)}
            possible_arms = {(v, u) for v in C for u in V
                             if all(meet((v, u), d, pos) for d in D | cuts)}
            assert len(possible_arms) == 4*r
            n['orders', c, r] += 1
            for arms in masks(possible_arms):
                n['arms', c, r] += 1
                if c <= 3:
                    assert any(all(v in e for e in cuts) for v in C)
                else:
                    for t in (3, 7):
                        # Once the chosen 3/7 is low to E and I, directly
                        # test every pair of cut sites as additional witnesses.
                        assert any((x, y) not in cuts and not {(x, t), (y, t)} & arms
                                   for x, y in combinations(C, 2))
                        n['four-site', c, r] += 1
                if c == 2 and arms == possible_arms:
                    ordinary = {pair(g, (g+1) % 8) for g in V if g not in at}-seams
                    assert len(ordinary) == 2
                    # Test both ways of retaining one end of the cut. Its
                    # true active contact set follows from the crossing test.
                    ban = set()
                    for v in C:
                        contact = tuple(sorted(u for w, u in arms if w == v))
                        assert len(contact) == 2 and contact in adj
                        ban |= readings(ordinary | {contact})
                    vacant = marks-forbidden-{(0, 5), (1, 6), (2, 4)}
                    assert len(vacant) == 2 and vacant <= ban
                    print('gap placement', at, 'vacant legs forbidden', sorted(vacant))
print('cut models and all genuine arm submasks:', sorted(n.items()))

# Direct I-cover maxima, then budget enumeration including deficits.
extra = []
for i in range(4):
    excess = []
    for edges in masks(set(combinations(range(i), 2))):
        tau = min(len(S) for S in masks(set(range(i))) if all(S & set(e) for e in edges))
        excess.append(len(edges)-tau)
    extra.append(max(excess))
assert extra == [0, 0, 0, 1]
final = set()
count = 0
for r in (1, 2):
    for c in range(2*r, 12):
        for i in range(12-c):
            b = 11-i
            for o in range(5-2*r):
                for s in range(5):
                    if s+o > b-c:
                        continue
                    for f in range(4*r+1):
                        for h in range(8-2*r):
                            for ell in range(c-r+1):
                                if 7-2*r-h+4*r-f+c-r-ell+b-c+s+o < 20:
                                    continue
                                count += 1
                                if c <= 3 or (c == 4 and i == 3 and not o and s >= 3):
                                    if h < s-2:
                                        continue
                                assert i <= 3
                                for k in range(1, b+1):
                                    for q in range(min(8, b-c-o)+1):
                                        if b-k+3*i+extra[i]+q < 20:
                                            continue
                                        if k == 1:
                                            # A path needs two places for the cut, and
                                            # two per unavoidable fully matched diameter.
                                            slots = [v for v in range(b) if max(v, b-1-v) >= 7]
                                            if b <= 8 or len(slots) < 2+2*max(0, q-4):
                                                continue
                                        final.add((c, r, i, s, o, h, f, ell, k, q))
assert final == {(2, 1, 3, s, 2, s-2, 0, 0, 2, 4) for s in (2, 3, 4)}
print('successful unit budget rows before tests:', count)
print('terminal profiles before full-arm contradiction:', sorted(final))
