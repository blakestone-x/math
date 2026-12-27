"""Exact finite identities and exponent checks. Standard Python 3.10+.

These tests do not establish any asymptotic theorem. Distances are squared.
They check directed matrix products, Cartesian projection onto records,
the allocation kernel, the role of shared vertices and numerical margins.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import permutations, product
from math import factorial


def margins():
    p2, p3 = Q("3.003"), Q("3.6036")
    assert Q(".0005") / Q(".9495") < Q(".001")
    assert 1 / Q(".9495") < Q("1.06")
    for p, limit, losses in [
        (p2, ".25", [("0", ".083"), (".15", ".033"),
                      (".16", ".029"), (".10", ".049")]),
        (p3, ".10", [("0", ".0277"), (".035", ".018"),
                      (".04", ".0165"), (".085", ".0041"), (".02", ".022")])
    ]:
        for cost, loss in losses:
            assert (Q(limit) - Q(cost)) / p > Q(loss)
    assert Q(".25") / (p2 - 1) > Q(".124")
    assert Q(".10") / (p3 - 1) > Q(".038")
    for u, expected in [(".024", ".177928"), (".012", ".213964"),
                        (".02", ".18994"), (".04", ".12988")]:
        assert Q(".25") - p2*Q(u) == Q(expected)
    for u, expected in [(".015", ".045946"), (".0075", ".072973"),
                        (".02", ".027928"), (".012", ".0567568")]:
        assert Q(".1") - p3*Q(u) == Q(expected)
    # ln 2 < 0.694 by a positive lower sum for exp(0.694).
    log2upper = Q(".694")
    assert sum(log2upper**i/factorial(i) for i in range(7)) > 2
    a = Q("0.00001")
    eta = a/100000
    assert 1 - (Q(1, 2)+10*eta)*log2upper - Q("3.09")*a > Q("4.004")*Q(".16")
    saving = (1-log2upper)/2+(log2upper-Q(1, 2))/6-3*a-5*eta*log2upper
    assert saving/Q("1.001") > Q(".18")
    # ln 2 > 0.693 by the first three terms for 2 arctanh(1/3).
    lower = 2*sum(Q(1, (2*j+1)*3**(2*j+1)) for j in range(3))
    assert lower > Q(".693")
    assert Q(".17")-Q(".5")+Q(".495")*lower-Q(".00002") > Q(".013")
    assert Q(".02")*Q(".9") > Q(".00002")
    assert Q(".3")-Q(".05")*Q("4.004") > 0
    assert Q(".45")-Q(".05")*Q("6.006") > 0
    assert Q(13, 10)*Q(3, 4) == Q(39, 40) < 1
    e2 = Q(".02")*Q("4.004")+Q(1160, 10**8)
    e3 = Q(".02")*Q("6.006")+Q(2320, 10**8)
    assert e2 == Q(".0800916") < Q(".12")
    assert Q(".12") < e3 == Q(".1201432") < Q(".60")*Q(3, 13)
    assert 116-500-2*50 == -484 and 232-500-3*50 == -418
    print("Rational exponent checks passed. Rectangle costs", e2, e3)


def dist(p, x, y):
    return sum((a-b)**2 for a, b in zip(p[x], p[y]))


def edges(p, pairs):
    return [(x, y, (dist(p, x, y),), (x, y)) for x, y in pairs]


def core(p, side, w):
    rows = []
    # Entry and exit are adjacent on a triangle, opposite on a 4-cycle.
    for h in permutations(range(len(p)), w):
        x, y = h[0], h[w//2]
        if x not in side or y not in side:
            continue
        record = () if w == 1 else tuple(dist(p, h[j-1], h[j]) for j in range(w))
        rows.append((x, y, record, h))
    return rows


def kernel(u, v, mode):
    if u[2] != v[2]:
        return 0
    # Group and label are reversal invariant. Each group has at most 2 labels.
    def attributes(e):
        x, y = sorted(e[:2])
        return ((2*x+y) % 3, (x+y//2) % 2)
    if mode == "ordinary":
        return 1
    g, c = attributes(u)
    h, b = attributes(v)
    if mode == "colored":
        return int(c == b)
    return 1 if g != h else 2*int(c == b)


def matrix(rows, mode="ordinary"):
    a = Counter()
    by_record = defaultdict(list)
    for row in rows:
        by_record[row[2]].append(row)
    for group in by_record.values():
        for u, v in product(group, repeat=2):
            a[((u[0], v[0]), (u[1], v[1]))] += kernel(u, v, mode)
    return +a


def sum_product(matrices):
    f = defaultdict(lambda: 1)
    for mat in matrices:
        out = Counter()
        for (x, y), val in mat.items():
            out[y] += f[x]*val
        f = out
    return sum(f.values())


def connector(p, side, w):
    c = core(p, side, w)
    a = matrix(c)
    # Direct row/column sums against the actual worst retained multiplicity.
    for j in [0, 1]:
        mult = max(Counter((row[j], row[2]) for row in c).values())
        counts = Counter(row[j] for row in c)
        sums = Counter()
        for z, val in a.items():
            sums[z[j]] += val
        assert max(sums.values()) <= mult*max(counts.values())
        if w > 1:
            assert max(counts.values()) <= len(side)*len(p)**(w-2)
    return c, a


def brute(parts):
    # Enumerate walks independently of the paired-state matrix product.
    indexes = []
    for rows in parts[1:]:
        d = defaultdict(list)
        for row in rows:
            d[row[0]].append(row)
        indexes.append(d)
    expected = sum(len(a[0][3])-1 for a in parts) + 1
    unrestricted, injective = Counter(), Counter()

    def extend(j, x, record, used):
        if j == len(indexes):
            unrestricted[record] += 1
            if len(used) == expected:
                injective[record] += 1
            return
        for _, y, rec, draw in indexes[j][x]:
            extend(j+1, y, record+(rec,), used.union(draw))

    for _, y, rec, draw in parts[0]:
        extend(0, y, (rec,), set(draw))
    assert injective
    return unrestricted, injective


def compare(p, w1, w2):
    n = len(p)
    x = set(range(n-1))
    y = set(range(1, n))
    f = edges(p, [(i, j) for i in x for j in y
                  if i != j and (2*i+3*j) % 5 in [0, 1, 2]])
    b = edges(p, [(j, i) for i, j, _, _ in f])
    c, k = connector(p, y, w1)
    d, h = connector(p, x, w2)
    sets = [[f, c, b], [b, d, f], [f, c, b, d, f]]
    plain, colored, weighted = [], [], []
    for mode, dest in zip(["ordinary", "colored", "groups"], [plain, colored, weighted]):
        a, at = matrix(f, mode), matrix(b, mode)
        assert at == Counter({(j, i): val for (i, j), val in a.items()})
        for mats in [[a, k, at], [at, h, a], [a, k, at, h, a]]:
            dest.append(sum_product(mats))
        # Two outward arms, paired-center identity.
        start = Counter()
        for (i, j), val in a.items():
            start[i] += val
        assert dest[1] == sum(val*start[i]*start[j] for (i, j), val in h.items())
    for j, parts in enumerate(sets):
        u, v = brute(parts)
        assert sum(a*a for a in u.values()) == plain[j]
        assert colored[j] <= plain[j] <= weighted[j]
        assert sum(a*a for a in v.values()) <= plain[j]
        assert sum(v.values())**2 <= len(v)*plain[j]
    print("n, connectors, injective drawings, records, plain and kernel collisions",
          n, (w1, w2), sum(v.values()), len(v), plain[-1], weighted[-1])


def obstruction(t):
    ids = list(product(range(t), repeat=4))
    n = len(ids)
    pairs = set()
    for shift in ids:
        outputs = set()
        blocks = set()
        for x in ids:
            a, b, c, d = x
            y = tuple((e+f) % t for e, f in zip((a, c, b, d), shift))
            outputs.add(y)
            pairs.add((x, y))
            blocks.update(product([(0, x[:2]), (1, x[2:])],
                                  [(0, y[:2]), (1, y[2:])]))
        assert len(outputs) == n and len(blocks) == 4*t**3
    assert len(pairs) == n*n
    assert len({(x[:2], x[2:]) for x in ids}) == n
    print("Matching obstruction t, ordered pairs, mixed block pairs per shift",
          t, len(pairs), 4*t**3)


if __name__ == "__main__":
    margins()
    grid = [(i % 4, i // 4) for i in range(8)]
    for pts in [grid, [(i, 0) for i in range(8)],
                [(0, 0), (1, 2), (2, 0), (2, 2), (-1, 2), (0, 3), (1, -1), (0, 1)]]:
        for w, u in [(3, 1), (4, 1), (3, 3)]:
            compare(pts, w, u)
    for t in (2, 3, 4, 5):
        obstruction(t)

