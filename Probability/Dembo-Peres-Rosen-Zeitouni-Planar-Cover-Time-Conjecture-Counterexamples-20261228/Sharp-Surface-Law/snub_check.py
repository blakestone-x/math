"""Exact tests for the degree-five snub square construction. Standard library."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

from check import faces, solve, psd2, det2


def neighbors(v):
    x, y = v
    h, k = (-1)**y, (-1)**x
    # Counterclockwise order, with exactly one diagonal per vertex.
    axis = [(1, 0), (0, 1), (-1, 0), (0, -1)]
    diag = (h, k)
    after = [(1, 1), (-1, 1), (-1, -1), (1, -1)].index(diag)
    axis.insert(after+1, diag)
    return [(x+u, y+v) for u, v in axis]


def wrap(v, q):
    return v[0] % q, v[1] % q


def pair(a, b):
    return tuple(sorted((a, b)))


def selected(p):
    """Mark a horizontal edge and its half-turn image in every P-cell."""
    return {pair((0, 0), (1, 0)), pair((0, 3), (1, 3))}


def conductivity(p):
    vertices = list(product(range(p), repeat=2))
    index = {v: i for i, v in enumerate(vertices)}
    n = len(vertices)
    edges = []
    lap = [[F(0)]*n for _ in vertices]
    rhs = [[F(0)]*2 for _ in vertices]
    energy = [[F(0)]*2 for _ in range(2)]
    for v in vertices:
        x, y = v
        increments = []
        for w in neighbors(v):
            u = wrap(w, p)
            i, j = index[v], index[u]
            c = F(1, 2) if pair(v, u) in selected(p) else F(1)
            shift = [w[k]//p for k in range(2)]
            lap[i][i] += c
            lap[i][j] -= c
            for a in range(2):
                rhs[i][a] += c*shift[a]
            edges.append((i, j, shift, c))

            # Independently test both affine-corrector harmonic functions.
            dx = [(w[0]-x + F((-1)**u[1]-(-1)**y, 6))/p,
                  (w[1]-y + F((-1)**u[0]-(-1)**x, 6))/p]
            increments.append(dx)
            for a, b in product(range(2), repeat=2):
                energy[a][b] += dx[a]*dx[b]/2
        assert not any(map(sum, zip(*increments)))
    assert energy == [[F(4, 3), 0], [0, F(4, 3)]]
    assert sum(c < 1 for _, _, _, c in edges) == 4
    h = [[F(0), F(0)]] + solve([row[1:] for row in lap[1:]], rhs[1:])
    mat = [[F(0)]*2 for _ in range(2)]
    for i, j, z, c in edges:
        dx = [z[a]+h[j][a]-h[i][a] for a in range(2)]
        for a, b in product(range(2), repeat=2):
            mat[a][b] += c*dx[a]*dx[b]/2
    psd2([[energy[i][j]-mat[i][j] for j in range(2)] for i in range(2)])
    psd2([[mat[i][j]-energy[i][j]+F(3*(i == j), p*p)
           for j in range(2)] for i in range(2)])
    print(f"P={p}: det K={det2(energy)}, det K_P={det2(mat)}")


def quotient(q, p):
    vertices = list(product(range(q), repeat=2))
    base = {v: [wrap(w, q) for w in neighbors(v)] for v in vertices}
    assert faces(base) == (1, Counter({3: q*q, 4: q*q//2}))

    def inv(v):
        return wrap((1-v[0], 3-v[1]), q)

    def lab(v):
        return min(v, inv(v))

    def orbit(v, w):
        return min(pair(v, w), pair(inv(v), inv(w)))

    multi = {}
    for v, adj in base.items():
        assert inv(v) != v and inv(v) not in adj
        lst = base[inv(v)]
        assert [inv(w) for w in adj] in [lst[i:]+lst[:i] for i in range(5)]
        if v == lab(v):
            multi[v] = [(lab(w), orbit(v, w)) for w in adj]
    duplicates = {pair(v, w) for v, row in multi.items()
                  for w, c in Counter(x for x, _ in row).items() if c > 1}
    # The four branch squares lead to four pairs of parallel edge orbits.
    assert len(duplicates) == 4
    multiplicities = Counter(pair(v, w) for v, row in multi.items() for w, _ in row)
    assert set(multiplicities.values()) == {2, 4}
    repaired = {v: [] for v in multi}
    ports = set()
    for v, row in multi.items():
        for w, o in row:
            a, b = o
            chosen = pair(wrap(a, p), wrap(b, p)) in selected(p)
            if chosen or pair(v, w) in duplicates:
                m = ("mid", o)
                repaired[v].append(m)
                repaired.setdefault(m, []).append(v)
                if chosen:
                    ports.add(m)
            else:
                repaired[v].append(w)
    assert len(ports) == (q//p)**2
    assert len(repaired)-len(multi) <= len(ports)+8
    assert all(len(a) == 5 for v, a in repaired.items() if v in multi)
    assert all(len(a) == 2 for v, a in repaired.items() if v not in multi)
    assert faces(repaired)[0] == 0
    for i, v in enumerate(sorted(ports)):
        last = v
        for k in range(1+i % 3):
            w = ("leaf", i, k)
            repaired[last].append(w)
            repaired[w] = [last]
            last = w
    assert faces(repaired)[0] == 0
    assert max(map(len, repaired.values())) == 5


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled")
    for p in (4, 8):
        conductivity(p)
    for p in (4, 8, 12):
        for t in (2, 3, 4):
            quotient(t*p, p)
    print("9 snub torus tests, 4 double edges per sphere, all simple planar repairs passed")
    assert F(3, 4)**2 < F(3, 5)
    print("PASS finite checks only")
