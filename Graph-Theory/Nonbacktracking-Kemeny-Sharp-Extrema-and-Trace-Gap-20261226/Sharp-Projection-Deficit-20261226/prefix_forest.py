"""Exact arc checks and fixed equal-output prefix dynamic program. Python and SymPy."""
from collections import Counter
from functools import cache
from sympy import Rational as Q, Matrix, eye, ones


def penalty(k):
    return Q((k - 2) * (k - 3), 6 * k)


def direct(tree):
    """Verify an ordinary tree with each leaf serving as a triangle attachment."""
    degree = Counter(v for e in tree for v in e)
    attachments = {v for v in degree if degree[v] == 1}
    t = len(attachments)
    edges, tips = tree[:], set()
    j = max(degree) + 1
    for v in sorted(attachments):
        edges.extend([(v, j), (j, j + 1), (j + 1, v)])
        tips.update((j, j + 1))
        j += 2
    d = Counter(v for e in edges for v in e)
    n, N = len(d), sum(d.values())
    arcs = edges + [(j, i) for i, j in edges]
    U = ones(N, N) / N
    P = Matrix([[Q(int(j == k and i != l), d[j] - 1) for k, l in arcs] for i, j in arcs])
    Z = (eye(N) - P + U).inv(method='DM') - U
    gap = 0
    for v in sorted(d):
        S = [i for i, (a, b) in enumerate(arcs) if a == v]
        A = [i for i in range(N) if i not in S]
        E = (eye(len(A)) - P.extract(A, A)).inv(method='DM') * ones(len(A), 1)
        g = d[v] * sum(E) / N**2 - sum(Z.extract(S, S)) / d[v]
        gap += g
        if v in attachments:
            assert g == Q(2, 3) * (1 - Q(9, N))**2
        elif v in tips:
            assert g == Q(1, 2 * N**2)
    rhs = Q(2 * t + 1, 3) + Q(6 * t - 1, N) - Q(13 * t, N**2)
    rhs += sum(penalty(a) for a in degree.values() if a >= 3)
    for e in tree:
        C = {e[0]}
        for _ in range(n):
            C |= {j for i, j in arcs if i in C and (i, j) != e}
        mu = Q(sum(d[i] for i in C), N)
        rhs += 2 * mu * (1 - mu)
    assert Q(n, 2) - gap == rhs
    print(f'{n} vertices, {t} triangles, D = {rhs}')


def prefix(a):
    """Optimal prefix for a leaves of equal asymptotic mass 1/a."""
    @cache
    def forest(j, m):
        if m == 1:
            return (branch(j)[0], (j,))
        return min((branch(i)[0] + forest(j - i, m - 1)[0],
                    (i,) + forest(j - i, m - 1)[1]) for i in range(1, j - m + 2))

    @cache
    def branch(j):
        if j == 1:
            return (0, ())
        root = j == a
        value, _, children = min((forest(j, m)[0] + penalty(m + int(not root))
                                  + Q(2 * j * (a - j), a * a),
                                  -m, forest(j, m)[1]) for m in range(2, j + 1))
        return value, children

    v, children = branch(a)
    return v, children, {j: branch(j)[1] for j in set(children)}


if __name__ == "__main__":
    assert 17**1632 < 2**6673
    for i in (1, 2, 3, 5):
        direct([(j, j + 1) for j in range(i)])
    direct([(0, 1), (0, 2), (0, 3)])
    direct([(0, 1), (0, 2), (0, 3), (0, 4), (4, 5), (4, 6)])
    direct([(0, 1), (0, 2), (0, 3), (0, 4), (4, 5), (5, 6), (5, 7), (7, 8)])
    best, shape, branches = prefix(32)
    print(f'Exact optimal equal-output prefix with 32 terminals: {best}, {shape}, {branches}')
    assert shape == (2,) + (3,) * 10
    assert branches == {2: (1, 1), 3: (1, 1, 1)}
    assert penalty(16) + Q(30, 16) - best == Q(85, 2816)
    assert 2 * 3 + Q(4, 16) - 2 - penalty(16) == Q(113, 48)
