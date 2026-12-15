"""Exact finite diagnostics for the twelve-cycle bound. Python 3.10+."""
from collections import Counter, defaultdict, deque
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("Enable assertions")


def graph(edges):
    g = defaultdict(set)
    for a, b in edges:
        assert a != b and b not in g[a]
        g[a].add(b)
        g[b].add(a)
    color = {}
    for x in g:
        if x in color:
            continue
        color[x] = 0
        q = deque([x])
        while q:
            v = q.popleft()
            for w in g[v]:
                if w not in color:
                    color[w] = 1-color[v]
                    q.append(w)
                assert color[w] != color[v]
    return dict(g)


def ring(n):
    return [(i, (i+1) % n) for i in range(n)]


def hexagon():
    # Benson's projective model over F2, coordinates 0,1,2,3,-3,-2,-1.
    pts = [x for x in product(range(2), repeat=7)
           if any(x) and not (x[0]+sum(x[i]*x[-i] for i in (1, 2, 3))) % 2]
    idx = {x: i for i, x in enumerate(pts)}
    eq = [(s*i, s*j, s*k) for i, j, k in ((1, 2, 3), (2, 3, 1), (3, 1, 2))
          for s in (1, -1)]
    triples = set()
    for x, y in combinations(pts, 2):
        z = tuple(a ^ b for a, b in zip(x, y))
        if z in idx and all((x[0]*y[i]-x[i]*y[0]+x[-j]*y[-k]-x[-k]*y[-j]) % 2 == 0
                            for i, j, k in eq):
            triples.add(tuple(sorted((idx[x], idx[y], idx[z]))))
    assert len(pts) == len(triples) == 63
    return graph((v, 63+j) for j, t in enumerate(sorted(triples)) for v in t)


def shifts():
    # Search projective powers in F_13[t]/(t^3-2). The exhaustive
    # difference test alone certifies the set used below.
    for a, b, c in product(range(13), repeat=3):
        u, v, w = 1, 0, 0
        row = []
        for j in range(183):
            if u == 0:
                row.append(j)
            u, v, w = ((a*u+2*b*w+2*c*v) % 13,
                       (a*v+b*u+2*c*w) % 13,
                       (a*w+b*v+c*u) % 13)
        if len(row) == 14 and len({(x-y) % 183 for x in row for y in row if x != y}) == 182:
            return row
    raise AssertionError


def cubic():
    # Each block has one type-two and four type-one ten-cycles.
    block = ring(10)
    for seq in [(0, 10, 11, 12, 13, 5), (2, 14, 15, 16, 17, 7)]:
        block.extend(zip(seq, seq[1:]))
    sockets = [v for v, a in graph(block).items() if len(a) == 2]
    delta = shifts()
    assert len(sockets) == len(delta) == 14
    edges = []
    for k in range(366):
        edges.extend((18*k+u, 18*k+v) for u, v in block)
    for k in range(183):
        for v, h in zip(sockets, delta):
            edges.append((18*k+v, 18*(183+(k+h) % 183)+v))
    # Translation k -> k+1 on both sides of the matching preserves all edges.
    return graph(edges), [18*k+v for k in (0, 183) for v in range(18)]


def paths(g, x, length):
    def extend(p):
        if len(p) == length+1:
            yield p
        else:
            for z in g[p[-1]]:
                if z not in p:
                    yield from extend(p+(z,))
    return extend((x,))


def cycles(g, x):
    # Direct closing-edge scan independent of path-matrix calculations.
    def extend(p):
        for z in g[p[-1]]:
            if z == x and len(p) > 2:
                assert len(p) >= 10
                yield p
            elif len(p) < 12 and z not in p:
                yield from extend(p+(z,))
    return list(extend((x,)))


