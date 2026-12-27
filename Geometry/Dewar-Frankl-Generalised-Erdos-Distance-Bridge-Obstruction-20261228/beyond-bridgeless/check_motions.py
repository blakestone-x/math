"""Exact checks for both orientations in operator.tex, Section 5."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from check_operator import dist


def richness(points, p, q, u, v, sign):
    # Send p to u and q to v. Use the frames (q-p, J(q-p)) and
    # (v-u, sign*J(v-u)), clearing the common squared length.
    d = dist(p, q)
    assert d == dist(u, v) and d > 0
    a, b = q[0] - p[0], q[1] - p[1]
    c, e = v[0] - u[0], v[1] - u[1]
    scaled = {(d*x, d*y) for x, y in points}
    total = 0
    for x, y in points:
        x, y = x-p[0], y-p[1]
        t, s = a*x+b*y, sign*(a*y-b*x)
        total += (d*u[0]+t*c-s*e, d*u[1]+t*e+s*c) in scaled
    assert total >= 2
    return total


def run(points, cap):
    # Evaluate comparison probabilities by enumerating hinge records
    # and the degree-product count by matched segments.
    buckets = defaultdict(list)
    for p, q, r in product(points, repeat=3):
        if p != q and p != r:
            buckets[dist(p, q), dist(p, r)].append((p, q, r))
    m = sum(map(len, buckets.values()))
    assert m == len(points)*(len(points)-1)**2
    rich, degree, small = {}, Counter(), [Counter(), Counter()]
    for p, q, u, v in product(points, repeat=4):
        if p == q or dist(p, q) != dist(u, v):
            continue
        both = tuple(richness(points, p, q, u, v, s) for s in (1, -1))
        rich[p, q, u, v] = both
        degree[p, u] += 1
        for j in range(2):
            small[j][p, u] += both[j] <= cap
    exact, prob, bad_count, total = [0]*4, Fraction(), 0, 0
    for hinges in buckets.values():
        bad = 0
        for (p, q, r), (u, v, w) in product(hinges, repeat=2):
            a = rich[p, q, u, v] + rich[p, r, u, w]
            total += 1
            bad += min(a) <= cap
            for j, k in enumerate(a):
                exact[j] += k <= cap
        bad_count += bad
        prob += Fraction(bad, m*len(hinges))
    assert total == sum(x*x for x in degree.values())
    for j, counts in enumerate(small):
        direct = sum(degree[k]*counts[k] for k in degree)
        assert exact[j] == direct == exact[j+2]
        assert direct <= sum(a*b for a, b in zip(sorted(degree.values()),
                                                 sorted(counts.values())))
    assert prob**2 * m*m <= len(buckets)*bad_count
    assert bad_count <= sum(exact)
    return len(buckets), bad_count, total, str(prob)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    print("set  cap  records  restricted comparisons  total comparisons  probability")
    for name, points in [
        ("grid", list(product(range(3), repeat=2))),
        ("line", [(i, 0) for i in range(6)]),
        ("mixed", [(0, 0), (3, 4), (5, 0), (4, -3), (3, -4), (2, 1)]),
    ]:
        for cap in (2, 3, len(points)):
            print(name, cap, *run(points, cap))
    print("All exact motion comparisons passed.")
