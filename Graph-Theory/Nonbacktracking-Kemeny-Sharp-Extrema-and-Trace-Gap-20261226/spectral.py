"""Numerical stress checks of the arc spectral estimates.

Run with Python 3, NumPy, SciPy and NetworkX. All matrix norms are Euclidean.
The finite checks are diagnostics. The proof uses unit flows and a real
self-adjoint Schur complement, with no threshold for resolving eigenvalues.
"""
import os
for name in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[name] = "1"

from collections import defaultdict
import networkx as nx
import numpy as np
import scipy.linalg as la


def theta(length):
    """Three internally disjoint paths with common endpoints."""
    g = nx.Graph()
    for i in range(3):
        nx.add_path(g, ["left"] + [(i, j) for j in range(length-1)] + ["right"])
    return g


def bridge_chain(width, blocks, terminals):
    g = nx.Graph()
    previous = None
    for i, d in enumerate([terminals]+[width]*blocks+[terminals]):
        g.update(nx.complete_graph([(i, j) for j in range(d)]))
        if previous is not None:
            g.add_edge(previous, (i, 0))
        previous = (i, 1)
    return g


def graphs():
    for g in nx.graph_atlas_g():
        if 4 <= len(g) <= 6 and nx.is_connected(g):
            ds = [d for _, d in g.degree()]
            if min(ds) >= 2 and max(ds) >= 3:
                yield g
    for length in (2, 5, 9, 17, 31):
        yield theta(length)
    for k in (2, 4, 10):
        yield nx.windmill_graph(k, 3)
    for d in (3, 4):
        for k in (1, 3, 6):
            yield bridge_chain(d, k, 6)
    for k in (1, 5, 15, 30):
        yield nx.barbell_graph(5, k)
    # Long runs both starting and ending at the same branch.
    for k in (4, 11, 23):
        yield nx.compose(nx.cycle_graph(k), nx.cycle_graph([0]+list(range(k,2*k))))


def check(g, s, stats):
    g = nx.convert_node_labels_to_integers(g)
    n = len(g)
    arcs = list(g.to_directed().edges())
    N = len(arcs)
    loc = {e:i for i, e in enumerate(arcs)}
    I = np.eye(N)
    R = I[[loc[v,u] for u,v in arcs]]
    W = np.ones((N,N))/N
    U = np.zeros((N,n))
    P = np.zeros((N,N))
    for r,(u,v) in enumerate(arcs):
        U[r,u] = 1/np.sqrt(g.degree(u))
        d = g.degree(v)
        for w in g[v]:
            P[r,loc[v,w]] = s/d + (1-s)*(w != u)/(d-1)
    H = U@U.T
    K = I-H
    Q = R @ P
    Z = la.inv(I-P+W)-W
    assert la.norm(Q-Q.T)<1e-9
    assert la.norm(Q@Z-Z.T@Q)<1e-7
    assert la.norm((I-P)@Z-(I-W))<1e-7

    # Worst quotient ||(I-R)h||^2 / Re <h,(I-P)h> for all h.
    # Adding W only affects constants, annihilated by I-R.
    energy = I-(P+P.T)/2+W
    ratio = la.eigvalsh(2*(I-R), energy, subset_by_index=(N-1,N-1))[0]
    assert ratio <= 16*n*n+1e-6
    stats["reversal quotient / n^2"].append(ratio/n**2)
    if s>0:
        assert ratio <= 4/s+1e-6

    # Check eigenvalues of the ORIGINAL transition, without Z.
    ev = la.eigvals(P)
    nonreal = np.abs(ev.imag)>1e-7
    ev = np.delete(ev, np.argmin(abs(ev-1)))
    tau = 1/(1-ev.real.max())
    if nonreal.any():
        nr = ev[np.abs(ev.imag)>1e-7]
        rel = 1/(1-nr.real.max())
        assert rel <= 8*n*n+1e-6
        if s>0:
            assert rel <= 2/s+1e-6
        stats["nonreal relaxation / n^2"].append(rel/n**2)
    sv = 1/la.svdvals(I-P)[-2]
    assert np.isclose(sv,la.svdvals(Z)[0],rtol=1e-8)

    B = U.T@Z@U
    assert la.norm(B-B.T)<1e-7 and la.eigvalsh(B)[0]>-1e-7
    L = la.eigvalsh(B)[-1]
    C = K@Z@U
    D = K@Z@K
    m = la.svdvals(C)[0]
    d = la.svdvals(D)[0]
    assert la.norm(U.T@Z@K-C.T@Q)<1e-7
    assert m <= 1+N+1e-7
    invx = (2-s)/s if s>0 else np.inf
    assert m*m <= 2+4*min(invx*L,12*n*L+4*n*n)+1e-6
    assert d <= 1+3*min(n,invx)+1e-6
    err = la.svdvals(Z-U@B@U.T)[0]
    assert err <= m+d+1e-6
    assert L-1e-6 <= sv <= (L+d+np.hypot(L-d,2*m))/2+1e-6
    if L>d+2*m:
        assert tau >= L-m-1e-6
    for key,val in (("offdiagonal norm / n^2",m/n**2),
                    ("centered norm / n",d/n),
                    ("operator error / n^2",err/n**2),
                    ("|real-part relaxation - L| / n^2",abs(tau-L)/n**2),
                    ("|singular relaxation - L| / n",abs(sv-L)/n)):
        stats[key].append(val)


if __name__ == "__main__":
    stats = defaultdict(list)
    num = 0
    for graph in graphs():
        for s in (0., 1/50, 1/8, 1/3, 2/3, 1.):
            check(graph,s,stats)
            num += 1
    print(f"Passed {num} graph-parameter cases.")
    for name in sorted(stats):
        print(f"maximum {name} = {max(stats[name]):.8g}")
