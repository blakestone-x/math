"""Finite identities and exponent checks for hinges.tex. Python 3.10+, stdlib.

All entropy comparisons use integer powers. D equally likely atoms realize
each probability law. For atom counts c, write F = product c_i**c_i, so
exp(D H) = D**D / F. No logarithms are numerically approximated.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Fr
from itertools import combinations, permutations, product
from math import lcm, prod


def dist(p, q):
    return sum((x-y)**2 for x, y in zip(p, q))


def line(p, q):
    # Twice the center coordinates and their slopes in the motion chart.
    return (p[0]+q[0], p[1]+q[1]), (p[1]-q[1], q[0]-p[0])


def meet(first, second):
    # Projective intersections include parallel affine lines.
    ((x, y), (u, v)), ((a, b), (c, d)) = first, second
    return first != second and (x-a)*(v-d) == (y-b)*(u-c)


def entropy_factor(masses, D):
    assert sum(masses) == D
    return prod(c**(c*count) for c, count in Counter(masses).items() if c)


def energy(counts):
    return sum(c*c for c in counts.values())


def compare(pts, directed, depth=4):
    n = len(pts)
    ids = range(n)
    arcs = set(directed)
    assert arcs and all(x != y for x, y in arcs)
    edges = arcs | {(y, x) for x, y in arcs}
    M = len(edges)
    nbrs = [sorted(y for y in ids if (x, y) in edges) for x in ids]
    deg = list(map(len, nbrs))
    ds = [[dist(x, y) for y in pts] for x in pts]
    mult = Counter(ds[x][y] for x, y in edges)
    Q = energy(mult)
    assert energy(Counter(ds[x][y] for x, y in arcs)) <= Q
    assert Q <= 4*energy(Counter(ds[x][y] for x, y in arcs))

    hinges = {(ds[x][y], ds[y][z]) for x, y, z in permutations(ids, 3)}
    H = len(hinges)
    assert {a for a, b in hinges} == {ds[x][y] for x, y in permutations(ids, 2)}

    # Build A from line intersections, independent of the distance histograms.
    pairs = list(product(ids, repeat=2))
    lines = [line(pts[x], pts[u]) for x, u in pairs]
    mat = [[] for _ in pairs]
    for i, (x, u) in enumerate(pairs):
        for j, (y, v) in enumerate(pairs):
            if (x, y) not in edges or (u, v) not in edges:
                continue
            linked = meet(lines[i], lines[j])
            assert linked == (ds[x][y] == ds[u][v])
            if linked:
                mat[i].append(j)
    assert sum(map(len, mat)) == Q
    assert all(i != j and i in mat[j] for i, row in enumerate(mat) for j in row)

    def apply(w):
        return [sum(w[j] for j in row) for row in mat]

    # Rayleigh lower bounds and positive-vector row-ratio upper bounds.
    w = [1]*len(pairs)
    lo = max(Fr(M, n), Fr(Q, n*n))  # diagonal indicator and constant vector
    for _ in range(10):
        y = apply(w)
        lo = max(lo, Fr(sum(a*b for a, b in zip(w, y)), sum(a*a for a in w)))
        hi = max(Fr(a, b) for a, b in zip(y, w))
        assert lo <= hi
        w = [max(1, t) for t in y]
    # These cases admit finite Rayleigh witnesses for the limiting inequality.
    assert 2*H*n*n*Q*lo >= M**4

    # Independent enumeration of the stationary law of vertex walks.
    D = M*lcm(*(d for d in deg if d))**(depth-1)
    unit = D**D
    walk = [((x,), (), D*deg[x]//M) for x in ids if deg[x]]
    initial = entropy_factor([w for _, _, w in walk], D)
    growth = prod(d**(D*d//M) for d in deg if d)
    assert growth * n**D >= M**D
    history, power = [unit], [1]*len(pairs)
    for k in range(1, depth+1):
        ext, masses, ways = [], Counter(), Counter()
        edge_law, repeats = Counter(), 0
        for path, labels, mass in walk:
            x = path[-1]
            assert mass % deg[x] == 0
            amount = mass // deg[x]
            for y in nbrs[x]:
                key = labels + (ds[x][y],)
                new_path = path + (y,)
                ext.append((new_path, key, amount))
                ways[key] += 1
                masses[key] += amount
                edge_law[x, y] += amount
                repeats += amount*(len(set(new_path)) < len(new_path))
        walk = ext
        assert set(edge_law) == edges and set(edge_law.values()) == {D//M}
        assert 2*M*repeats <= D*k*(k-1)*n

        FW = entropy_factor([w for _, _, w in walk], D)
        F = entropy_factor(list(masses.values()), D)
        assert FW*growth**k == initial
        power = apply(power)
        C = sum(power)
        assert C == energy(ways)
        assert C <= n*n*hi**k
        # 2 H(walk) - H(record) <= log C.
        assert unit*F <= C**D*FW**2

        if k == 1:
            assert ways == Counter({(d,): t for d, t in mult.items()})
            assert unit*Q**D >= F*M**(2*D)
        if k == 2:
            assert set(ways) <= hinges | {(d, d) for d in mult}
            assert len(ways) <= 2*H and unit <= (2*H)**D*F
        if k > 1:
            # Conditional record entropies decrease with the prefix length.
            assert history[-1]**2 <= history[-2]*F
        # Lower bound on conditional entropy with an upper bound on the norm.
        assert history[-1]*(n*n*hi.numerator)**D >= F*(M*M*hi.denominator)**D
        if k < n:
            inj = {tuple(ds[x][y] for x, y in zip(path, path[1:]))
                   for path in permutations(ids, k+1)}
            assert unit <= F*(2*len(inj))**D * n**((k+1)*repeats)
        history.append(F)

    # Exercise arbitrary forbidden lists and both reference laws.
    by_length = defaultdict(list)
    for x, y in sorted(arcs):
        by_length[ds[x][y]].append((x, y))
    rows = {}
    for r, group in by_length.items():
        rows[r] = [sum((x+2*y+3*u+v) % 5 <= 1 for u, v in group) for x, y in group]
    bad = sum(map(sum, rows.values()))
    expectation = sum(Fr(sum(row), len(row)) for row in rows.values())
    assert sum(map(min, rows.values())) <= expectation
    for threshold in [Fr(1, 2), Fr(n, 2), n, 2*n]:
        low = sum(len(row) for row in rows.values() if len(row) <= threshold)
        assert expectation <= low + Fr(bad, 1)/threshold
    return H, M, Q, C


def exponents():
    # Exponents of (s,m,n) for A,B,C in the rearrangement table.
    def scale(t, v):
        return tuple(t*x for x in v)

    def add(*vs):
        return tuple(map(sum, zip(*vs)))

    S, M, N = (1, 0, 0), (0, 1, 0), (0, 0, 1)
    h, t, q = Fr(1, 2), Fr(1, 3), Fr(1, 4)
    normalizer = add(N, scale(h, add(S, M)))
    rows = {"A": (1-q, 0, h), "B": (t, t, t)}
    table = {}
    for a, b in product("ABC", repeat=2):
        if a == b == "C":
            # Integral = ns(2+log(m/s)); encode only the monomial.
            pre = add(S, N)
        elif "C" not in (a, b):
            x, y, u = rows[a]
            i, j, v = rows[b]
            # Sum j^(-u-v) up to a constant times ns, log loss for AA.
            assert u+v <= 1 and (u+v == 1) == (a == b == "A")
            pre = add(scale(x, S), scale(i, M), scale(y+j, N),
                      scale(1-u-v, add(N, S)))
        else:
            src, cap, typ = (M, S, b) if a == "C" else (S, M, a)
            x, y, u = rows[typ]
            pre = add(scale(x, src), scale(y+u, N), scale(1-u, cap))
        x, y, z = add(pre, scale(-1, normalizer))
        # s=a*b0*n^2 and m=b0*n^2. Remaining exponents are for (a,b0,n).
        table[a+b] = (x, x+y, z+2*(x+y))
    assert table == {
        "AA": (q, h, 0), "AB": (Fr(5, 12), q, 0), "AC": (q, q, 0),
        "BA": (0, q, 0), "BB": (t/2, 0, 0), "BC": (-t/2, 0, -t),
        "CA": (0, q, 0), "CB": (t/2, 0, -t), "CC": (h, 0, 0)}
    # BC equals (b0/s)^(1/6), so s>=1 allows the stated bound.
    assert table["BC"] == scale(t/2, (-1, 0, -2))

    # Matrix crossing in (L,q) exponents, min(L z^(1/4), q z^(-1/2)).
    cross = scale(1/(q+h), (-1, 1))
    assert add((1, 0), scale(q, cross)) == add((0, 1), scale(-h, cross)) == (2*t, t)
    # Invert h >= alpha^4 / [q (L^1/2 + L^2/3 q^1/3)] at h=L^(-7/4).
    alpha = [(Fr(-7, 4)+p)*q for p in (h, 2*t)]
    low = [alpha[0]/(1-q), alpha[1]/(1-t)]
    assert alpha == [Fr(-5, 16), Fr(-13, 48)]
    assert low == [Fr(-5, 12), Fr(-13, 32)]
    assert low[1] + h*Fr("0.501") == -Fr("0.15575")
    assert [(-Fr("0.30")-a)/b + 2*Fr("0.30")-h
            for a, b in zip(alpha, (q, t))] == [Fr(3, 20), Fr(1, 80)]
    cut = (-alpha[1], 2*t)  # exponents for (L,t) in K
    assert add((low[1], 0), scale(h, cut)) == add((0, 1), scale(-1, cut)) == (alpha[1], t)
    assert low[0] + t*cut[0] < alpha[1] and t*cut[1] < t
    assert q + 2*t + q*t == 1  # energy threshold q=L^(1/4)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    exponents()
    print("Nine rearrangement products and transfer exponents passed.")
    points = list(product(range(2), repeat=2))
    edges = list(combinations(range(4), 2))
    for bits in range(1, 1 << len(edges)):
        compare(points, [e for j, e in enumerate(edges) if bits >> j & 1])
    print("63 nonempty undirected subgraphs of a square passed.")
    print("set   full_hinge_records   symmetric_arcs   Q   four_step_energy")
    cases = [
        ("rectangle", list(product(range(3), range(2))), list(permutations(range(6), 2))),
        ("unequal", [(0, 0), (0, 1), (1, 0), (2, 0), (1, 1), (2, 2), (2, 1)],
         [(0, 1), (1, 0), (1, 2), (1, 3), (4, 5)]),
        ("unique", [(2**i, 0) for i in range(6)], list(combinations(range(6), 2))),
    ]
    for name, pts, edges in cases:
        print(name, *compare(pts, edges))
    print("All finite checks passed with exact arithmetic.")
