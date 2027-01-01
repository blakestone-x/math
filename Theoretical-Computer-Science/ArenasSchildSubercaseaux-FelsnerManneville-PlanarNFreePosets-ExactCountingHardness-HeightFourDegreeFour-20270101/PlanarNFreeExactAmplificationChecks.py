#!/usr/bin/env python3
"""Exact finite diagnostics for planar N-free amplification. Python stdlib."""
from fractions import Fraction
from functools import lru_cache
from itertools import permutations
from math import factorial
from collections import defaultdict, deque
def make(triples, q, mode):
    n=len(triples); U=sorted(set().union(*map(set,triples)))
    pred=[0]*n; inc={u:[] for u in U}; stems=[]
    def add(ps):
        k=len(pred);pred.append(sum(1<<p for p in ps));return k
    for i,ss in enumerate(triples):
        for u in ss: inc[u].append(add([i]))
    def group(ps,style):
        if style=="flat":
            for _ in range(q): add(ps)
        else:
            root=add(ps)
            if style=="star":
                for _ in range(q-1): add([root])
            else:
                # root has one child, complete binary tree on remaining nodes
                vs=[]
                for k in range(q-1):
                    vs.append(add([root if k==0 else vs[(k-1)//2]]))
    for i in range(n): group([i],"tree" if mode=="degree" else "flat")
    for u in U: group(inc[u],"flat" if mode=="old" else "tree" if mode=="degree" else "star")
    return pred
def ext(pred):
    # factor disconnected components (and isolated elements)
    n=len(pred); adj=[[] for _ in pred]
    for i,p in enumerate(pred):
        for j in range(n):
            if p>>j&1: adj[i].append(j);adj[j].append(i)
    seen=set(); value=Fraction(1)
    for i in range(n):
        if i in seen:continue
        C=[i];seen.add(i)
        for v in C:
            for w in adj[v]:
                if w not in seen:seen.add(w);C.append(w)
        ps=[sum((1<<j) for j,w in enumerate(C) if pred[v]>>w&1) for v in C]
        allmask=(1<<len(C))-1
        @lru_cache(None)
        def dp(mask):
            if mask==allmask:return 1
            return sum(dp(mask|(1<<j)) for j,p in enumerate(ps) if not mask>>j&1 and p&mask==p)
        value*=Fraction(dp(0),factorial(len(C)))
        dp.cache_clear()
    return int(value*factorial(n))
def source(triples,q):
    n=len(triples);U=sorted(set().union(*map(set,triples)))
    p=[0]*n; inc={u:[] for u in U}
    for i,ss in enumerate(triples):
        for u in ss:
            inc[u].append(len(p));p.append(1<<i)
    out=Fraction(0)
    for sig in permutations(range(len(p))):
        seen=0; good=True
        for v in sig:
            if p[v]&seen!=p[v]:good=False;break
            seen|=1<<v
        if not good:continue
        marks=set(range(n))
        inv={v:i for i,v in enumerate(sig)}
        for u in U: marks.add(max(inc[u],key=inv.get))
        z=1; C=0
        for j,v in enumerate(reversed(sig),1):
            C+=v in marks;z*=j+q*C
        out+=Fraction(1,z)
    return out
def rooted_factor(q):
    par=[-1]+[0 if k==0 else 1+(k-1)//2 for k in range(q-1)]
    size=[1]*q
    for k in range(q-1,0,-1):size[par[k]]+=size[k]
    z=1
    for t in size:z*=t
    return Fraction(1,z)
def check_graph(pred,mode):
    n=len(pred);succ=[set() for _ in pred];adj=[set() for _ in pred];height=[1]*n
    for i,p in enumerate(pred):
        for j in range(i):
            if p>>j&1:succ[j].add(i);adj[i].add(j);adj[j].add(i);height[i]=max(height[i],height[j]+1)
    # check no induced Hasse N by stronger shared-successor property.
    for i in range(n):
        for j in range(i):
            assert not (succ[i]&succ[j]) or succ[i]==succ[j]
    assert max(height)<=4 if mode=="height" else max(map(len,adj))<=4
    for i in range(n):
        color={i:0};Q=[i]
        for j in Q:
            for k in adj[j]:
                if k not in color:color[k]=1-color[j];Q.append(k)
                else:assert color[k]!=color[j]
        # shortest cycle through i, by detaching incident edge for BFS
        for j in adj[i]:
            dist={i:0};q=deque([i])
            while q:
                u=q.popleft()
                for v in adj[u]:
                    if {u,v}=={i,j}:continue
                    if v not in dist:dist[v]=dist[u]+1;q.append(v)
            if j in dist:assert dist[j]+1>=8
def run():
    cases=[[(0,1,2)],[(0,1,2),(0,1,2)],[(0,1,2),(0,1,3)],[(0,1,2),(2,3,4)],[(0,1,2),(3,4,5)]]
    checks=0
    for triples in cases:
        for q in ((1,2,3,4) if len(triples)==1 else (1,2)):
            n=len(triples);m=len(set().union(*map(set,triples)))
            f=source(triples,q)
            P=make(triples,q,"old");N=len(P)
            assert Fraction(ext(P),factorial(N))==f;checks+=1
            H=make(triples,q,"height")
            assert Fraction(ext(H),factorial(N))*q**m==f;check_graph(H,"height");checks+=1
            T=make(triples,q,"degree");c=rooted_factor(q)
            assert Fraction(ext(T),factorial(N))/c**(n+m)==f;check_graph(T,"degree");checks+=1
    print(f"PASS {checks} exact normalized count comparisons; N-free, height/degree, bipartite and girth checks")
if __name__=="__main__":run()
