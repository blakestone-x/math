"""Exact stochastic versus electrical checks for partial forgetting.

Python 3.10+, NetworkX, SymPy. No external data.
Use python partial.py for the default fixtures or add --atlas for all
admissible graph-atlas instances on up to six vertices.
"""
from collections import Counter
from itertools import combinations
from sys import argv

import networkx as nx
from sympy import Matrix, Rational as Q, diag, eye, ones, zeros


def cycle_matrix(g, edges):
    """Oriented fundamental cycles from an arbitrary depth-first tree."""
    idx = {(u, v): i for i, (u, v) in enumerate(edges)}
    basis = nx.cycle_basis(g)
    Y = zeros(len(edges), len(basis))
    for col, c in enumerate(basis):
        for u, v in zip(c, c[1:] + c[:1]):
            if (u, v) in idx:
                Y[idx[u, v], col] = 1
            else:
                Y[idx[v, u], col] = -1
    return Y


def grounded(P, target):
    """First hit and first positive return, in physical steps."""
    outside = [i for i in range(P.rows) if i not in target]
    h = (eye(len(outside)) - P.extract(outside, outside)).inv(method="DM") * ones(len(outside), 1)
    y = ones(len(target), 1) + P.extract(target, outside) * h
    return sum(h) / P.rows, y


