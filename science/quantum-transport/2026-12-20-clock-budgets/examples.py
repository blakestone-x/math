"""Independent checks of sharp examples and graph bounds, standard library."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb
from construct import generator, optimize, schur

if not __debug__:
    raise RuntimeError("Enable assertions")

for k in range(1, 65):
    e = F(1, 2**k)
    d = 2 + 2*e
    a = d/(d*d+e*e)
    expected = (e/(d*d+e*e))**2 / (a/(2*e)+a*a)
    plus, minus = str(3*e/2), str(e/2)
    mat = generator([[0, 1, plus, minus], [1, 0, minus, plus],
                     [minus, plus, 0, 1], [plus, minus, 1, 0]])
    for triple in combinations(range(4), 3):
        m, _ = schur(mat, triple)
        assert optimize(m)[0] == expected
    if k in (1, 4, 16, 64):
        print("scale", k, "trace optimum squared / eps^3", "%.10f" % float(expected/e**3))
print("256 exact comparisons of trace and inverse formulas")

# Nonreal modes by the quadratic discriminant without normalizing exit rates.
tests = 0
for d in [20, 50, 100, 200]:
    best = d
    for x, y, z in product(range(1, d//6+2), repeat=3):
        u, v, w = d*y*z, d*x*z, (d+6)*x*y
        nonreal = (3*d*d+1)*(u*v+v*w+w*u) > d*d*(u+v+w)**2
        tests += 1
        if nonreal:
            assert x*10 > d and z > x
            best = min(best, max(x, y, z))
    print("epsilon 1/%s smallest maximum integer slowdown" % d, best)
    assert best < d
print(tests, "integer triples by discriminant")

for q in range(1, 7):
    pairs = list(combinations(range(q), 2))
    masks = [sum(1 << i for i in pair) for pair in pairs]
    potential = sorted(range(1, 1 << q), key=int.bit_count, reverse=True)
    table = [q]*(len(pairs)+1)
    for graph in range(1 << len(pairs)):
        edges = [e for i, e in enumerate(masks) if graph >> i & 1]
        size = next(s.bit_count() for s in potential
                    if all(s & e != e for e in edges))
        table[len(edges)] = min(table[len(edges)], size)
    def turan(t):
        k, r = divmod(q, t)
        return r*comb(k+1, 2)+(t-r)*comb(k, 2)
    assert table == [next(t for t in range(1, q+1) if turan(t) <= m)
                     for m in range(len(table))]
    print("vertices", q, "minimum independence at each edge count", table)
