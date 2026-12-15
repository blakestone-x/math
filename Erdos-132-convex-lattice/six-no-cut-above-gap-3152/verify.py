"""Original decorated six-path census. No numerical search or distance-label cap."""
from itertools import combinations, combinations_with_replacement
from math import comb
from collections import Counter
from fractions import Fraction
from hashlib import sha256
import sys

if not __debug__:
    raise RuntimeError("Enable assertions.")


def masks(n, size):
    for selected in combinations(range(n), size):
        yield sum(1 << j for j in selected)


def edge(a, b):
    assert a != b
    return frozenset((a, b))


def board(split):
    # The row at pivot j+1 begins with j and ends with j+2.
    paths = []
    for j in range(4):
        paths.append([j] + [6+k for k, l in enumerate(split) if l == j] + [j+2])
    hull = paths[0][:-1] + paths[2] + paths[1][:-1] + paths[3]
    n = len(hull)
    assert sorted(hull) == list(range(n))
    diam = {edge(j+1, v) for j, p in enumerate(paths) for v in p}
    marks = [edge(paths[j][-2], paths[j+1][1]) for j in range(3)]
    marks += [edge(0, 4), edge(1, 5)]
    assert len(diam) == n-1 and len(set(marks)) == 5 and not diam.intersection(marks)
    return hull, diam, marks


def active_thirds(hull, diam, units):
    # Check the two exchange diagonals against each disjoint diameter
    # which does not cross the tested chord in the strict active order.
    n = len(hull)
    out = set()
    for p, q in combinations(range(n), 2):
        x, y = hull[p], hull[q]
        if edge(x, y) in diam | units:
            continue
        for u, v in combinations(range(n), 2):
            if u in (p, q) or v in (p, q) or edge(hull[u], hull[v]) not in diam:
                continue
            iu, iv = p < u < q, p < v < q
            if iu != iv:
                continue
            if iu:
                # x,u,v,y in cyclic order
                diagonals = [edge(x, hull[v]), edge(y, hull[u])]
            else:
                # after y on the arc back to x, order u,v by offset
                l, r = sorted((u, v), key=lambda t: (t-q) % n)
                diagonals = [edge(x, hull[l]), edge(y, hull[r])]
            if not all(e in diam | units for e in diagonals):
                break
            if not any(e in diam for e in diagonals):
                break
        else:
            out.add(edge(x, y))
    return out


def count_by_binomials():
    # Independent cardinalities before the sibling, after sibling, and after
    # the common-turn conditions. Compositions here use an ordinary product.
    from itertools import product
    counts = [0, 0, 0]
    for om in product(range(5), repeat=4):
        u = sum(om)
        if not 1 <= u <= 4:
            continue
        leaf_possible = om[0] or om[3] or max(om) >= 2
        clean = sum(not om[j] and not om[j+1] for j in range(3))
        for b in range(u, 5):
            for i in range(b-u+1):
                slack = b-u-i
                w = comb(4, b)
                unrestricted = w*sum(comb(7, h) for h in range(slack+1))
                counts[0] += unrestricted
                if i == 0 and not leaf_possible:
                    continue
                counts[1] += unrestricted
                for f in range(3):
                    if b == 4 and f == 1:
                        continue
                    c = clean if b == 4 or (b == 3 and f == 0) else 0
                    counts[2] += w*comb(2, f)*sum(
                        comb(5-c, k) for k in range(slack-f-c+1))
    return counts


def census():
    stages = [0, 0, 0]
    rows = []
    for u in range(1, 5):
        for split in combinations_with_replacement(range(4), u):
            om = tuple(split.count(j) for j in range(4))
            hull, diam, marks = board(split)
            leaf_counts = [om[j]+int(j in (0, 3)) for j in range(4)]
            clean = {j for j in range(3) if j not in split and j+1 not in split}
            for b in range(u, 5):
                for selector in masks(4, b):
                    pivots = {j+1 for j in range(4) if selector >> j & 1}
                    for h in range(b-u+1):
                        for holes in masks(7, h):
                            present = 127 ^ holes
                            mark_mask = present & 31
                            units = {e for j, e in enumerate(marks) if present >> j & 1}
                            X, Y = bool(present & 32), bool(present & 64)
                            common = b == 4 or (b >= 3 and mark_mask & 24 == 24)
                            seats = selector + 16*X + 32*Y
                            for pins in range(b-u-h+1):
                                stages[0] += 1
                                if not pins and max(leaf_counts) < 2:
                                    continue
                                stages[1] += 1
                                # Every mask here forces D+d>2, even without
                                # the following common-turn deletions.
                                assert (any(j-1 in split for j in pivots)
                                        or any(e & pivots for e in units))
                                if common:
                                    if mark_mask & 24 not in (0, 24):
                                        continue
                                    if any(mark_mask >> j & 1 for j in clean):
                                        continue
                                stages[2] += 1
                                exposed = {v for j in pivots for v in (j-1, j+1)}
                                if X:
                                    exposed |= {0, 5}
                                if Y:
                                    exposed |= {1, 4}
                                aa = active_thirds(hull, diam, units)
                                if common:
                                    aa -= {edge(1, 3), edge(2, 4)}
                                mixed = 2*(6+u) - sum(om[j-1] for j in pivots) + pins*(2+6-len(exposed))
                                t = len(pivots & {1, 4})
                                inside = {(True, True): 1,
                                          (True, False): 3+pins,
                                          (False, True): 7-2*t+pins,
                                          (False, False): 8-t+pins}[X, Y]
                                upper = len(aa)+mixed+inside
                                assert upper <= 25
                                pairs = sorted(tuple(sorted(e)) for e in aa)
                                rows.append((om, mark_mask, seats, pins, upper, pairs,
                                             8-len(exposed), inside))
    assert stages == count_by_binomials()
    return stages, sorted(rows)


if __name__ == "__main__":
    # H(6/5)+3 > 2 pi, using pi<22/7.
    a, b = Fraction('.48989'), Fraction('.66332')
    assert a*a < Fraction(6, 25) and b*b < Fraction(11, 25)
    assert 4*a+2*b+3 > Fraction(44, 7)
    stages, rows = census()
    data = ''.join(str(r)+'\n' for r in rows)
    if sys.argv[1:] == ['--rows']:
        print(data, end='')
    else:
        assert len(sys.argv) == 1
        print('raw / sibling-compatible / turn-compatible:', *stages)
        print('omitted pins masks upper')
        for u in range(1, 5):
            for i in range(5-u):
                scores = [r[4] for r in rows if sum(r[0]) == u and r[3] == i]
                if scores:
                    print(u, i, len(scores), max(scores))
        print('upper histogram:', sorted(Counter(r[4] for r in rows).items()))
        print('canonical rows SHA-256:', sha256(data.encode()).hexdigest())