def trial(g, s, counts):
    n, m, N = len(g), g.size(), 2 * g.size()
    V = range(n)
    g = nx.convert_node_labels_to_integers(g)
    E = list(g.edges)
    arcs = E + [(j, i) for i, j in E]
    d = Matrix([g.degree(i) for i in V])
    assert min(d) >= 2 and max(d) >= 3 and nx.is_connected(g)
    pi = d / N
    q = [(1-s) / (k-1) for k in d]
    alpha = [v / (1+v) for v in q]
    x = s / (2-s)
    w = [(k-2+k*x)/(2*(k+(k-2)*x)) for k in d]
    assert all(w[i] == Q(1, 2) - alpha[i] for i in V)
    # Direct mixture of uniform outgoing choice and forbidden reversal.
    P = Matrix([[s / d[j] + (1-s)*int(k != i)/(d[j]-1) if j == l else 0
                 for l, k in arcs] for i, j in arcs])
    J = Matrix([[int(i == t) for t in V] for i, _ in arcs])
    A = diag(*[1/k for k in d]) * J.T
    W = ones(N, N) / N
    assert P * W == W * P == W
    Z = (eye(N) - P + W).inv(method="DM") - W
    Zv = A * Z * J
    # Test the full matrix relation for all centered arc forcings at once.
    B = eye(m).row_join(-eye(m))
    D = J.T * B.T
    R = diag(*[w[i] + w[j] for i, j in E])
    Y = cycle_matrix(g, E)
    assert D * Y == zeros(n, m-n+1)
    C = Y * (Y.T * R * Y).inv(method="DM") * Y.T
    assert all(0 <= z <= 3 for z in C.diagonal())
    I = eye(N)
    F = I - W
    H = A * Z
    X = Z - J * H
    L = diag(*[alpha[i] for i, _ in arcs])
    G = J * H - diag(*[q[i] for i, _ in arcs]) * X
    flow = B * G
    assert D * flow == J.T * F
    assert X == (I-L) * (F - B.T * flow)
    assert R * flow == D.T * H - B * L * F
    assert X * (I-J*A) == (I-L) * (I + B.T*C*B*L) * (I-J*A)
    scalar = sum((d[i]-1)*(1-alpha[i]) for i in V)
    cycle = sum((alpha[i]*(1-alpha[i]) + alpha[j]*(1-alpha[j])) * C[a, a]
                for a, (i, j) in enumerate(E))
    assert Z.trace() - Zv.trace() == scalar + cycle
    assert 0 <= cycle <= 3*n
    # One inverse computes full electrical flows for all centered forces.
    D0 = D[:-1, :]
    M = R.row_join(D0.T).col_join(D0.row_join(zeros(n-1))).inv(method="DM")
    K = M[:m, m:]
    ell = K * D0
    assert ell == eye(m) - C * R
    p = ell.diagonal()
    assert sum(p) == n-1
    G0 = K.T * R * K
    Ravg = 0
    for i, j in combinations(V, 2):
        v = (eye(n)[:, i] - eye(n)[:, j])[:-1, :]
        Ravg += d[i]*d[j]*(v.T*G0*v)[0]/N
    assert Zv.trace() == Ravg + sum(alpha[i]*(1-pi[i]) for i in V)
    assert -n <= Z.trace() - Ravg - (N-n) <= 3*n
    kh = 0
    hits_uniform = True
    for t in V:
        star = [k for k, (i, _) in enumerate(arcs) if i == t]
        h, y = grounded(P, star)
        assert sum(y) == N
        hits_uniform &= len(set(y)) == 1
        mu = pi - eye(n)[:, t]
        f = K * mu[:-1, :]
        assert D*f == mu
        a = [-D[t, e]*f[e] for e, (i, j) in enumerate(E) if t in (i, j)]
        assert min(a) >= 0 and sum(a) == 1-pi[t]
        f0 = N*(f.T*R*f)[0] + sum(alpha[i]*mu[i]**2/pi[i] for i in V)
        assert f0 == Zv[t, t]/pi[t]
        var = sum(z*z for z in a) - (1-pi[t])**2 / d[t]
        # The killed minimizer can differ by a circulation only.
        Rt = R + diag(*[alpha[t]*int(t in e) for e in E])
        ft = f - Y*(Y.T*Rt*Y).inv(method="DM")*Y.T*Rt*f
        assert h == N*(ft.T*Rt*ft)[0] + sum(alpha[i]*mu[i]**2/pi[i] for i in V if i != t)
        vt = sum(ft[e]**2 for e, edge in enumerate(E) if t in edge) - (1-pi[t])**2 / d[t]
        assert 0 <= d[t]*alpha[t]*vt <= pi[t]*(h-f0) <= d[t]*alpha[t]*var
        if s < 1:
            assert (h == f0) == (len(set(y)) == 1) == (var == 0)
        else:
            assert h == f0
        kh += pi[t]*h
        counts["targets"] += 1
    assert Ravg <= Zv.trace() <= kh <= Ravg + 2*n
    edge_test = all(p[e] == 1/d[i] + 1/d[j] - Q(2,N) for e, (i,j) in enumerate(E))
    volt = R * D.T * Matrix([1/k for k in d])
    cycle_test = Y.T * volt == zeros(Y.cols, 1)
    assert (edge_test and cycle_test) == hits_uniform
    if s == 0:
        assert edge_test == (kh == Zv.trace()) == hits_uniform
        counts["edge test positive"] += edge_test
    counts["walks"] += 1


def examples():
    yield nx.complete_graph(4)
    yield nx.complete_bipartite_graph(2, 5)
    yield nx.barbell_graph(3, 4)
    yield nx.barbell_graph(4, 1)
    yield nx.windmill_graph(3, 3)
    yield nx.cubical_graph()
    yield nx.wheel_graph(6)
    g = nx.cycle_graph(11)
    g.add_edges_from([(0, 2), (0, 5)])
    yield g


def main():
    counts = Counter()
    for g in examples():
        for s in [Q(0), Q(1,1000), Q(1,3), Q(6,7), Q(1)]:
            trial(g, s, counts)
        counts["graphs"] += 1
    print("selected examples", dict(counts), flush=True)
    if "--atlas" in argv:
        counts = Counter()
        for g in nx.graph_atlas_g():
            if (4 <= len(g) <= 6 and nx.is_connected(g)
                    and min(dict(g.degree()).values()) >= 2 and 2 * g.size() > 2 * len(g)):
                for s in [Q(0), Q(2,5), Q(1)]:
                    trial(g, s, counts)
                counts["graphs"] += 1
        print("atlas through six", dict(counts))


if __name__ == "__main__":
    main()
