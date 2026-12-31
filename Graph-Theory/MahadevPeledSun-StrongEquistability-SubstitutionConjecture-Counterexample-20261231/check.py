#!/usr/bin/env python3
"""Exact independent certificate for the 44-vertex seed and 45-vertex failure."""
from fractions import Fraction as F
from itertools import combinations, product
from collections import deque

def edge(a,b): return tuple(sorted((a,b)))

P=tuple(range(5)); N=tuple(range(5,9)); Z=tuple(range(9,20))
e=(0,1)
E0=[e]+[edge(p,n) for p in range(2,5) for n in N]+[(0,5),(0,6),(1,7),(1,8)]
EZ=sorted({edge(9+i,9+(i+d)%11) for i in range(11) for d in (1,3)})
EA=[(p,9+p) for p in P]
E=E0+EZ+EA
assert len(E)==44==len(set(E))
def graph_check(V,E):
    S={edge(*f) for f in E}
    for a,b,c in combinations(V,3):
        assert not {edge(a,b),edge(a,c),edge(b,c)}<=S
    assert min(sum(v in f for f in E) for v in V)>=2
graph_check(range(20),E)
weights={f:(190 if f==e else 103 if f[0]<2 else 99) for f in E0}
weights.update({edge(9+i,9+(i+1)%11):(102 if i in (5,7,9) else 98) for i in range(11)})
weights.update({edge(9+i,9+(i+3)%11):100 for i in range(11)})
weights.update({f:4 for f in EA})
assert set(weights)==set(E) and min(weights.values())>0
assert all(sum(weights[f] for f in E if v in f)==400 for v in range(20))

def potentials(V,E,T):
    # Propagate each potential as sign * t + integer const along a spanning tree.
    # An odd-cycle edge uniquely fixes t; all remaining edge equations are checked.
    Nbr={v:[] for v in V}
    for u,v in E:
        s=int((u,v) in T)
        Nbr[u].append((v,s)); Nbr[v].append((u,s))
    root=V[0]; expr={root:(1,0)}; Q=deque([root])
    while Q:
        u=Q.popleft();a,b=expr[u]
        for v,s in Nbr[u]:
            if v not in expr: expr[v]=(-a,s-b); Q.append(v)
    assert len(expr)==len(V)
    t=None
    for u,v in E:
        a,b=expr[u];d,f=expr[v];rhs=int((u,v) in T)-b-f
        if a+d:
            q=F(rhs,a+d)
            if t is not None and q!=t:return None
            t=q
        elif rhs:return None
    assert t is not None
    A={v:a*t+b for v,(a,b) in expr.items()}
    assert all(A[u]+A[v]==int((u,v) in T) for u,v in E)
    return A

def local_states(V,E,local_weights):
    ans=[]; tested=0
    for r in range(len(E)+1):
        if r*min(local_weights.values())>4:break
        for T in combinations(E,r):
            if sum(local_weights[f] for f in T)>4:continue
            tested+=1
            TT=set(T);A=potentials(V,E,TT)
            if A is not None:
                assert sum(A.values())==F(sum(local_weights[f] for f in T),4)
                ans.append((TT,A))
    return ans,tested
S0,t0=local_states(P+N,E0,{f:2 if f==e else 1 for f in E0})
SZ,tZ=local_states(Z,EZ,{f:1 for f in EZ})
stars={frozenset(f for f in E if v in f) for v in range(20)}
valid=set()
for (T0,A0),(TZ,AZ) in product(S0,SZ):
    A=A0|AZ
    if sum(A.values())>1:continue
    vals={f:A[f[0]]+A[f[1]] for f in EA}
    if any(x not in (0,1) for x in vals.values()):continue
    T=frozenset(T0|TZ|{f for f,x in vals.items() if x==1})
    if T:valid.add(T)
assert valid==stars

# Explicit linear identity: sum P incidence equations minus sum N equations.
coeff={f:sum(v in f for v in P)-sum(v in f for v in N) for f in E}
assert coeff=={f:(2 if f==e else 1 if f in EA else 0) for f in E}
assert len(P)-len(N)==1
# In the complement line graph, disjoint H-edges are adjacent; twins are adjacent.
G={edge(i,j) for i,j in combinations(range(len(E)),2) if not set(E[i])&set(E[j])}
idx=E.index(e); twin=len(E)
Gprime=G|{edge(idx,twin)}|{edge(i,twin) for i in range(len(E)) if edge(i,idx) in G}
assert edge(idx,twin) in Gprime
Tprime={idx,twin}|{E.index(f) for f in EA}
assert len(Tprime)==7 and any(set(f)<=Tprime for f in Gprime)
print(f"PASS H_vertices={20} G_vertices={len(E)} substituted={len(E)+1} local_subsets={t0+tZ} local_states={len(S0)}x{len(SZ)} constant_subsets={len(valid)} certificate_size={len(Tprime)}")
