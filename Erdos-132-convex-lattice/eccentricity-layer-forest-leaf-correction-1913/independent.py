#!/usr/bin/env python3
"""Independent exact checks for the low-component and global profile bounds."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product


def exact_eight():
    # x=sqrt(3), y=sqrt(4-3*x/2). Represent sites doubled, coordinates
    # A+B*x and C+D*y. Squared distance is a linear form in 1,x,y.
    x0,x1=F(1732,1000),F(1733,1000)
    y0,y1=F(1183,1000),F(1185,1000)
    assert x0*x0<3<x1*x1
    assert y0*y0<4-3*x1/2<4-3*x0/2<y1*y1
    nodes=[(s,0,0,0) for s in (-1,1)]
    nodes+=[(-s,s,t,0) for s,t in product((-1,1),repeat=2)]
    nodes+=[(0,0,-s,2*s) for s in (-1,1)]
    def bounds(f):
        vals=[f[0]+f[1]*x+f[2]*y for x,y in product((x0,x1),(y0,y1))]
        return min(vals),max(vals)
    def distance(i,j):
        A,B,C,D=[F(s-t,2) for s,t in zip(nodes[i],nodes[j])]
        return (A*A+3*B*B+C*C+4*D*D, 2*A*B-3*D*D/2, 2*C*D)
    D2,L2,d2=(17,-6,-4),(5,-2,0),(1,0,0)
    assert bounds(D2)[0]>bounds(L2)[1] and bounds(L2)[0]>1
    parts={D2:set(),L2:set(),d2:set()}
    for i,j in combinations(range(8),2):
        f=distance(i,j)
        if f in parts:
            parts[f].add((i,j))
        else:
            assert 0<bounds(f)[0]<=bounds(f)[1]<1
    assert parts[D2]=={(6,7)}
    assert parts[L2]=={(2,5),(3,4),(2,7),(4,7),(3,6),(5,6)}
    assert parts[d2]=={(0,1),(0,4),(0,5),(1,2),(1,3),(2,3),(4,5)}
    return [len(p) for p in parts.values()]


def dist(x,y):
    return (x[0]-y[0])**2+(x[1]-y[1])**2


def check(S,c):
    n=len(S)
    V=set(range(n))
    D=[[dist(x,y) for y in S] for x in S]
    ecc=[max(row) for row in D]
    levels=sorted({D[i][j] for i,j in combinations(V,2)},reverse=True)
    def hull(i):
        x,y=S[i]
        return any(all((S[j][0]-x)*(S[k][1]-y)>=(S[j][1]-y)*(S[k][0]-x)
                       for k in V) for j in V-{i})
    boundary={i for i in V if hull(i)}
    for g,d in enumerate(levels):
        if not g: continue
        c["global profiles"]+=1
        adj=[{j for j in V if D[i][j]==d} for i in V]
        def count(A):
            return sum(len(adj[i]&A) for i in A)//2
        J={i for i in V if ecc[i]<=d}
        G=V-J
        T={i for i in G if adj[i]&J}
        U=G&boundary
        assert T<=U
        a,j,t,u=map(len,(G,J,T,U))
        assert count(G)*2<=g*(3*a-u)
        assert sum(len(adj[i]&J) for i in G)<=t+j
        todo=set(J)
        forest=[]
        while todo:
            tree={todo.pop()}
            while True:
                extra=todo.intersection(set.union(*(adj[i] for i in tree)))
                if not extra: break
                tree|=extra
                todo-=extra
            assert count(tree)==len(tree)-1
            forest.append(tree)
        assert 2*count(V)<=g*(3*a-u)+2*t+4*j-2*len(forest)
        if len(U)==a: assert count(V)<=(g+1)*n
        if g<2: continue
        assert 2*count(V)<=3*g*n
        B={i for i in G if ecc[i]==levels[g-1]}
        H=B|{i for i in J if adj[i]&J}
        c["tree profiles"]+=1
        trees=[tree for tree in forest if len(tree)>1]
        for tree in trees:
            c["nonsingleton trees"]+=1
            sent=sum(len(adj[i]&B) for i in tree)
            c["trees sending four"]+=int(sent==4)
            assert sent<=4
        assert all(len(adj[i]&H)<=2 for i in B)
        assert count(H)<=len(H)+len(trees)
        if len(trees) and count(H)==len(H)+len(trees):
            c["tight additive examples"]+=1
        leaves=sum(len(adj[i]&J)==1 for i in J)
        assert leaves>=2*len(trees)
        c["strict leaf savings"]+=int(leaves>2*len(trees))


if __name__=="__main__":
    if not __debug__: raise RuntimeError("assertions required")
    print("eight-site counts",exact_eight())
    S=[(0,0),(1,0),(F(99,101),F(-20,101)),(F(99,101),F(20,101)),
       (F(399,401),F(40,401)),(F(2,5),F(3,5)),(F(2,5),F(-3,5)),(F(1,2),F(1,2))]
    assert max(dist(x,y) for x in S[:5] for y in S[5:])<1
    assert sorted(dist(x,y) for x,y in combinations(S[5:],2))==[F(2,100),F(122,100),F(36,25)]
    c=Counter()
    check(S,c)
    assert c["strict leaf savings"]>0
    grid=list(product(range(4),range(3)))
    for n in range(3,len(grid)+1):
        for subset in combinations(grid,n):
            check(subset,c)
    for k in sorted(c): print(k,c[k])
    print("Finite exact diagnostics: PASS")
