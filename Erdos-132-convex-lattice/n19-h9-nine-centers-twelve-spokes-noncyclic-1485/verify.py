"""Diameter graphs and eight- or nine-mark assignments at nine centers."""
import sys
from collections import Counter
from itertools import combinations

H=range(9)
C=set(H)
J0={(0,8)}|{(i,i+1) for i in range(8)}
edges=list(combinations(H,2))

def pair(i,j):return min(i,j),max(i,j)
def word(*v):return ''.join(map(str,v))
def show(E):return ''.join(word(*k) for k in sorted(E)) or '-'

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        if all(sorted(G)<=sorted(pair((i*t+p)%9,(j*t+p)%9) for i,j in G) for p in H for t in (-1,1)):
            yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len(N[i])>=2 or len(N[j])>=2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def marks(G,N):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    for r in range(8,10):
     for five in combinations(cand,r):
        if not all(diagonal(e,f,G,1) for e,f in combinations(five,2)):continue
        M=set(five)
        for i in H:
            hits={sum(e)-i for e in M if i in e}
            L=sorted(hits|N[i],key=lambda j:(j-i)%9)
            if any(j in hits for j in L[1:-1]):break
        else:yield M

for G,N in graphs((),edges):
    for M in marks(G,N):
        if len(M)==9:assert len(G)==9
        if len(G)==9:
            assert G=={pair(i,(i+4)%9) for i in H}
            assert M<={pair(i,(i+3)%9) for i in H}
        print(show(G),show(M))
