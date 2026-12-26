"""Independent exact tests of the stochastic and electrical formulas.

Requires Python 3.10+, SymPy and NetworkX. No files read or downloaded.
Running python check_walk.py exercises all admissible connected atlas graphs of
order <= 6, selected larger examples, and cycles interpreted separately.
"""

from collections import Counter

import networkx as nx
from sympy import Matrix, Rational as Q, diag, eye, ones, zeros


def chain_data(G):
    """Construct the transitions on actual outgoing arcs, including the first step."""
    V = range(len(G))
    d = [G.degree(v) for v in V]
    N = sum(d)
    arcs = [(v, w) for v in V for w in sorted(G[v])]
    P = Matrix([[Q(int(w == y and v != z), d[w] - 1)
                 for y, z in arcs] for v, w in arcs])
    lift = Matrix([[int(i == v) for i in V] for v, _ in arcs])
    avg = diag(*[Q(1, k) for k in d]) * lift.T
    U = Matrix([[Q(int(w in G[v]), d[v]) for w in V] for v in V])
    assert P * ones(N, 1) == P.T * ones(N, 1) == ones(N, 1)
    return arcs, P, lift, avg, U


def arrival(P, B):
    """Ground the target states B at zero, then evaluate first positive returns."""
    n = P.rows
    A = [a for a in range(n) if a not in B]
    h = (eye(len(A)) - P.extract(A, A)).inv(method="DM") * ones(len(A), 1)
    y = ones(len(B), 1) + P.extract(B, A) * h
    return sum(h), y


def energy(G, t, killed):
    """Solve a constrained quadratic by its full stationary equations, zero ohms allowed."""
    n, m = len(G), G.size()
    N = 2 * m
    d = [G.degree(v) for v in range(n)]
    b = Matrix(d)
    b[t] -= N
    a = [0 if killed and v == t else Q(1, d[v]) for v in range(n)]
    B, R = zeros(n, m), zeros(m)
    for e, (v, w) in enumerate(G.edges()):
        B[v, e], B[w, e] = 1, -1
        R[e, e] = 1 - a[v] - a[w]
    # Fix the last ground potential at zero. The zero-resistance edges form a forest.
    C = B[:-1, :]
    H = R.row_join(C.T).col_join(C.row_join(zeros(n - 1)))
    rhs = zeros(m, 1).col_join(b[:-1, :])
    f = (H.inv(method="DM") * rhs)[:m, :]
    assert B * f == b
    cost = (f.T * R * f)[0] + sum((a[v] * b[v])**2 for v in range(n))
    return cost / N, f / N


def check_leverage(G, currents, gap, arc_correction):
    """Test the proof remainders directly against spanning-tree leverages."""
    N, n, m = 2 * G.size(), len(G), G.size()
    d = dict(G.degree())
    r = [Q(1, 2) - Q(1, d[v]) for v in range(n)]
    B, R = zeros(n, m), zeros(m)
    for e, (i, j) in enumerate(G.edges()):
        B[i, e], B[j, e] = 1, -1
        R[e, e] = r[i] + r[j]
    C = B[:-1, :]
    H = R.row_join(C.T).col_join(C.row_join(zeros(n - 1)))
    rhs = zeros(m).col_join(C)
    Hinv = H.inv(method="DM")
    leverages = (Hinv * rhs)[:m, :].diagonal()
    # Constrained inverse on circulations, independently of a cycle basis.
    diagC = Hinv[:m, :m].diagonal()
    correction = sum(Q((k-1)**2, k) for k in d.values())
    for e, (i, j) in enumerate(G.edges()):
        assert 0 <= diagC[e] <= 6
        correction += sum(Q(d[v]-1, d[v]**2) for v in (i, j)) * diagC[e]
    assert correction == arc_correction
    assert (gap == 0) == all(leverages[e] == Q(1,d[i])+Q(1,d[j])-Q(2,N)
                             for e,(i,j) in enumerate(G.edges()))
    assert sum(leverages) == n - 1
    cross = 0
    for e, (i, j) in enumerate(G.edges()):
        a, b = -currents[i][e], currents[j][e]
        assert a >= 0 and b >= 0 and a + b == leverages[e]
        cross += 2 * a * b
        if not R[e, e]:
            assert leverages[e] == 1
    slack = sum(x * (1 - x) for x in leverages) - sum(r) - Q(1, 3)
    assert slack >= 0
    assert gap <= Q(n, 2) - Q(4, 3) + Q(2*n - 1, N) - slack - cross
    h = sum(k > 2 for k in d.values())
    k = nx.number_connected_components(G.subgraph([v for v in d if d[v] == 2]))
    z = n - h - k
    if k:
        assert cross >= Q(z*z - 2*z*k, 2*N*k)
    assert h <= 1092 * slack + 2
    if h >= 2:
        assert k <= 2 * (h - 1) + 16 * slack
    else:
        assert slack == Q(k, 2) - sum(r) - Q(1, 3)



def trial(G, stats):
    n, N = len(G), 2 * G.size()
    arcs, P, lift, avg, U = chain_data(G)
    d = Matrix([G.degree(v) for v in range(n)])
    pi = d / N
    assert pi.T * U == pi.T
    if all(k == 2 for k in d):
        for t in range(n):
            h, y = arrival(P, [i for i, (v, _) in enumerate(arcs) if v == t])
            assert h / N == Q(n - 1, 2) and set(y) == {n}
        stats["cycles"] += 1
        return
    Ze = (eye(N) - P + ones(N, N) / N).inv(method="DM")
    Zv = avg * Ze * lift
    Zu = (eye(n) - U + ones(n, 1) * pi.T).inv(method="DM")
    currents = {}
    khit = 0
    uniform = True
    for t in range(n):
        h, y = arrival(P, [i for i, (v, _) in enumerate(arcs) if v == t])
        assert sum(y) == N
        hit = h / N
        projected = Zv[t, t] / pi[t] - 1
        srw = Zu[t, t] / pi[t] - 1
        full_cost, currents[t] = energy(G, t, False)
        hit_cost, _ = energy(G, t, True)
        assert projected == full_cost and hit == hit_cost
        assert projected <= hit < srw
        assert (projected == hit) == (len(set(y)) == 1)
        assert pi[t] * (hit - projected) <= (1 - 1/d[t]) * (1 - pi[t])**2
        uniform &= len(set(y)) == 1
        khit += pi[t] * hit
        stats["targets"] += 1
    assert (khit == Zv.trace() - 1) == uniform
    assert Zv.trace() - 1 <= khit < Zu.trace() - 1
    check_leverage(G, currents, khit - Zv.trace() + 1, Ze.trace() - Zv.trace())
    stats["graphs"] += 1
    stats["uniform"] += uniform
    stats["bipartite"] += nx.is_bipartite(G)
    stats["edge NB >= edge SRW"] += bool(Ze.trace() >= Zu.trace() + N - n)


def main():
    stats = Counter()
    for G in nx.graph_atlas_g():
        if 3 <= len(G) <= 6 and nx.is_connected(G) and min(dict(G.degree()).values()) >= 2:
            trial(G, stats)
    print("orders <= 6", dict(stats))
    for G in [nx.cycle_graph(9), nx.complete_bipartite_graph(2, 5),
              nx.barbell_graph(3, 4), nx.barbell_graph(4, 1), nx.cubical_graph(),
              nx.windmill_graph(3, 3), nx.barbell_graph(4, 0)]:
        trial(G, stats)
    print("including extra examples", dict(stats))


if __name__ == "__main__":
    main()
