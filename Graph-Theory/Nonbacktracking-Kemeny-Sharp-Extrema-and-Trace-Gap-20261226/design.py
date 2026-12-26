"""Independent exact target-set and budget checks with NetworkX and SymPy."""
from itertools import combinations

import networkx as nx
from sympy import Matrix, Rational as Q, diag, eye, ones, zeros


def trial(g, targets, y):
    """The vector y gives actual probabilities of excluding reversal."""
    V, E = list(g), list(g.edges)
    arcs = E + [(j, i) for i, j in E]
    N, d = len(arcs), dict(g.degree())
    # Direct physical time with zero at every tail already in the target set.
    alive = [(i, j) for i, j in arcs if i not in targets]
    P = Matrix([[(1-y[j])/d[j] + y[j]*int(k != i)/(d[j]-1) if j == l else 0
                 for l, k in alive] for i, j in alive])
    hit = sum((eye(P.rows) - P).inv(method="DM") * ones(P.rows, 1)) / N

    # Completely separate flow computation. Target divergences are free.
    U = [i for i in V if i not in targets]
    z = {i: d[i]*y[i]/(d[i]-1+y[i]) if i in U else Q(0) for i in V}
    B = Matrix([[int(i == v)-int(j == v) for i, j in E] for v in U])
    R = diag(*[1-z[i]/d[i]-z[j]/d[j] for i, j in E])
    mu = Matrix([Q(d[i], N) for i in U])
    H = R.row_join(-B.T).col_join(B.row_join(zeros(len(U))))
    f = (H.inv(method="DM") * zeros(len(E), 1).col_join(mu))[:len(E), :]
    assert B*f == mu
    cost = sum(v*v for v in f)
    for row, i in enumerate(U):
        cost -= z[i] / d[i] * sum((B[row, e]*f[e] - Q(1, N))**2
                                  for e in range(len(E)) if B[row, e])
    assert hit == N*cost
    return hit


def main():
    count = 0
    for g in [nx.complete_bipartite_graph(2, 3), nx.barbell_graph(3, 2),
              nx.windmill_graph(2, 3)]:
        for y in [[Q(0)]*len(g), [Q(1)]*len(g), [Q(i % 4, 3) for i in g]]:
            for size in [1, 2, len(g)-1]:
                for A in combinations(g, size):
                    trial(g, A, y)
                    count += 1
    print("target sets and parameter profiles", count)
    g = nx.barbell_graph(3, 3)
    # The center is 4. The internal points 3, 5 are the eligible stars.
    for outside in [Q(0), Q(1)]:
        gains = {}
        for y1, y2 in [(Q(0), Q(0)), (Q(0), Q(1)), (Q(1), Q(0)),
                       (Q(1, 2), Q(1, 2)), (Q(1, 4), Q(3, 4))]:
            y = [outside]*len(g)
            y[3], y[5] = y1, y2
            hit = trial(g, {4}, y)
            gain = Q(16, 5) * (2*y1/(1+y1)+2*y2/(1+y2))
            assert hit == Q(69, 5)-2*outside-gain
            gains[y1, y2] = gain
        assert gains[Q(1, 2), Q(1, 2)] - gains[Q(1), Q(0)] == Q(16, 15)
        print("other exclusion probabilities", outside, "gains", gains)


if __name__ == "__main__":
    main()
