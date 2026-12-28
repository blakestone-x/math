"""Finite checks for cross-arms.md using exact integer motions and rational thresholds."""
from collections import defaultdict, Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, isqrt
from random import Random


def sub(a, b):
    return a[0]-b[0], a[1]-b[1]


def sq(x):
    return x[0]**2 + x[1]**2


def matrix(u, v, side):
    # Multiply u by an orthogonal matrix of determinant side to obtain v.
    k, j = u[0], u[1] * side
    d, c = k*v[0] + j*v[1], k*v[1] - j*v[0]
    return d, -c*side, c, d*side


def motion(x, y, u, v, side):
    # x -> y and x+u -> y+v.
    a, b, c, d = matrix(u, v, side)
    n = sq(u)
    e, f = n*y[0] - a*x[0] - b*x[1], n*y[1] - c*x[0] - d*x[1]
    assert a*d - b*c == side*n*n
    assert (a*u[0]+b*u[1], c*u[0]+d*u[1]) == (n*v[0], n*v[1])
    numerators = (a, b, c, d, e, f, n)
    factor = gcd(*numerators)
    return tuple(q//factor for q in numerators)


def matches(g, line):
    a, b, c, d, e, f, n = g
    (x, y), (z, w) = line
    return (a*x+b*y+e, c*x+d*y+f) == (n*z, n*w)


def arrangement(lines):
    points, planes = defaultdict(set), defaultdict(set)
    ordered = []
    for i, j in combinations(range(len(lines)), 2):
        x, y = lines[i]
        u, v = sub(lines[j][0], x), sub(lines[j][1], y)
        if sq(u) != sq(v):
            continue
        p, h = (motion(x, y, u, v, side) for side in (1, -1))
        points[p].update((i, j))
        planes[h].update((i, j))
        ordered.extend(((i, j, p, h), (j, i, p, h)))
    for family in (points, planes):
        assert sum(len(A)*(len(A)-1) for A in family.values()) == len(ordered)
        for g, indices in family.items():
            if len(indices) >= 9:
                assert indices == {i for i, line in enumerate(lines) if matches(g, line)}
    return points, planes, ordered


def decomposition(side, points, planes, B, N, cutoff):
    heavy = {h: A & side for h, A in planes.items() if len(A & side) > 4*N}
    assert sum(map(len, heavy.values())) <= 2*len(side)
    chosen, occurrences = {}, defaultdict(set)
    populations = Counter()
    for p, A in points.items():
        if len(A) > B:
            continue
        active = A & side
        h = max(heavy, key=lambda z: len(active & heavy[z]), default=None)
        inside = active & heavy.get(h, set())
        assert len(active - inside) == min(
            (len(active - heavy[z]) for z in heavy), default=len(active))
        name = "transverse" if len(inside) <= cutoff*len(heavy.get(h, set())) else "planar"
        for part, kind in ((inside, name), (active - inside, "residual")):
            if not part:
                continue
            if kind != "transverse" and len(part) < 2:
                kind = "small"
            for line in part:
                chosen[p, line] = (kind, h)
            populations[kind] += len(part)
            if kind == "planar":
                t = 1 << (len(part).bit_length()-1)
                assert len(heavy[h])*cutoff < 2*t
                occurrences[t].add(p)
    for t, ps in occurrences.items():
        possible = sum(len(A)*(len(A)-1) for A in heavy.values()
                       if len(A)*cutoff < 2*t)
        assert len(ps)*t*(t-1) <= possible
    return chosen, heavy, populations


def example(name, lines, small_size, caps):
    points, planes, ordered = arrangement(lines)
    S, M = set(range(small_size)), set(range(len(lines)))
    s, m = len(S), len(M)
    assert isqrt(m)**2 == m and isqrt(s)**2 == s
    totals = Counter()
    for B in caps:
        N = B + isqrt(m)
        cutoff = F(N, isqrt(m*s))
        A, HA, ca = decomposition(S, points, planes, B, N, cutoff)
        D, HD, cd = decomposition(M, points, planes, B, N, cutoff)
        totals.update(ca)
        totals.update(cd)
        charged = Counter()
        used = Counter()
        for i, j, p, hull in ordered:
            if i not in S or len(points[p]) > B or len(planes[hull]) > B:
                continue
            charged["pairs"] += 1
            a, h = A[p, i]
            b, g = D[p, j]
            if a == "transverse":
                assert j not in HA[h]
                used["first", h, j] += 1
            if b == "transverse":
                assert i not in HD[g]
                used["second", g, i] += 1
            if "transverse" in (a, b):
                charged["transverse"] += 1
            elif "small" in (a, b):
                charged["small"] += 1
            elif "planar" in (a, b):
                charged["planar"] += 1
            else:
                assert a == b == "residual"
                charged["residual"] += 1
        for (side, h, _), count in used.items():
            assert count <= cutoff * len((HA if side == "first" else HD)[h])
        assert charged["transverse"] <= 4*N*isqrt(s*m)
        assert sum(charged.values()) == 2*charged["pairs"]
        if name == "crossing":
            assert charged["planar"] >= 2*12*12
        print(name, s, m, B, len(HA), len(HD),
              *(charged[k] for k in ("pairs", "transverse", "small", "planar", "residual")))
    return totals


def differences(X, Y):
    return {sub(x, y) for x in X for y in Y}


def shared_translations():
    X = set(product(range(5), range(4)))
    Y = {(2*x, x+y) for x in range(4) for y in range(5)}
    Z = {(0, 0), (1, -1), (2, 0), (0, 2)}
    for side in (-1, 1):
        VX, VY = ({(-side*y, x) for x, y in A} for A in (X, Y))
        for A in (VX, VY):
            target = {(x+r, y+s) for x, y in A for r, s in Z}
            target.remove(min(target))
            for r, s in Z:
                overlap = len({(x+r, y+s) for x, y in A} & target)
                assert overlap >= len(A)-1
                assert (len(differences(A, target))*overlap <=
                        len(differences(A, A))*len(differences(target, target)))
            assert Z <= differences(target, A)
            assert differences(Z, A) <= differences(differences(target, A), A)
        assert len(differences(X, Y))*len(Z) <= len(differences(VX, Z))*len(differences(Z, VY))


def margins():
    for eps in [F(1), F(1, 10), F(1, 10**8)]:
        xi = min(F(1, 100), eps/20)
        terms = [F(4, 3)+5*xi/3, F(3, 2)-eps/2+xi, F(3, 2)-eps/4+3*xi/2,
                 (3-5*eps/2+xi)/2, (12-2*eps-45+xi)/2]
        assert max(terms) < F(3, 2)
    assert 4*F(3, 2)-20 <= -12
    assert 2*F(3, 2)+F(3, 2)-50 <= -45


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    print("model s m B heavy-first heavy-second pairs transverse small planar residual")
    square = list(product(range(18), repeat=2))
    lines = list(dict.fromkeys(((x, y), g(x, y)) for g in
                 (lambda x, y: (17-x, y), lambda x, y: (x, 17-y), lambda x, y: (y, x))
                 for x, y in square))[:900]
    data = example("planes", lines, 900, (5, 16, 22, 30))
    data.update(example("nested", lines, 361, (5, 25)))
    cloud = list(product(product(range(5), repeat=2), repeat=2))
    Random(11235).shuffle(cloud)
    data.update(example("pairs", cloud, 225, (3, 12)))
    # Two heavy planes share one intersection point carrying 12 lines
    # from each plane. Cross-plane pairs here survive both caps.
    mixed = [((t, 0), (t, 0)) for t in range(1, 13)]
    mixed += [((0, t), (0, t)) for t in range(1, 13)]
    mixed += [((t, t*t), (t, -t*t)) for t in range(40, 298)]
    mixed += [((t*t, t), (-t*t, t)) for t in range(400, 658)]
    mixed += [((t, 1), (t**3, 2)) for t in range(1000, 2060)]
    data.update(example("crossing", mixed, 1600, (25,)))
    print("incident lines by assigned part", sorted(data.items()))
    assert all(data[k] for k in ("transverse", "small", "planar", "residual"))
    shared_translations()
    margins()
    print("Motion incidences, transverse charges, translation sets and exponent checks passed.")
