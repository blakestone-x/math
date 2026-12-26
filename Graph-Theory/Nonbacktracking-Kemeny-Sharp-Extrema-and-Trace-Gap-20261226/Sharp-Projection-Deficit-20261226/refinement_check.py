"""Exact independent check of the triangle-tree deficit formula.

Python 3, NetworkX and SymPy. No outside data. The test computes the
projected trace and each hit probability's time by direct arc linear
systems, independently of the electrical optimization.
"""
import networkx as nx
from sympy import Matrix, Rational as F, eye, ones, zeros


def exact_tree(T):
    leaves = [v for v in T if T.degree(v)==1]
    m = len(T)
    t = len(leaves)
    G = nx.convert_node_labels_to_integers(T)
    leaves = [v for v in G if G.degree(v)==1]
    for i, v in enumerate(leaves):
        nx.add_cycle(G,[v,m+2*i,m+2*i+1])
    n, N = len(G), 2*G.size()
    assert n==m+2*t and N==2*(n+t-1)

    # Direct arc Poisson equations with the rank-one term restored.
    arcs=list(G.to_directed().edges())
    index={a:i for i,a in enumerate(arcs)}
    P=zeros(N,N)
    starts=[[] for _ in G]
    for i,(u,v) in enumerate(arcs):
        starts[u].append(i)
        for w in G[v]:
            if w!=u:
                P[i,index[v,w]]=F(1,G.degree(v)-1)
    I=eye(N)
    W=ones(N,N)/N
    Z=(I-P+W).inv(method='DM')-W
    gap=0
    for u in G:
        S=starts[u]
        A=[i for i,(v,w) in enumerate(arcs) if v!=u]
        h=(I-P).extract(A,A).inv(method='DM')*ones(len(A),1)
        hit=sum(h)*len(S)/N**2
        projected=sum(Z.extract(S,S))/len(S)
        g=hit-projected
        if u>=m:
            assert g==F(1,2*N*N)
        gap+=g
    direct=F(n,2)-gap

    # Independent cut formula using the original expanded graph.
    X=0
    for e in list(nx.bridges(G)):
        u,v=e
        H=G.copy()
        H.remove_edge(u,v)
        mass=F(sum(G.degree(w) for w in nx.node_connected_component(H,u)),N)
        X+=2*mass*(1-mass)
    penalty=sum(F((d-2)*(d-3),6*d) for v,d in T.degree if d>=3)
    predicted=F(2*t+4,3)-F(2*m-1,N)-F(13*t,N*N)+penalty+X
    assert direct==predicted,(m,t,direct,predicted)
    return direct

if __name__=='__main__':
    cases=0
    for m in range(2,9):
        trees=list(nx.nonisomorphic_trees(m))
        for tree in trees:
            exact_tree(tree)
            cases+=1
        print(m,len(trees),'ok')
    print('Passed',cases,'unlabeled trees.')
