"""Exact checks on pairs in a tree of disks.

Use a rational surrogate for the transition values of the smooth bump.
These checks concern support and block identities, not Fourier norm bounds.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product


def move(x, w, t):
    return tuple(a + t*b for a, b in zip(x, w))


def squared(x, y):
    return sum((a-b)**2 for a, b in zip(x, y))


def cutoff(x, c, scale):
    d = squared(x, c)/scale**2
    if d <= Q(1, 100):
        return Q(1)
    if d >= Q(1, 16):
        return Q(0)
    return (Q(1, 16)-d)/(Q(1, 16)-Q(1, 100))


def check(depth):
    lam = Q(1, 100*depth)
    rho = lam/100
    radii = [rho**i for i in range(depth)]
    axes = [(1, 0), (Q(3, 5), Q(4, 5)), (Q(-5, 13), Q(12, 13))]
    u = [axes[i % 3] for i in range(depth)]
    centers = {(): (Q(0), Q(0))}
    peaks = []
    samples = {}
    for i, r in enumerate(radii):
        peaks.append([])
        for parent in product((0, 1), repeat=i):
            for digit in [0, 1]:
                child = parent+(digit,)
                c = move(centers[parent], u[i], r*digit)
                centers[child] = c
                if digit:
                    peaks[i].append(c)
                # Closed boundary, just outside, varying part of a bump, far exit.
                for ratio in [lam, lam+rho, Q(3, 20), Q(1, 3)]:
                    point = move(c, (0, 1), r*ratio)
                    if ratio == lam:
                        assert squared(point, c) == (lam*r)**2
                    samples[point] = (i, ratio)
                if i+1 == depth:
                    samples[c] = None

    def labels(x):
        word = ()
        for i, r in enumerate(radii):
            hits = [b for b in (0, 1)
                    if squared(x, centers[word+(b,)]) <= (lam*r)**2]
            assert len(hits) <= 1
            if not hits:
                return word+(-1,)*(depth-i)
            word += (hits[0],)
        return word

    rows = []
    for x in samples:
        path = labels(x)
        layers = []
        gates = []
        for i, r in enumerate(radii):
            a = sum(cutoff(x, c, r) for c in peaks[i])
            if path[i] != -1:
                assert a == path[i]
                gate = cutoff(x, centers[path[:i+1]], lam*r)
            else:
                assert all(path[j] == -1 for j in range(i, depth))
                if i and path[i-1] == -1:
                    assert a == 0
                gate = Q(0)
            layers.append((-1)**i * r * a)
            gates.append(gate)
        assert sum(isinstance(z, Q) and z.denominator != 1
                   for z in [layers[i]/r for i, r in enumerate(radii)]) <= 1
        rows.append((x, path, layers, gates))

    types = Counter()
    for (x, a, f, gates), (y, b, g, _) in product(rows, repeat=2):
        if a == b:
            if -1 not in a:
                assert f == g
            else:
                i = a.index(-1)
                assert sum(f)-sum(g) == f[i]-g[i]
            types["terminal"] += 1
            continue
        i = next(j for j in range(depth) if a[j] != b[j])
        types[a[i], b[i]] += 1
        assert f[:i] == g[:i]
        tail = sum(f[i+1:])
        if a[i] < 0:
            assert tail == 0
            continue
        r = radii[i]
        c = centers[a[:i+1]]
        offset = cutoff(x, c, lam*r)-cutoff(y, c, lam*r)
        # Verify the complete rectangular identity for every matrix unit.
        assert tail*offset == tail
        assert abs(tail) <= 2*r*rho
        if b[i] >= 0:
            assert f[i]-g[i] == (-1)**i*r*(a[i]-b[i])
            w = (-u[i][1], u[i][0])
            assert abs(sum(v*(s-t) for v, s, t in zip(w, x, y))) <= 2*lam*r
        elif tail:
            assert gates[i] == 1
            types["mixed nonzero tail"] += 1
    assert types["mixed nonzero tail"]
    assert all(types[a, b] for a in [-1, 0, 1] for b in [-1, 0, 1] if a != b)
    print("Depth", depth, "points", len(rows), "ordered pairs", len(rows)**2,
          "mixed nonzero tails", types["mixed nonzero tail"])


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    for depth in (2, 3, 4):
        check(depth)
