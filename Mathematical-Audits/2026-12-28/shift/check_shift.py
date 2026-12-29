"""Independent finite checks for the sharp dependent-calibration bound.

Python 3 standard library only. Values are normalized so B=1. Curves
store Y=1-L rather than L. Use ordinary Python with assertions enabled.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations_with_replacement as pairs, product
from math import ceil


def allocation(n, a, delta):
    # Directly minimize in the fractional coordinate, eliminating all unit
    # coordinates by equal sharing. This avoids any root-finding routine.
    m = int(a)
    r = a - m
    d = min(n * delta, F(ceil(a)))
    if not r:
        return [(F(1), d/m)] * m
    if not m:
        return [(r, d)]
    y = (r*m - m + d) / (1 + r*m)
    y = min(F(1), d, max(F(0), d-m, y))
    return [(F(1), (d-y)/m)] * m + [(r, y)]


def ceiling_risk(n, a, delta):
    return 1 - sum(w * (1-x)**2 for w, x in allocation(n, a, delta))/(2*n)


def check_attainment():
    # Rank intervals have constant deletion pattern. Integrate over all
    # independent test and calibration interval pairs, with probability 1/2
    # of each ordering inside the same interval.
    count = 0
    for n in (1, 2, 3, 4, 9, 19):
        for step in range(1, 4*n+1):
            a = F(step, 4)
            for budget in range(4*n+1):
                delta = F(budget, 4*n)
                rows = allocation(n, a, delta)
                assert sum(w for w, _ in rows) == a
                assert sum(x for _, x in rows) == min(n*delta, ceil(a))
                assert all(0 <= x <= 1 for _, x in rows)
                # Check first-order conditions independently.
                for w, x in rows:
                    for v, z in rows:
                        if x > 0 and z < 1:
                            assert w*(1-x) >= v*(1-z)
                cuts = sorted({F(0), F(1)} | {x for _, x in rows})
                cells = list(zip(cuts, cuts[1:]))
                # For each early-jump size and interval, compare the two
                # single-coordinate laws. Zero early jumps all look alike.
                cal = Counter({None: F(n-len(rows), n)})
                test = cal.copy()
                mean = F(0)
                for i, (lo, hi) in enumerate(cells):
                    mass = (hi-lo)/n
                    for w, x in rows:
                        cal[i, w] += mass
                        if lo < x:
                            test[None] += mass
                        else:
                            test[i, w] += mass
                            for j, (l, h) in enumerate(cells):
                                concordance = (F(1, 2) if i == j else int(i < j))
                                mean += mass * (h-l) * w * concordance
                assert sum(cal.values()) == sum(test.values()) == 1
                tv = sum(abs(cal[key]-test[key]) for key in set(cal) | set(test))/2
                assert tv == min(delta, F(ceil(a), n))
                assert 1-mean == ceiling_risk(n, a, delta)
                count += 1
    return count


def check_discrete_laws():
    # Two equally likely joint calibration rows, two equally likely
    # independent test curves, all weakly increasing on a three-time grid
    # with values 0, 1/2, 1. Repetition includes deterministic laws.
    count = fallback = no_shift = 0
    for n in (1, 2):
        for alpha in (F(1, 3), F(1, 2), F(2, 3), F(5, 6)):
            a = (n+1)*(1-alpha)
            if a > n:
                continue
            ys = [y for y in pairs(range(3), 3) if y[-1] >= 2*(1-alpha)]
            laws = list(pairs(range(len(ys)), 2))
            # Twice TV equals the number of unmatched atoms.
            tv2 = {(p, q): sum((Counter(p)-Counter(q)).values())
                   for p in laws for q in laws}
            data = {}
            for row in product(range(len(ys)), repeat=n):
                levels = [sum(ys[i][j] for i in row) for j in range(3)]
                data[row] = (next((j for j in range(3) if levels[j] >= 2*a), 2),
                             levels[-1] < 2*a)
            bounds = [ceiling_risk(n, a, F(d, 2*n)) for d in range(2*n+1)]
            for p, q in pairs(data, 2):
                i, fi = data[p]
                j, fj = data[q]
                marginals = [tuple(sorted(x)) for x in zip(p, q)]
                for law in laws:
                    index = sum(tv2[m, law] for m in marginals)
                    risk = 1 - F(sum(ys[t][i]+ys[t][j] for t in law), 8)
                    assert risk <= bounds[index], (n, alpha, p, q, law, risk)
                    count += 1
                    no_shift += index == 0
                    fallback += fi or fj
    assert no_shift and fallback
    return count, no_shift, fallback


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    print("exact rank-integral and marginal TV checks:", check_attainment())
    total, same, empty = check_discrete_laws()
    print(f"finite laws: {total}, zero TV: {same}, fallback possible: {empty}")
    assert ceiling_risk(9, F(9), F(0)) == F(1, 2)
    assert ceiling_risk(9, F(9), F(1, 3)) == F(7, 9)
    print("all shift checks passed")
