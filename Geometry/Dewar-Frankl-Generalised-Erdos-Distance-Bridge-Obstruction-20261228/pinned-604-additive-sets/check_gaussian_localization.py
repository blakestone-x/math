"""Exact finite tests for gaussian-localization.md. Python 3.10+, standard library."""

from fractions import Fraction as F
from itertools import combinations

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def transpose(matrix):
    return list(zip(*matrix))


def multiply(a, b):
    cols = transpose(b)
    return [[dot(row, col) for col in cols] for row in a]


def rank(matrix):
    a = [list(row) for row in matrix]
    r = 0
    for j in range(len(a[0])):
        pivot = next((i for i in range(r, len(a)) if a[i][j]), None)
        if pivot is None:
            continue
        a[pivot], a[r] = a[r], a[pivot]
        for i in range(r+1, len(a)):
            t = a[i][j]/a[r][j]
            a[i] = [x-t*y for x, y in zip(a[i], a[r])]
        r += 1
    return r


def component(t, flip):
    # Two signed copies of K_5. One pin column is a normalized gradient.
    # The other is a circulation of weights 1/5 and 2/5. Flipping the
    # signs at vertex 0 on the short cycle preserves orthogonality to it.
    q = [x/(1+50*t*t) for x in (1-50*t*t, 4*t, -4*t, 8*t, -8*t)]
    rows = []
    endpoints = []
    for y, z in combinations(range(5), 2):
        for j in (0, 1):
            row = [F(0)]*12
            a, b = 2*y+j, 2*z+j
            row[a], row[b] = F(1, 2), F(-1, 2)
            if j == 0:
                row[10] = (q[y]-q[z])/2
            else:
                step = (z-y+2) % 5 - 2
                row[11] = F(step, 5)
                if flip and y == 0 and abs(step) == 1:
                    row[a] *= -1
            rows.append(row)
            endpoints.append((a, b))
    gram = multiply(transpose(rows), rows)
    assert all(gram[j][j] == 1 and gram[j][j ^ 1] == 0 for j in range(12))
    assert all(sum(bool(row[a] and row[b]) for row in rows) <= 4
               for a in range(10) for b in (10, 11))
    assert all(max(abs(x) for x in row[:10]) == F(1, 2) for row in rows)

    # P is the full kernel projection in the ambient column space.
    # Working in its image avoids square roots in the orthonormal basis.
    basis = [[F(j % 2 == 0) for j in range(10)]+[F(0), F(0)]]
    basis.append([sum(q)/5-q[j//2] if j % 2 == 0 else F(0)
                  for j in range(10)]+[F(1), F(0)])
    if not flip:
        basis.append([F(j % 2 == 1) for j in range(10)]+[F(0), F(0)])
    r = len(basis)
    assert rank(rows) == 12-r
    assert all(dot(u, v) == 0 for u, v in combinations(basis, 2))
    P = [[sum(v[i]*v[j]/dot(v, v) for v in basis) for j in range(12)]
         for i in range(12)]
    assert multiply(P, P) == P
    assert not any(any(row) for row in multiply(rows, P))
    # Pin equation B = -F^t A in the same ambient coordinates.
    assert multiply([row[:10] for row in gram[10:]], P[:10]) == [
        [-x for x in row] for row in P[10:]]
    pin = P[10][10]+P[11][11]
    mixed = sum(x*x for row in gram[10:] for x in row[:10])
    assert 0 < pin <= mixed <= 4
    assert all(P[2*y][2*y+1] == 0 for y in range(5))
    ranks = [sum(P[j][j] > 0 for j in (2*y, 2*y+1)) for y in range(5)]
    assert set(ranks) == {1 if flip else 2}
    weights = [P[2*y][2*y]+P[2*y+1][2*y+1] for y in range(5)]
    assert sum(weights) == r-pin and len(set(weights)) > 1
    return rows, endpoints, P, r, pin, weights


def sweep(U, weights, kept):
    # Compare the two layer integrals against the direct weighted sums.
    def inside(S):
        return [(a, b, w) for a, b, w in kept if a in S and b in S]

    prev = area = mass = best = F(0)
    for level in sorted({weights[y] for y in U}):
        S = {y for y in U if weights[y] >= level}
        count = len(inside(S))
        best = max(best, F(count, len(S)))
        area += (level-prev)*len(S)
        mass += (level-prev)*count
        prev = level
    assert area == sum(weights[y] for y in U)
    assert mass == sum(min(weights[a], weights[b]) for a, b, _ in inside(U))
    assert best*area >= mass >= 4*sum(w for _, _, w in inside(U)) > 0
    return best


def check(t, flip, T):
    rows, endpoints, P, r, pin, weights = component(t, flip)
    # Test a finite threshold T rather than rounding sqrt(8 log r).
    lo, hi = T+F(2, T), T+F(3, T)
    threshold = 1-F(1, 2*T*T)
    assert lo*threshold >= T and hi/4 <= F(T, 2)
    assert hi*hi-T*T <= F(33, 4)
    kept, selections = [], []
    energy = defect = discarded = overlap = F(0)
    ledger = [F(0)]*10
    unequal = 0
    for row, (a, b) in zip(rows, endpoints):
        x, y = row[a]**2*P[a][a], row[b]**2*P[b][b]
        d = -row[a]*row[b]*P[a][b]
        energy += x+y
        defect += x+y-2*d
        if not (min(x, y) > 0 and max(x, y) <= 4*min(x, y)
                and d > 0 and d*d >= threshold**2*x*y):
            discarded += x+y
            assert x+y <= 5*T*T*(x+y-2*d)
            continue
        w = min(x, y)
        assert w <= min(weights[a//2], weights[b//2])/4
        unequal += x != y and d*d < x*y
        kept.append((a//2, b//2, w))
        # Sum_i a_i u_i u_i^t = P diag(ledger,0,0) P.
        ledger[a] += w/P[a][a]
        # Squared projection onto each target's row space. Its two
        # ambient coordinate representatives are orthogonal here.
        projections = []
        for z in range(5):
            proj = sum(P[a][j]**2/(P[a][a]*P[j][j])
                       for j in (2*z, 2*z+1) if P[j][j])
            assert 0 <= proj <= 1
            if 16*proj <= 1:
                assert hi*hi*proj <= F(T*T, 4)
            projections.append(proj)
        assert sum(16*x > 1 for x in projections) <= 16*sum(projections)
        overlap += w*sum(projections)
        # Use the conditional mean g = lo*u_i for deterministic level tests.
        U = {z for z, p in enumerate(projections) if lo*lo*p >= T*T}
        assert a//2 in U and b//2 in U
        selections.append(U)
    assert energy == r-pin and defect == pin
    W = sum(w for _, _, w in kept)
    assert 5*W >= energy-discarded and W >= F(r, 10)
    assert unequal and discarded > 0 and max(ledger) <= 1
    # Independent trace evaluation of the weighted overlap in (6).
    trace = sum(ledger[a]*P[a][j]**2/P[j][j]
                for a in range(10) for j in range(10) if P[j][j])
    assert trace == overlap <= sum(P[j][j] > 0 for j in range(10)) <= 10
    assert (5*W+16*r*overlap)/(2048*5) <= W/4
    best = [sweep(U, weights, kept) for U in selections]
    print("rank", r, "threshold", T, "pin mass", pin, "retained", len(kept),
          "unequal nonparallel", unequal, "selected sizes", sorted(set(map(len, selections))),
          "best densities", ", ".join(map(str, sorted(set(best)))))


if __name__ == "__main__":
    for T, denominator in ((2, 100), (4, 160), (8, 360)):
        for flip in (False, True):
            check(F(1, denominator), flip, T)
    print("All finite identities and inequalities passed using rational arithmetic.")
