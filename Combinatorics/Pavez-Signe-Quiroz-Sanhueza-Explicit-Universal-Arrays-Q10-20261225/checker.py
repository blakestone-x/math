#!/usr/bin/env python3
"""Exact deterministic balanced ownership regression (no external packages)."""
from collections import deque
from itertools import product
from random import Random
from fractions import Fraction

def ownership(k,d):
    cells=list(product(range(k),repeat=d))
    K=len(cells)
    x=Fraction(k**(d-1),d)
    lo=x.numerator//x.denominator
    hi=-(-x.numerator//x.denominator)
    al=K//d; ah=-(-K//d)
    # integer lower-bound circulation
    S=0; C=1; V=C+K; A=V+d*k; T=A+d; SS=T+1; TT=SS+1
    N=TT+1
    graph=[[] for _ in range(N)]
    demand=[0]*N
    records={}
    def edge(u,v,l,h,key=None):
        assert 0<=l<=h
        a=[v,h-l,len(graph[v]),h-l]
        b=[u,0,len(graph[u]),0]
        graph[u].append(a); graph[v].append(b)
        demand[u]-=l; demand[v]+=l
        if key is not None: records[key]=(a,l)
    for j,cell in enumerate(cells):
        edge(S,C+j,1,1)
        for a,i in enumerate(cell):
            edge(C+j,V+a*k+i,0,1,(cell,a))
    for a in range(d):
        for i in range(k):
            edge(V+a*k+i,A+a,lo,hi)
        edge(A+a,T,al,ah)
    edge(T,S,K,K)
    target=0
    for i in range(T+1):
        if demand[i]>0:
            target+=demand[i]; edge(SS,i,0,demand[i])
        elif demand[i]<0:
            edge(i,TT,0,-demand[i])
    flow=0
    while flow<target:
        prev=[None]*N; prev[SS]=(-1,-1)
        Q=deque([SS])
        while Q and prev[TT] is None:
            u=Q.popleft()
            for j,e in enumerate(graph[u]):
                v=e[0]
                if e[1] and prev[v] is None:
                    prev[v]=(u,j);Q.append(v)
        assert prev[TT] is not None
        f=target-flow;v=TT
        while v!=SS:
            u,j=prev[v]; f=min(f,graph[u][j][1]);v=u
        v=TT
        while v!=SS:
            u,j=prev[v]; e=graph[u][j]
            e[1]-=f;graph[v][e[2]][1]+=f;v=u
        flow+=f
    owner={}
    lists={(a,i):[] for a in range(d) for i in range(k)}
    for cell in cells:
        aa=[a for a in range(d) if records[cell,a][0][3]-records[cell,a][0][1]+records[cell,a][1]==1]
        assert len(aa)==1
        a=owner[cell]=aa[0]; lists[a,cell[a]].append(cell)
    for L in lists.values(): assert lo<=len(L)<=hi
    for a in range(d): assert al<=sum(len(lists[a,i]) for i in range(k))<=ah
    return owner,lists

def construct_labels(k,d,q,owner,lists,target):
    # axis indexing by variable-size consecutive blocks and base-q label word
    indices={}
    ends=[]
    for a in range(d):
        off=0
        for i in range(k):
            value=0
            for cell in lists[a,i]:
                value=value*q+target[cell]
            indices[a,i]=off+value
            off+=q**len(lists[a,i])
        ends.append(off)
    return indices,ends

def entry(k,d,q,owner,lists,coords):
    ii=[]; values=[]
    for a,x in enumerate(coords):
        for i in range(k):
            size=q**len(lists[a,i])
            if x<size: ii.append(i);values.append(x);break
            x-=size
        else: return 0
    cell=tuple(ii);a=owner[cell];L=lists[a,cell[a]]
    j=L.index(cell)
    return (values[a]//q**(len(L)-1-j))%q

rng=Random(20261225); count=0; checks=0
for d in range(2,5):
    for k in range(1,7):
        owner,lists=ownership(k,d)
        cells=list(owner)
        for q in (2,3):
            x=Fraction(k**(d-1),d);l=x.numerator//x.denominator
            r=-(-(Fraction(k)*(x-l)).numerator//(Fraction(k)*(x-l)).denominator)
            bound=k*q**l+r*(q**(l+1)-q**l)
            targets=product(range(q),repeat=len(cells)) if len(cells)<=9 and q**len(cells)<=20000 else ([rng.randrange(q) for _ in cells] for __ in range(25))
            for digits in targets:
                tar=dict(zip(cells,digits))
                ids,ends=construct_labels(k,d,q,owner,lists,tar)
                assert max(ends)<=bound
                for a in range(d):
                    assert all(ids[a,i]<ids[a,i+1] for i in range(k-1))
                for cell in cells:
                    coords=tuple(ids[a,i] for a,i in enumerate(cell))
                    assert entry(k,d,q,owner,lists,coords)==tar[cell]
                    checks+=1
                count+=1
print('balanced owner, label decoder:',count,'target arrays;',checks,'exact cell checks PASS')
