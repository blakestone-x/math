#!/usr/bin/env python3
"""Exact cyclic Euler/graph arithmetic diagnostic; not a proof of module existence."""
from itertools import product
from random import Random
from collections import deque, defaultdict

rng=Random(20270102)

def unit(e,r):
    return [int(i==r%e) for i in range(e)]
def add(a,b):
    return [x+y for x,y in zip(a,b)]
def scale(k,a):
    return [k*x for x in a]
def diff(e,r,s):
    return add(unit(e,r),scale(-1,unit(e,s)))
def lap(e,r):
    return add(scale(2,unit(e,r)),add(scale(-1,unit(e,r+1)),scale(-1,unit(e,r-1))))
def moment(a):
    return sum(i*x for i,x in enumerate(a))%len(a)

rows=cols=points=0
for e in range(2,21):
    for eps in (-1,1):
        for r in range(e):
            # Aggregate split Euler counts by orbit offset b-a.
            row=[0]*e
            col=[0]*e
            point=[0]*e
            for a in range(e):
                b=(a+r)%e
                row[(b-a)%e]+=1
                row[(b-a-eps)%e]-=1
                col[(b-a)%e]+=1
                col[(b+eps-a)%e]-=1
                for aa,sa in ((a,1),((a+eps)%e,-1)):
                    for bb,sb in ((b,1),((b+eps)%e,-1)):
                        point[(bb-aa)%e]+=sa*sb
            # Each orbit aggregates e equal entries; divide by e.
            assert all(n%e==0 for n in row+col+point)
            assert [n//e for n in row]==diff(e,r,r-eps)
            assert [n//e for n in col]==diff(e,r,r+eps)
            assert [n//e for n in point]==lap(e,r)
            rows+=1; cols+=1; points+=1

def lap_solve(w):
    e=len(w)
    assert sum(w)==0 and moment(w)==0
    a=[]; running=0
    for n in w:
        running+=n; a.append(running)
    assert running==0 and sum(a)%e==0
    avg=sum(a)//e
    a=[n-avg for n in a]
    z=[0]
    for n in a[:-1]:
        z.append(z[-1]-n)
    out=[0]*e
    for r,n in enumerate(z):
        out=add(out,scale(n,lap(e,r)))
    assert out==w
    return z

def potentials(edges, labels, e):
    adj=defaultdict(list)
    for p,q in edges:
        u=(0,p); v=(1,q)
        adj[u].append((v,labels[p,q]))
        adj[v].append((u,labels[p,q]))
    vals={}
    for root in adj:
        if root in vals: continue
        vals[root]=0; todo=deque([root])
        while todo:
            u=todo.popleft()
            for v,c in adj[u]:
                value=(c-vals[u])%e
                if v in vals:
                    if vals[v]!=value: return None
                else:
                    vals[v]=value; todo.append(v)
    return vals

cases=forest_cases=solved=0
for e in range(2,13):
    for trial in range(50):
        # Generate sparse bipartite graph; every other trial is a forest.
        all_edges=list(product(range(4),range(4)))
        rng.shuffle(all_edges)
        edges=[]
        parent={v:v for v in product(range(2),range(4))}
        def find(a):
            while parent[a]!=a: a=parent[a]
            return a
        forest=trial%2==0
        for p,q in all_edges[:rng.randint(1,16)]:
            a,b=find((0,p)),find((1,q))
            if forest and a==b: continue
            parent[a]=b
            edges.append((p,q))
        if forest:
            forest_cases+=1
            # Every edge moment assignment is realizable on a forest.
            labels={v:rng.randrange(e) for v in edges}
        else:
            rv=[rng.randrange(e) for _ in range(4)]
            cv=[rng.randrange(e) for _ in range(4)]
            labels={(p,q):(rv[p]+cv[q])%e for p,q in edges}
        pots=potentials(edges,labels,e)
        assert pots is not None
        for v in edges:
            p,q=v
            # arbitrary augmentation vector with prescribed moment
            w=scale(labels[v],diff(e,1,0))
            for r in range(e):
                w=add(w,scale(rng.randint(-5,5),lap(e,r)))
            residual=add(w,scale(-(pots[0,p]+pots[1,q]),diff(e,1,0)))
            assert moment(residual)==0
            lap_solve(residual)
            solved+=1
        cases+=1

# Full square has one independent cycle. Number of potential edge
# labelings is e^3, versus e^4 arbitrary; quotient has size e.
square=list(product(range(2),repeat=2))
cycle_checks=0
for e in range(2,11):
    accepted=0
    for v in product(range(e),repeat=4):
        labels=dict(zip(square,v))
        good=potentials(square,labels,e) is not None
        assert good==((v[0]-v[1]-v[2]+v[3])%e==0)
        accepted+=good; cycle_checks+=1
    assert accepted==e**3
print(f"PASS: {rows} row, {cols} column and {points} point Euler orbit arrays; "
      f"{cases} graph systems ({forest_cases} forests), {solved} exact Laplacian solves; "
      f"{cycle_checks} square moment assignments, quotient size e.")