def audit(name, g, roots=None, cuts=None):
    if roots is None:
        roots = list(g)
    if cuts is None:
        cuts = lambda _: 0
    d, = {len(a) for a in g.values()}
    n = len(roots)
    assert len(g) % n == 0

    @lru_cache(None)
    def row(x, j):
        return Counter(p[-1] for p in paths(g, x, j))

    def apply(f):
        out = Counter()
        for y, v in f.items():
            for z in g[y]:
                out[z] += v
        return out

    def square(f):
        return sum(v*v for v in f.values())

    def crossing(x, y):
        return cuts(x) != cuts(y)

    # Use the exact row product p_i M p_(10-i) with the short gap i first.
    @lru_cache(None)
    def product_count(y, x, i):
        long = row(x, 10-i)
        return sum(v*long[b] for a, v in row(y, i).items()
                   for b in g[a] if crossing(a, b))

    counts = Counter()
    beta = charge = budget = excess = covered = diff = orient12 = good = 0
    crossing_readings = first_crossings = pairs_checked = 0
    for x in roots:
        cs = cycles(g, x)
        tens = [c for c in cs if len(c) == 10]
        twelves = [c for c in cs if len(c) == 12]
        orient12 += len(twelves)
        arcs = defaultdict(list)
        for c in tens:
            w = c+c
            ms = [row(w[j], 5)[w[j+5]] for j in range(5)]
            h = sum(m >= 3 for m in ms)
            assert h <= 2 and all(m >= 2 for m in ms)
            assert all(ms[i] == 2 or ms[i-1] == 2 for i in range(5))
            counts[h] += 1
            ell = sum(Q(2, m) for m in ms)
            cost = 10-4*h+sum(Q(4, m-1) for m in ms if m >= 3)
            assert 3*ell <= 2*cost+5*(h == 2)
            charge += ell/10
            budget += Q(cost, 10)
            arcs[c[:5]].append((c[-1], c[5], h))
        covered += len(arcs)
        for entries in arcs.values():
            assert all(a == c or b == e for (a, b, _), (c, e, _) in combinations(entries, 2))
            good += len(entries) == 1 and entries[0][2] == 2

        p4, p5, p6 = (row(x, j) for j in (4, 5, 6))
        assert sum(p6.values()) == d*(d-1)**5
        assert sum(v*(v-1) for v in p5.values()) == len(tens)
        assert sum(v*p6[z] for z, v in p4.items()) == len(tens)
        b = Counter({w: 1 for w in p5})
        r = p5-b
        excess += sum(r.values())
        a, u = apply(b), apply(r)
        assert a+u == p6+Counter({v: (d-1)*k for v, k in p4.items()})
        beta_x = sum(v*(d-v) for v in a.values())
        beta += beta_x
        corr = sum((d-a[z])*v for z, v in u.items())
        assert square(a+u) == d*d*(sum(p5.values())+sum(r.values()))-beta_x-2*corr+square(u)
        assert square(a+u) == square(p6)+(d-1)**2*len(p4)+2*(d-1)*len(tens)
        diff += sum(len(row(y, 5).keys() ^ row(z, 5).keys()) for y in g[x] for z in g[x])
        boundary = sum(min(v, d-v) for v in a.values())
        assert boundary*d <= 2*beta_x
        assert d*abs(len(b)-sum(v*2 > d for v in a.values())) <= boundary

        groups = defaultdict(list)
        for path in paths(g, x, 6):
            groups[path[-1]].append(path)
        meet = 0
        for group in groups.values():
            for p, z in combinations(group, 2):
                if set(p[1:-1]) & set(z[1:-1]):
                    assert p[1] == z[1] or p[-2] == z[-2]
                    meet += 2
        assert square(p6) == len(twelves)+meet+sum(p6.values())
        assert meet <= sum(row(y, 5)[z]*(row(y, 5)[z]-1)
                           for y in g[x] for z in row(y, 5)) + (d-1)*len(tens)

        local = Counter()
        for c in twelves:
            marks = [j for j in range(12) if crossing(c[j], c[(j+1) % 12])]
            if marks:
                assert len(marks) >= 2
                crossing_readings += 1
            if 0 in marks:
                first_crossings += 1
                for j in marks[1:]:
                    local[c[1], j-1] += 1
                    pairs_checked += 1
        for (y, length), count in local.items():
            val = product_count(y, x, length) if length <= 5 else product_count(x, y, 10-length)
            assert count <= val

    assert diff == 2*beta and charge == excess and budget == covered
    assert 5*good == counts[2] and crossing_readings <= 12*first_crossings
    assert 6*excess <= 4*n*d*(d-1)**3+5*good
    total = [Q(counts[i]*len(g), n*20) for i in range(3)]
    twelve = Q(orient12*len(g), n*24)
    assert all(t.denominator == 1 for t in total+[twelve])
    if name == "hexagon":
        assert orient12 == len(g)*d*(d-1)**6
    if name == "cubic":
        assert total == [0, 4*366, 366] and excess > 0
    print(name, "vertices", len(g), "roots", n, "degree", d, "cycles 10 by type",
          *total, "cycles 12", twelve)
    print("  excess", Q(excess, n), "mean beta", Q(beta, n), "crossing pairs tested", pairs_checked)
    return pairs_checked


def symbolic():
    # Test the exact polynomial with the diagonal subtraction and
    # the no-ten-cycle test. No floating point or asymptotic fitting.
    from math import comb
    for d in range(2, 1003):
        p4, p5, p6 = [d*(d-1)**i for i in (3, 4, 5)]
        upper = d*d*(p5+Q(3, 2)*p4)-(d-1)**2*p4-p6
        assert 2*upper == 2*d**7-9*d**6+23*d**5-39*d**4+39*d**3-20*d**2+4*d
        assert d*(d-1)**6 == sum(comb(6, j)*(-1)**j*d**(7-j) for j in range(7))
    assert Q(4)+Q(11, 6) == Q(35, 6)
    assert Q(9, 2)+7 == Q(23, 2)
    assert Q(13, 2)-10-1 == -Q(9, 2)
    assert Q(11, 2)/10 == Q(11, 20)
    exponents = [Q(9+i, 2) if i <= 2 else 7-Q(i, 2) for i in range(6)]
    assert max(exponents) == Q(11, 2)
    print("polynomial tests 1001, crossing exponents", *exponents)


if __name__ == "__main__":
    audit("decagon", graph(ring(10)))
    assert audit("dodecagon", graph(ring(12)), cuts=lambda x: x//6) == 4
    audit("hexagon", hexagon())
    G, representatives = cubic()
    audit("cubic", G, representatives, cuts=lambda x: x//18)
    symbolic()
    print("all finite diagnostics passed")
