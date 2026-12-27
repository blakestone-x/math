"""Finite checks for curve-pins.md. Standard library, assertions enabled.

Use integer points and exact rational direct isometries. Components are
distinct by their canonical parameters. The two complex isotropic lines
through a real point are recorded separately. All tests concern these
examples only, not the general Bezout or irreducibility arguments.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product

if not __debug__:
    raise SystemExit("Enable assertions.")

ID = (1, 0, 1)
TURNS = [(0, 1, 1), (0, -1, 1), (-1, 0, 1), (3, 4, 5), (3, -4, 5)]
AXES = [(1, 0), (0, 1), (-1, 0), (0, -1)]


def add(p, q):
    return p[0]+q[0], p[1]+q[1]


def sub(p, q):
    return p[0]-q[0], p[1]-q[1]


def dot(p, q):
    return p[0]*q[0]+p[1]*q[1]


def turn(p, u):
    a, b, d = u
    x, y = p
    return F(a*x-b*y, d), F(b*x+a*y, d)


def line(normal, offset):
    # Equation normal . X = offset, with first nonzero entry normalized.
    t = normal[0] or normal[1]
    return "line", tuple(F(a, t) for a in normal), F(offset, t)


def degree(C):
    return 2 if C[0] in ("circle", "parabola") else 1


def contains(C, p):
    kind, a, b = C
    if kind == "line":
        return dot(a, p) == b
    if kind == "isotropic":
        # (X-a.x) + sign*i*(Y-a.y) = 0 at a real point iff p=a.
        return p == a
    v = sub(p, a)
    if kind == "circle":
        return dot(v, v) == b
    assert kind == "parabola" and dot(b, b) == 1
    return dot(b, v) == (b[0]*v[1]-b[1]*v[0])**2


def image(C, u, t):
    # Under p -> u p + t. Isotropic directions are individually invariant.
    kind, a, b = C
    if kind == "line":
        n = turn(a, u)
        return line(n, b+dot(n, t))
    return kind, add(turn(a, u), t), turn(b, u) if kind == "parabola" else b


def translations(P, components, owner, D, assigned):
    q = sum(degree(owner[p]) == 2 for p in P)
    diff = {sub(y, x) for x in P for y in P}
    special = defaultdict(set)
    target_pairs = {}
    counts = Counter()
    regular = 0
    for t in diff:
        for source in components:
            if degree(source) == 1:
                continue
            dest = image(source, ID, t)
            if dest in components:
                assert target_pairs.setdefault((source, dest), t) == t
                special[source].add(t)
                continue
            for x in assigned[source]:
                y = add(x, t)
                if y in owner:
                    counts[t, source, owner[y]] += 1
                    regular += 1
    assert all(len(ts) <= D for ts in special.values())
    assert all(m <= degree(a)*degree(b) for (t, a, b), m in counts.items())
    assert max((sum(counts[t, a, b] for a, b in product(components, repeat=2))
                for t in diff), default=0) <= D*D
    assert q*(len(P)-D) <= regular <= len(diff)*D*D
    return q, len(diff), sum(len(ts) for ts in special.values())


def comparisons(P, components, owner, D, assigned):
    n = len(P)
    maps = {}
    for u in TURNS:
        a, b, d = u
        assert a*a+b*b == d*d and u != ID
        for x in P:
            t = sub(x, turn(x, u))
            maps[u, x] = ({y: add(turn(y, u), t) for y in P},
                          {C: image(C, u, t) for C in components})
    total = full = diagonal = 0
    for u, v in combinations(TURNS, 2):
        triple = {}
        bad = [Counter(), Counter()]
        direct = whole = 0
        for x in P:
            Y, A = maps[u, x]
            Z, B = maps[v, x]
            for C in components:
                if A[C] in components and B[C] in components:
                    assert triple.setdefault((C, A[C], B[C]), x) == x
            for y in P:
                if Y[y] not in owner or Z[y] not in owner:
                    continue
                direct += 1
                diagonal += x == y
                C = owner[y]
                if A[C] not in components:
                    bad[0][x, C, owner[Y[y]]] += 1
                elif B[C] not in components:
                    bad[1][x, C, owner[Z[y]]] += 1
                else:
                    # A transformed point at an intersection need not be
                    # assigned to the image component.
                    assert triple[C, A[C], B[C]] == x
                    whole += 1
        for H in bad:
            assert all(m <= degree(C)*degree(E) for (x, C, E), m in H.items())
            assert sum(H.values()) <= n*D*D
        assert whole <= sum(len(assigned[C]) for C, _, _ in triple) <= n*D*D
        assert sum(sum(H.values()) for H in bad) <= n*D*D
        assert direct == whole+sum(sum(H.values()) for H in bad)
        assert n <= direct <= 2*n*D*D
        total += direct
        full += whole
    assert diagonal == n*len(TURNS)*(len(TURNS)-1)//2
    return total, full, diagonal


def run(name, curves, box_size=5):
    D = sum(map(degree, curves))
    assert len(curves) == len(set(curves))
    hits = {p: [C for C in curves if contains(C, p)]
            for p in product(range(-box_size, box_size+1), repeat=2)}
    hits = {p: v for p, v in hits.items() if v}
    P = list(hits)
    intersections = sum(len(v) >= 2 for v in hits.values())
    assert len(P) > D and intersections
    for priority in (0, -1):
        owner = {p: v[priority] for p, v in hits.items()}
        assigned = {C: [p for p in P if owner[p] == C] for C in curves}
        q, diff, shifts = translations(P, curves, owner, D, assigned)
        total, full, diagonal = comparisons(P, curves, owner, D, assigned)
        assert total > diagonal and full
        print(name, "first" if priority == 0 else "last",
              D, len(P), intersections, q, diff, shifts, total, full, diagonal)


if __name__ == "__main__":
    print("family assignment D n shared q differences translations Q full diagonal")
    grid = [line(n, c) for n in AXES[:2] for c in (-2, 0, 2)]
    pencil = [line(n, 0) for n in ((1, 0), (0, 1), (1, 1), (1, -1), (3, 4), (4, -3))]
    circles = [("circle", h, 5) for h in [(0, 0), *[(2*x, 2*y) for x, y in AXES]]]
    parabolas = [("parabola", (0, 0), n) for n in AXES]
    isotropic = [("isotropic", (0, 0), sign) for sign in (-1, 1)]
    run("parallel", grid)
    run("concurrent", pencil)
    run("translated", circles+[("circle", (1, 2), 5)])
    run("mixed", isotropic+grid+circles[:2]+parabolas)
    print("PASS")

