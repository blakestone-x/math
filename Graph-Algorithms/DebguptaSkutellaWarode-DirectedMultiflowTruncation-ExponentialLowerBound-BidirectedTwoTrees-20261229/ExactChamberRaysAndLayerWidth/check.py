#!/usr/bin/env python3
"""Exact supplementary signed threshold decomposition on small random multigraphs."""
from collections import defaultdict
from random import Random

# Arc identities are (u,v,parallel-index); length data integers.

def paths(E,s,t):
    if s==t:return [()]
    direct=[(e,) for e in E if e[0]==s and e[1]==t]
    two=[(e,f) for e in E for f in E if e[0]==s and e[1]==f[0] and f[1]==t]
    return direct+two

def plen(P,v):return sum(v[e] for e in P)

def decompose(ell, L, R):
    bundles=defaultdict(list)
    for e in ell:bundles[e[:2]].append(e)
    base={p:min(ell[e] for e in B) for p,B in bundles.items()}
    pieces=[]
    def add(k, supp):
        if k:pieces.append((k,set(supp)))
    for p,B in bundles.items():
        for e in B:add(ell[e]-base[p],{e})
    # Work on the collapsed graph, lifting each subset to all parallel copies.
    def pair(k, ps):add(k,{e for p in ps for e in bundles[p]})
    X={};Y={}
    for s in L:
        ps=[(s,j) for j in (0,1) if (s,j) in base]
        if len(ps)==2:
            p,q=ps;pair(min(base[p],base[q]),ps)
            X[s]=base[p]-base[q]
        else:
            for p in ps:pair(base[p],ps)
    for t in R:
        ps=[(j,t) for j in (0,1) if (j,t) in base]
        if len(ps)==2:
            p,q=ps;pair(min(base[p],base[q]),ps)
            Y[t]=base[q]-base[p]
        else:
            for p in ps:pair(base[p],ps)
    vals=list(X.values())+list(Y.values())
    for sign in (1,-1):
        prev=0
        for thresh in sorted(set(sign*v for v in vals if sign*v>0)):
            ps=[]
            for s,x in X.items():
                if sign*x>=thresh:ps.append((s,0 if sign==1 else 1))
            for t,y in Y.items():
                if sign*y>=thresh:ps.append((1 if sign==1 else 0,t))
            pair(thresh-prev,ps);prev=thresh
    return pieces

def main():
    rng=Random(129138000)
    count=0
    for _ in range(2000):
        L=list(range(2,rng.randrange(3,7)))
        R=list(range(7,rng.randrange(8,12)))
        allps=[(s,j) for s in L for j in (0,1)]+[(j,t) for j in (0,1) for t in R]
        ell={(u,v,i):rng.randrange(8) for u,v in allps for i in range(rng.randrange(3))}
        E=list(ell);pieces=decompose(ell,L,R)
        assert all(sum(k for k,S in pieces if e in S)==w for e,w in ell.items())
        # Check every originally shortest connector/path of every reachable pair.
        # Thus accommodates arbitrary choice including all original ties.
        for s in L+[0,1]:
            for t in [0,1]+R:
                if s==t:continue
                P=paths(E,s,t)
                if not P:continue
                d=min(plen(p,ell) for p in P)
                shortest=[p for p in P if plen(p,ell)==d]
                for p in shortest:
                    for _,S in pieces:
                        assert sum(e in S for e in p)==min(sum(e in S for e in q) for q in P)
                        count+=1
    print("PASS: 2000 multigraphs; exact reconstruction and",count,"selected-shortest binary-summand comparisons.")
if __name__=="__main__":main()
