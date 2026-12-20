"""Exact tests for matrix.md. Python 3, no dependencies."""
from fractions import Fraction as Q
from itertools import permutations, product
from collections import Counter
from math import isqrt

if not __debug__:
    raise RuntimeError("Enable assertions")


def root(x):
    # Rational proposal from an integer square root. The final sign is exact.
    return Q(isqrt(int(x * 10**48)), 10**24)


def witness(m):
    d = [m[i][i] for i in range(3)]
    triangle = m[0][1]*m[1][2]*m[2][0]
    reverse = m[1][0]*m[2][1]*m[0][2]
    if triangle == reverse:
        return None
    a = [m[i-1][i-2]*m[i-2][i-1] for i in range(3)]
    case = 3 - a.count(0)
    L = d.copy()
    for i in range(3):
        if case == 3:
            L[i] += root(a[i-1]*a[i-2]/a[i])
        if case == 1 and a[i]:
            L[i] /= 1 + root(a[i]/(d[i-1]*d[i-2]))
        if case == 2 and not a[i]:
            L[i] *= 10**12
    # det(tL-M)=A*t**3+B*t**2+C*t+D
    A = L[0]*L[1]*L[2]
    B = -sum(d[i]*L[i-1]*L[i-2] for i in range(3))
    C = sum(L[i]*(d[i-1]*d[i-2]-a[i]) for i in range(3))
    D = sum(d[i]*a[i] for i in range(3))-d[0]*d[1]*d[2]-triangle-reverse
    delta = 18*A*B*C*D-4*B**3*D+B**2*C**2-4*A*C**3-27*A**2*D**2
    assert min(L) > 0 and delta < 0
    return case


def connected(a):
    n = len(a)
    for start in range(n):
        seen = {start}
        for _ in range(n-1):
            seen |= {j for i in seen for j, w in enumerate(a[i]) if w}
        if len(seen) != n:
            return False
    return True


def balanced(a):
    n = len(a)
    pi = {0: Q(1)}
    for _ in range(n):
        for i, j in permutations(range(n), 2):
            if i in pi and a[i][j]:
                if not a[j][i]:
                    return False
                target = pi[i]*a[i][j]/a[j][i]
                if pi.setdefault(j, target) != target:
                    return False
    assert len(pi) == n
    return True


for n, limit in [(3, 4), (4, 2)]:
    nodes = range(n)
    pairs = list(permutations(nodes, 2))
    matched, count, checks = 0, 0, Counter()
    for weights in product(range(limit), repeat=len(pairs)):
        a = [[0]*n for _ in nodes]
        for (i,j), v in zip(pairs, weights):
            a[i][j] = v
        if not connected(a):
            continue
        count += 1
        # K scaled by eight. All row sums of P are strictly below one.
        k = [[Q(8*(i==j)-a[i][j]) for j in nodes] for i in nodes]
        if n == 3:
            trials = [witness(k)]
        else:
            trials = []
            for j in nodes:
                left = [i for i in nodes if i != j]
                reduced = [[k[l][r] - k[l][j]*k[j][r]/k[j][j]
                            for r in left] for l in left]
                trials.append(witness(reduced))
        ok = balanced(a)
        assert ok == all(x is None for x in trials)
        matched += ok
        checks.update(x for x in trials if x is not None)
    print(n, "irreducible", count, "balanced", matched,
          "unbalanced", count-matched)
    print("negative cubic discriminants by number of paired edges",
          [checks[i] for i in range(4)])
