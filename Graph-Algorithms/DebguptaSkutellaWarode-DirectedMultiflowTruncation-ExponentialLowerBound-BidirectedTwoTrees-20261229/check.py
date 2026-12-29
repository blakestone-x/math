#!/usr/bin/env python3
"""Exact supplementary rank/path/capacity tests for the chained multiflow family."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from random import Random
import heapq


def edge(u, v):
    return tuple(sorted((u, v)))


def build(r):
    x = {i: i + 1 for i in range(-1, r + 1)}
    E, paths, symrows = set(), {}, []
    b = {}
    V = set(x.values())
    for i in range(1, r + 1):
        A = (x[i - 1], x[i])
        B = (x[i - 2], r + 2 + 2 * (i - 1), r + 3 + 2 * (i - 1))
        V.update(B)
        p, q = A
        w = Fraction(2**i, 4)
        for u in A:
            for v in B:
                e = edge(u, v)
                assert e not in b or b[e] == w
                b[e] = w
                E.add(e)
        chord = edge(p, q)
        assert chord not in b
        b[chord] = 2*w
        E.add(chord)
        paths[p,q] = [(p,q)] + [(p,v,q) for v in B]
        paths[q,p] = [tuple(reversed(P)) for P in paths[p,q]]
        for u,v in combinations(B,2):
            paths[u,v] = [(u,p,v),(u,q,v)]
            paths[v,u] = [tuple(reversed(P)) for P in paths[u,v]]
        for v in B:
            symrows.append({edge(p,v):1,edge(q,v):1,chord:-1})
        for u,v in combinations(B,2):
            symrows.append({edge(p,u):1,edge(p,v):1,edge(q,u):-1,edge(q,v):-1})
    firstB={x[-1],r+2,r+3}
    ell={}
    for u,v in E:
        for a,c in [(u,v),(v,u)]:
            L=b[edge(a,c)]+Fraction(int(c in firstB)-int(a in firstB),2)
            assert L.denominator==1 and L>=0
            ell[a,c]=int(L)
    return V,E,paths,symrows,b,ell,(x[r-1],x[r])


def rank(rows,E):
    es=sorted(E)
    A=[[Fraction(row.get(e,0)) for e in es] for row in rows]
    k=0
    for j in range(len(es)):
        p=next((i for i in range(k,len(A)) if A[i][j]),None)
        if p is None:
            continue
        A[k],A[p]=A[p],A[k]
        a=A[k][j]
        A[k]=[z/a for z in A[k]]
        for i in range(k+1,len(A)):
            if A[i][j]:
                a=A[i][j]
                A[i]=[u-a*v for u,v in zip(A[i],A[k])]
        k+=1
    return k


def dijkstra(V,ell,s):
    adj=defaultdict(list)
    for (u,v),w in ell.items():adj[u].append((v,w))
    D={s:0};Q=[(0,s)]
    while Q:
        d,u=heapq.heappop(Q)
        if d!=D[u]:continue
        for v,w in adj[u]:
            nd=d+w
            if nd<D.get(v,float('inf')):
                D[v]=nd;heapq.heappush(Q,(nd,v))
    assert len(D)==len(V)
    return D


def slack(V,ell,paths,C,Demand):
    lhs=sum(C[e]*w for e,w in ell.items())
    dd={s:dijkstra(V,ell,s) for s in {s for s,t in paths}}
    return lhs-sum(Demand*dd[s][t] for s,t in paths),dd


def main():
    rng=Random(261112330)
    num=0
    for r in range(2,21):
        V,E,paths,rows,b,ell,last=build(r)
        assert (len(V),len(E),len(paths))==(3*r+2,6*r+1,8*r)
        assert rank(rows,E)==len(E)-1
        assert all(sum(c*b[e] for e,c in row.items())==0 for row in rows)
        assert max(Counter(u for e in E for u in e).values())<=8
        T=2**(r-1);M=T-1;d=4*T
        assert max(ell.values())==T and ell[last]==T
        C=Counter()
        for Pset in paths.values():
            for P in Pset:
                C.update({e:d//len(Pset) for e in zip(P,P[1:])})
        assert set(C)==set(ell) and min(C.values())>=T
        g,dd=slack(V,ell,paths,C,d)
        assert g==0
        for (s,t),Pset in paths.items():
            assert all(sum(ell[e] for e in zip(P,P[1:]))==dd[s][t] for P in Pset)
        C[last]-=1
        assert slack(V,ell,paths,C,d)[0]==-T
        for _ in range(200):
            l={e:rng.randrange(M+1) for e in ell}
            assert slack(V,l,paths,C,d)[0]>=0
            num+=1
    print("PASS: 19 topologies (r=2..20), exact rational rank = |E_undirected|-1, all designated paths shortest, exact perturbed witness; random small-length tests:",num)


if __name__=="__main__":main()
