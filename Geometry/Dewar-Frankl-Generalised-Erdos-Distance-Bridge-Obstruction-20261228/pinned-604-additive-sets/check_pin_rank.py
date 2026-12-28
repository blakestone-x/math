"""Exact finite diagnostics for pin-rank.md. Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, lcm

if not __debug__:
    raise RuntimeError("Use assertions")


def rank(rows):
    pivots = {}
    for row in rows:
        v = list(map(F, row))
        for i in range(len(row)):
            if not v[i]:
                continue
            if i not in pivots:
                pivots[i] = [x/v[i] for x in v]
                break
            v = [x-v[i]*a for x, a in zip(v, pivots[i])]
    return len(pivots)


def gram_test(n):
    # Two coordinates of T_i v_i - T_j v_j for every ordered i,j.
    # Assign the pair to i. T_i is a different shear at each site.
    # All log-weights zero already gives the stationary scaling.
    rows = []
    for i, j in product(range(n), repeat=2):
        if i == j:
            continue
        for a in (0, 1):
            row = [0]*(2*n)
            for b, sign in [(i, 1), (j, -1)]:
                row[2*b:2*b+2] = [sign, b*sign] if a == 0 else [0, sign]
            rows.append(row)
    gram = [[sum(u*v for u, v in zip(col, other)) for other in zip(*rows)]
            for col in zip(*rows)]
    inv = [[0]*(2*n) for _ in range(2*n)]
    for j in range(0, 2*n, 2):
        a, b, d = gram[j][j], gram[j][j+1], gram[j+1][j+1]
        det = a*d-b*b
        assert det > 0
        inv[j][j:j+2] = F(d, det), F(-b, det)
        inv[j+1][j:j+2] = F(-b, det), F(a, det)

    def dot(a, b):
        return sum(x*y for x, y in zip(a, b))

    m, q = n-1, 4
    for row in rows:
        assert dot([dot(a, row) for a in inv], row) == F(1, m)
    # The trace of the square is unchanged by similarity to the
    # symmetric scaled Gram matrix. Subtract the identity contribution.
    g = [[dot(a, b) for b in gram] for a in inv]
    error = sum(dot(a, b) for a, b in zip(g, zip(*g)))-2*n
    defect = 2*n-rank(rows)
    assert 2 == defect <= error <= 4*n*F(q, m)
    print("blocks", n, "nullity", defect, "Gram error squared", error)


def axis(u, v):
    a, b = (2*(y-x) for x, y in zip(u, v))
    c = sum(y*y-x*x for x, y in zip(u, v))
    g = gcd(a, b, c)
    if a < 0 or (not a and b < 0):
        g = -g
    return a//g, b//g, c//g


def reflection_test(points, pairs, pins):
    # Fix velocities at u,v,y to be zero. Keep both velocity coordinates
    # at each pin and at z. Check forcing by exact row-span membership.
    count = 0
    for line, targets in pairs.items():
        if len(pins[line]) < 2:
            continue
        for (u, v), (y, z) in product(targets, repeat=2):
            if u == y:
                continue
            rows = []
            for i, x in enumerate(pins[line][:2]):
                r, s = [0]*6, [0]*6
                for j in (0, 1):
                    r[2*i+j] = v[j]-u[j]
                    s[2*i+j] = z[j]-y[j]
                    s[4+j] = x[j]-z[j]
                rows.extend((r, s))
            assert rank(rows) == 4
            assert rank(rows+[[0]*4+[1, 0], [0]*4+[0, 1]]) == 4
            count += 1
    assert count
    print("grid", len(points), "two-pin reflection checks", count)


def sample_test():
    points = list(product(range(4), repeat=2))
    n = len(points)
    bit = {u: 1 << i for i, u in enumerate(points)}
    pairs = defaultdict(list)
    for u, v in combinations(points, 2):
        pairs[axis(u, v)].append((u, v))
    pins = {(a, b, c): [x for x in points if a*x[0]+b*x[1] == c]
            for a, b, c in pairs}
    reflection_test(points, pairs, pins)
    old = [(0, 0), (1, 1)]
    for y, other in (old, old[::-1]):
        # All pairs with at least two pins. Test p=1/16 on every sample.
        p = F(1, 16)
        graph = []
        for z in points:
            if z in old:
                continue
            ell = axis(y, z)
            d = len(pins[ell])
            if d < 2:
                continue
            rival = tuple(bit[u]+bit[v] for u, v in pairs[axis(other, z)])
            for u, v in pairs[ell]:
                assert bit[u]+bit[v] not in rival
                graph.append((u, v, F(d, len(pairs[ell])), rival))
        scale = lcm(*(w.denominator for _, _, w, _ in graph))
        degrees = Counter()
        edges = []
        for u, v, w, rival in graph:
            degrees[u] += w
            degrees[v] += w
            edges.append((bit[u]+bit[v], int(w*scale), rival))
        assert len(set(e for e, w, r in edges)) == len(edges)
        D = sum(degrees.values())/2
        W = max(w for u, v, w, rival in graph)
        delta = max(degrees.values())
        first = second = retained = hits = 0
        for mask in range(1 << n):
            mass = 15**(n-mask.bit_count())
            total = kept = 0
            for e, w, rival in edges:
                if e & mask == e:
                    total += w
                    if not any(r & mask == r for r in rival):
                        kept += w
            first += mass*total
            second += mass*total**2
            retained += mass*kept
            hits += mass*(kept > 0)
        mean = F(first, scale*16**n)
        moment = F(second, scale**2*16**n)
        kept_mean = F(retained, scale*16**n)
        hit = F(hits, 16**n)
        assert mean == p**2*D
        assert moment <= mean**2+p**2*W*D+2*p**3*delta*D
        assert mean/2 <= mean*(1-2*p-n*p*p) <= kept_mean < mean
        assert hit >= kept_mean**2/moment
        print("source", y, "edges", len(edges), "samples", 1 << n,
              "mean", mean, "second moment", moment, "retained hit probability", hit)


if __name__ == "__main__":
    for n in (4, 7, 11):
        gram_test(n)
    sample_test()
