"""Exact finite diagnostics for dispersed annular fractions. No proof by sampling."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import isqrt

def sub(x, y):
    return (x[0] - y[0], x[1] - y[1])

def dot(x, y):
    return x[0] * y[0] + x[1] * y[1]

def norm(x):
    return dot(x, x)

def dist(x, y):
    return norm(sub(x, y))

def det(x, y):
    return x[0] * y[1] - x[1] * y[0]

def signs(d):
    return (d > 0) - (d < 0)

def geometric():
    # Exactly sampled thin arcs: RR - 1/10 <= |x| <= RR
    # with integer coordinates.  The horizontal projection is increasing.
    cells = vectors = starts = short = 0
    for RR in (40, 71, 128, 257, 400, 639, 1000, 1703):
        pts = []
        for x in range(-RR // 4, RR // 4 + 1):
            y = isqrt(RR * RR - x * x)
            if (10 * RR - 1) ** 2 <= 100 * (x * x + y * y):
                pts.append((x, y))
        cells += 1
        V = defaultdict(list)
        for p, q in combinations(pts, 2):
            v = sub(q, p)
            assert v[0] > 0 and 3 * v[1] ** 2 < v[0] ** 2
            V[v].append(p)
        vectors += len(V)
        for v, P in V.items():
            if norm(v) > RR:
                starts += len(P)
                for p, q in combinations(P, 2):
                    assert 5 * abs(dot(sub(p, q), v)) <= RR
                    assert 25 * dist(p, q) <= 4 * RR
            else:
                short += len(P)
        # Supremum over disks is not computed.  Instead use the maximum
        # count in a disk centered on one of the sites, enough for (1).
        B = max(sum(dist(p, q) <= RR for q in pts) for p in pts)
        for U in (pts, pts[::2], pts[1::3], pts[:10], pts[-11:]):
            r = Counter(sub(q, p) for p in U for q in U)
            assert sum(x * x for x in r.values()) <= 2 * B * len(U) ** 2
    print("arc cells, displacement classes, long starts, short starts:",
          cells, vectors, starts, short)

def profiles():
    # Each forward chord lies in an acute cone.  No strict convexity
    # or distinct-orientation assumptions are made; lines are included.
    cases = collinear = reflected = congruent = total = direct = 0
    configurations = (a + z for a in product((0, 1, 2), repeat=6)
                      for z in product((0, 1), repeat=4))
    for heights in configurations:
        P = [(3 * i, h) for i, h in enumerate(heights)]
        D = len({dist(p, q) for p, q in combinations(P, 2)})
        m = 4
        X = P[m+2:]
        E = Counter()
        Ec = Counter()
        Ed = Counter()
        shapes = defaultdict(set)
        for i in range(m):
            a, b, c = P[i:i+3]
            u = sub(b, a)
            v = sub(c, a)
            shape = (norm(u), norm(v), dist(b, c))
            orient = signs(det(u, v))
            if not orient:
                collinear += 1
            shapes[shape].add(orient)
            for x in X:
                profile = tuple(dist(x, p) for p in (a, b, c))
                assert profile[0] > profile[1] > profile[2]
                E[profile] += 1
                Ec[shape, profile] += 1
                # Normalized coordinates multiplied by |b-a|, fixed per class.
                z = sub(x, a)
                Ed[shape, orient, dot(u, z), det(u, z)] += 1
        e, ec, ed = (sum(s * s for s in f.values()) for f in (E, Ec, Ed))
        assert 16 * D ** 3 * e >= 3 * m ** 6
        assert ed <= ec <= 4 * ed and ec <= e
        total += e
        congruent += ec
        direct += ed
        reflected += any(len(ors) > 1 for ors in shapes.values())
        cases += 1
    assert total > congruent > direct
    print("profile cases, collinear triples, cases with reflected shapes:",
          cases, collinear, reflected)
    print("profile, congruent and direct energies:", total, congruent, direct)

def fibers():
    # Complex-affine inverse frames y = beta*w + p_i with exact
    # rational real/imaginary coordinates. Check center accounting,
    # both large and small fibers, and the Cauchy bounds.
    def add(x, y):
        return (x[0] + y[0], x[1] + y[1])
    def mul(x, y):
        return (x[0]*y[0] - x[1]*y[1], x[0]*y[1] + x[1]*y[0])
    def div(x, y):
        z = mul(x, (y[0], -y[1]))
        return (F(z[0], norm(y)), F(z[1], norm(y)))
    def phase(i):
        return (F(1-i*i, 1+i*i), F(2*i, 1+i*i))
    counts = Counter()
    for t in range(5, 25):
        for model in (0, 1, 2):
            q = (7, -2)
            beta = [phase(i if model != 2 else i % 5) for i in range(t)]
            base = [(-i*i-1, i+1) if model == 2 or
                    (model == 1 and i > t//2) else sub(q, mul(b, q))
                    for i, b in enumerate(beta)]
            assert len(set(base)) == t
            intersections = Counter()
            for i, j in combinations(range(t), 2):
                if beta[i] == beta[j]:
                    continue
                w = div(sub(base[j], base[i]), sub(beta[i], beta[j]))
                intersections[w] += 2
            L = 0
            for w, pairs in intersections.items():
                c = Counter(add(mul(b, w), p) for b, p in zip(beta, base))
                assert sum(a*(a-1) for a in c.values()) == pairs
                small = [a for a in c.values() if a*a <= 4*t]
                large = [a for a in c.values() if a*a > 4*t]
                E = sum(a*(a-1) for a in small)
                assert E*E <= 4*t**3
                assert sum(a*a for a in small) <= t+E
                L += sum(large)
                counts["centers"] += 1
                counts["pairs"] += pairs
                counts["large"] += len(large)
            assert 3*L <= 4*t
            counts["classes"] += 1
    print("frame classes, centers, ordered rotating pairs, large fibers:",
          *(counts[k] for k in ("classes","centers","pairs","large")))

def shells():
    # The noncentral target cap must include every occupied shell, not
    # only the generating one. Check all subsets of three concentric shells.
    origin = (0, 0)
    P = [(x, y) for x in range(-2, 3) for y in range(-2, 3)
         if x*x + y*y in (1, 2, 4)]
    configs = richcases = richpairs = 0
    for mask in range(1, 1 << len(P)):
        base = [p for i, p in enumerate(P) if mask >> i & 1]
        k = len({norm(p) for p in base})
        for extra in ([], [origin]):
            A = base + extra
            n = len(A)
            mu = Counter(dist(p, q) for p, q in combinations(A, 2))
            rich = {d for d in mu if mu[d] > n}
            for p in base:
                r = Counter(dist(p, q) for q in base if p != q)
                assert max(r.values(), default=0) <= 2*k
                assert len(r.keys() - rich)*2*k >= n-2-2*k*len(rich)
            bad = sum(mu[d] for d in rich)
            assert bad <= k*n*len(rich)+n
            configs += 1
            richcases += bool(rich)
            richpairs += bad
    assert richcases > 0
    print("shell subsets, rich cases, rich pairs:", configs, richcases, richpairs)

def margins():
    for n in range(2, 10002):
        R = F((n-1)**2,8)+1
        assert (R-1)**2 + F((n-1)**2, 4) <= R**2
    assert F(63,64)**2 > F(1,2)
    print("line obstruction sizes, circle-fraction strict margin:", 10000, "OK")

if __name__ == "__main__":
    assert __debug__, "run with assertions enabled"
    geometric()
    profiles()
    fibers()
    shells()
    margins()
