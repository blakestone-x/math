"""Numerical target correction test using NumPy and NetworkX.

Independently solve three systems, the killed arc hitting equations,
the centered arc inverse and the flow minimization KKT equations.
Only a floating-point diagnostic. Run with OPENBLAS_NUM_THREADS=1.
"""
import networkx as nx
import numpy as np


def check_graph(graph):
    n = len(graph)
    edges = list(graph.edges)
    m = len(edges)
    N = 2*m
    d = np.array([graph.degree(i) for i in range(n)])
    pi = d/N
    arcs = edges+[(j,i) for i,j in edges]
    J = np.eye(n)[[i for i,j in arcs]]
    A = J.T/d[:,None]
    B = (J[:m]-J[m:]).T
    P = np.array([[(j == k and i != l)/(d[j]-1) for k,l in arcs]
                  for i,j in arcs])
    diag = np.diag(A@(np.linalg.inv(np.eye(N)-P+1/N)-1/N)@J)

    def solve(w):
        r = abs(B).T@w
        rhs = np.vstack((np.zeros((m,n)),(pi[:,None]-np.eye(n))[:-1]))
        # Delete one redundant divergence equation and fix the dual gauge.
        x = np.linalg.solve(np.block([[np.diag(r),B[:-1].T],
                                      [B[:-1],np.zeros((n-1,n-1))]]), rhs)[:m]
        return r, x

    w = .5-1/d
    r, x = solve(w)
    for t in range(n):
        mask = J[:,t] == 0
        hit = pi[t]*np.linalg.solve((np.eye(N)-P)[mask][:,mask],
                                    np.ones(mask.sum())).sum()/N
        gap = hit-diag[t]
        ww = w.copy()
        ww[t] = .5
        rr, xx = solve(ww)
        star = B[t] != 0

        def var(f):
            return np.sum((f[star,t]*B[t,star]+(1-pi[t])/d[t])**2)

        formula = d[t]*(rr@xx[:,t]**2-r@x[:,t]**2)-(1-pi[t])**2/d[t]
        yield max(var(xx)-gap, gap-var(x), abs(gap-formula))


if __name__ == "__main__":
    errors = []
    graphs = 0
    for G in nx.graph_atlas_g():
        if len(G)<4 or not nx.is_connected(G):
            continue
        degrees = [G.degree(i) for i in range(len(G))]
        if min(degrees) < 2 or max(degrees) < 3:
            continue
        graphs += 1
        errors.extend(check_graph(G))
    print("graphs", graphs, "target checks", len(errors),
          "maximum discrepancy", max(errors))
    assert len(errors) == 3960 and max(errors) < 1e-11
