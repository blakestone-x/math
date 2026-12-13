"""Exact checks for adjacent marks.  Python 3.10+, standard library."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import isqrt


def grid():
    # Input units 1/D. Square roots rounded down in units 1/R.
    N = 256
    D = 100 * 2 * N
    R = 10**10
    Q = 40 * D * R  # denominators 2, 20, D, R in Phi
    rho = F(400, 189)

    # phi_safe returns 4*Q times a lower bound for the score.
    def phi_safe(x, y):
        sx = isqrt(x * R * R // D)
        sy = isqrt(y * R * R // D)
        return sum(w * (x * min(4 * sy, l * R)
                        + y * min(4 * sx, l * R)
                        - min(4 * D, l * x) * R
                        - min(4 * D, l * y) * R)
                   for l, w in ((4, 22), (5, 23)))

    minima = []
    for j in range(120, 501):
        a = 2 * N * j
        # s in units 1/1600
        slope = max(0, min(18 * (j - 212), 9 * (j - 156)))
        assert 4 * Q % (1600 * D) == 0
        slope_units = slope * (4 * Q // (1600 * D))
        knots = [min(l, a - l) for l in (D, 4 * D // 5)]
        intercept = min(phi_safe(z, a-z) - slope_units*z for z in knots)
        trapezoids = 0
        for k in range(N+1):
            x = k * j
            score = phi_safe(x, a-x)
            if not k % 64:
                X, Y = F(x, D), F(a-x, D)
                u = F(isqrt(X.numerator * R**2 // X.denominator), R)
                v = F(isqrt(Y.numerator * R**2 // Y.denominator), R)
                test = sum(w * (X * min(l, v) + Y * min(l, u)
                                - min(1, l*X) - min(1, l*Y))/2
                           for l, w in ((F(1), F(11, 10)), (F(5, 4), F(23, 20))))
                assert F(score, 4*Q) == test
            bound = min(score, intercept + slope_units*x)
            trapezoids += (1 if k in (0, N) else 2) * bound
        margin = F(trapezoids, 2*N*4*Q) - F(j, 100) + rho
        minima.append((margin, j))
        assert margin > F(1, 10000)
    print("certificate grid", len(minima), "by", N+1, "vertices", len(minima)*(N+1))
    print("minimum certified mesh margin", min(minima)[0], "at a =", F(min(minima)[1], 100))
    print("interpolation penalty", F(1, 40000))
    w, L = F(9, 4), F(203, 80)
    z = F(6, 5)
    assert w*F(4, 15)*z - L*z/2 > z-rho  # sqrt(z)>1
    assert w*F(2, 5)*z < L/2+1  # sqrt(z)<z
    assert L*5/2-w-(F(11, 10)+F(23, 20)*F(5, 4)**3)/3 > 5-rho
    assert 4/rho == F(189, 100) and 24/rho == F(567, 50)
    print("edge and failure multipliers", 4/rho, 24/rho)


def words():
    counts = Counter()
    for w in product((-1, 0, 1), repeat=12):
        marks = [j for j in range(12) if w[j]]
        if all((j-i) % 12 == 1 and (w[i], w[j]) == (1, -1)
               for i in marks for j in marks if 1 <= (j-i) % 12 <= 6):
            counts[len(marks)] += 1
            pairs = sum((w[i-1], w[i]) == (1, -1) for i in marks)
            assert int(bool(marks)) == len(marks) - pairs
    assert counts == {0: 1, 1: 24, 2: 12}
    print("signed words", 3**12, "surviving by number of marks", sorted(counts.items()))


def cage():
    # The LCF array is from MathWorld, "Tutte 12-Cage".
    shifts = [17, 27, -13, -59, -35, 35, -11, 13, -53, 53, -27, 21, 57, 11,
              -21, -57, 59, -17] * 7
    n = len(shifts)
    labels = [dict() for _ in range(n)]
    for i, jump in enumerate(shifts):
        labels[i][(i + 1) % n] = i % 2
        labels[i][(i - 1) % n] = 1 - i % 2
        labels[i][(i + jump) % n] = 2
    for i, v in enumerate(labels):
        assert set(v.values()) == {0, 1, 2}
        assert all(labels[j][i] == e and (i-j) % 2 for j, e in v.items())
    # Enumerate all directed simple paths through length seven.
    paths = [[(x,) for x in range(n)]]
    for step in range(1, 8):
        row = [p+(z,) for p in paths[-1] for z in labels[p[-1]] if z not in p]
        assert len(row) == 3*n*2**(step-1)
        paths.append(row)
    # No cycle of length 2j<12 can have two distinct j-paths between
    # its opposite vertices. An independent check uses all path endpoints.
    for row in paths[1:6]:
        assert len({(p[0], p[-1]) for p in row}) == len(row)
    fives = {(p[0], p[-1]): p for p in paths[5]}
    cycles = set()
    for p in paths[7]:
        q = fives.get((p[-1], p[0]))
        if q and not set(p).intersection(q[1:-1]):
            cycles.add(p + q[1:-1])
    assert len(cycles) == 24*1008
    assert {c[1:]+c[:1] for c in cycles} == cycles
    assert {c[::-1] for c in cycles} == cycles
    print("cage", n, "vertices, directed rooted C12", len(cycles))
    return labels, paths, cycles


def formal_marks(labels, paths, cycles, E, Fset, fraction):
    # Build branches by matching available starting and ending edges.
    # The same pairing in reverse is used on the reversed interior.
    triples = set()
    branches = set()
    for a,b,c,p in paths[3]:
        if labels[a][b] in E and labels[b][c] in Fset and labels[c][p] == labels[a][b]:
            triples.add((a,b,c,p))
            if a < p:
                xs = sorted(set(labels[a]) - {b})
                ys = sorted(set(labels[p]) - {c})
                for x,y in list(zip(xs, ys))[:fraction]:
                    branch = (x,a,b,c,p,y)
                    branches.update((branch, branch[::-1]))
    marks = {p[:-1] for p in branches}
    rev = {p[::-1] for p in marks}
    assert len(marks) == len(branches) and not rev & marks
    assert all(p[1:] in triples for p in marks)
    k = Counter(p[1:] for p in marks)
    assert set(k.values()) == {fraction}
    assert all(k[t] == k[t[::-1]] for t in triples)
    if fraction == 2:
        assert marks == {p for p in paths[4] if p[1:] in triples}
    compatible = [p for p in paths[5] if p[:-1] in marks and p[1:] in rev]
    assert len(compatible) == sum(x*x for x in k.values())
    # No ten-cycle exists, so 'branches' are formal marks only.
    completions = Counter(c[:6] for c in cycles)
    assert set(completions.values()) == {4} and set(completions) == set(paths[5])
    pairs = Counter()
    for c in cycles:
        s = c+c
        pos = [1 if s[j:j+5] in marks else -1 if s[j:j+5] in rev else 0
               for j in range(12)]
        if pos[0] and pos[1] and pos[:2] == [1, -1]:
            pairs['adjacent'] += 1
        pairs['total'] += int(any(pos))
        pairs['first'] += bool(pos[0])
        if fraction == 2:
            assert all(pos[(j+sign) % 12] == -sign
                       for j,sign in enumerate(pos) if sign)
    assert pairs['adjacent'] == 4*len(compatible)
    assert pairs['first'] == 2*8*len(marks)
    # Exact traces for all four sign pairs and three possible gaps.
    n = len(labels)
    def matrix(row):
        a = [Counter() for _ in range(n)]
        for p in row:
            a[p[0]][p[-1]] += 1
        return a
    def extend(a):
        out = [Counter() for _ in range(n)]
        for i,d in enumerate(a):
            for j,m in d.items():
                for u in labels[j]:
                    out[i][u] += m
        return out
    matrices = {}
    for s,row in ((1,marks),(-1,rev)):
        seq = [matrix(row)]
        for _ in range(4):
            seq.append(extend(seq[-1]))
        matrices[s] = seq
    total = cycles_total = 0
    for s,t in product((1,-1), repeat=2):
        for j in (0,1,2):
            a = matrices[s][j]
            b = matrices[t][4-j]
            trace = sum(m*b[y][x] for x,d in enumerate(a) for y,m in d.items())
            seen = sum(c[:5] in (marks if s>0 else rev) and
                       c[4+j:9+j] in (marks if t>0 else rev) for c in cycles)
            assert trace >= seen
            total += trace
            cycles_total += seen
    print("formal marks", len(marks), "occupancy", fraction, "adjacent windows",
          len(compatible), "rooted cycles hit", pairs['total'],
          "separated pairs", cycles_total, "trace bound", total)


if __name__ == "__main__":
    assert __debug__, "enable Python assertions"
    grid()
    words()
    data = cage()
    for E, Fset in (({0},{2}), ({0,1},{2}), ({2},{0,1})):
        for k in (1,2):
            formal_marks(*data, E, Fset, k)
