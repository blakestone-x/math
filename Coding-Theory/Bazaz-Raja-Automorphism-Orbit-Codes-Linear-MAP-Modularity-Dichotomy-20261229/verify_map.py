#!/usr/bin/env python3
"""Exact tests of orbit MAP linear DP using rational likelihood products.

The algorithm below uses maximum instead of minimum and positive/zero
probability factors instead of logs. None denotes an infeasible history.
Tests compare against an independent exhaustive threshold enumeration.
"""
from fractions import Fraction as F
from collections import deque
from itertools import product
from random import Random

def unary_factors(ds, ms, p, likelihoods):
    U=[]
    for d,m,probs in zip(ds,ms,likelihoods):
        pref=[F(1)]
        for a,b in probs:pref.append(pref[-1]*a)
        suff=[F(1)]*(d+1)
        for j in range(d-1,-1,-1):suff[j]=suff[j+1]*probs[j][1]
        U.append([pref[v]*suff[v]*p**(m*(d-v)) for v in range(d+1)])
    q=[1-F(1,p**m) for m in ms]
    return U,q

def maximum(items):
    """items are (weight, predecessor); absent weight ignored."""
    ok=[i for i in items if i[0] is not None]
    return max(ok,key=lambda x:x[0]) if ok else (None,None)

def solve(ds, U, q):
    D=[[None,None] for _ in range(ds[0]+1)]
    for v in range(ds[0]+1):D[v][int(v<ds[0])]=U[0][v]
    back=[]
    for i in range(len(ds)-1):
        delta=ds[i+1]-ds[i]
        # Q: no maximal-element penalty; Z: penalty iff left flag.
        Q=[maximum([(D[v][L],(v,L)) for L in (0,1)]) for v in range(ds[i]+1)]
        Z=[maximum([(None if D[v][L] is None else D[v][L]*(q[i] if L else 1),(v,L))
                    for L in (0,1)]) for v in range(ds[i]+1)]
        nd=[[None,None] for _ in range(ds[i+1]+1)]
        prev=[[None,None] for _ in range(ds[i+1]+1)]
        deq=deque()
        for w in range(ds[i+1]+1):
            lower=w-delta+1
            while deq and deq[0]<lower:deq.popleft()
            v=w-1
            if 0<=v<=ds[i] and v>=lower and Z[v][0] is not None:
                while deq and Z[deq[-1]][0]<=Z[v][0]:deq.pop()
                deq.append(v)
            v0=w-delta
            if 0<=v0<=ds[i] and Z[v0][0] is not None:
                nd[w][0]=U[i+1][w]*Z[v0][0]
                prev[w][0]=Z[v0][1]
            choices=[]
            if w<=ds[i]:choices.append(Q[w])
            if deq:choices.append(Z[deq[0]])
            value,arg=maximum(choices)
            if value is not None:
                nd[w][1]=U[i+1][w]*value
                prev[w][1]=arg
        back.append(prev);D=nd
    score,(v,L)=maximum([
        (None if D[v][L] is None else D[v][L]*(q[-1] if L else 1),(v,L))
        for v in range(ds[-1]+1) for L in (0,1)])
    path=[v]
    for prev in reversed(back):
        v,L=prev[v][L]
        path.append(v)
    return score,tuple(reversed(path))

def ideal(ds,vs):
    return frozenset((v,d) for d,a in zip(ds,vs) for v in range(a,d))

def leq(x,y):
    v,d=x;w,e=y
    return v>=w and d-v<=e-w

def maximal(I):
    return [x for x in I if not any(x!=y and leq(x,y) for y in I)]

def objective(ds,U,q,vs):
    I=ideal(ds,vs)
    by_d=dict(zip(ds,q))
    u=F(1)
    for i,v in enumerate(vs):u*=U[i][v]
    for v,d in maximal(I):u*=by_d[d]
    return u

def exhaustive(ds,U,q):
    out=[]
    P=ideal(ds,[0]*len(ds))
    for vs in product(*(range(d+1) for d in ds)):
        I=ideal(ds,vs)
        # Independent ideal property, not the threshold transition formula.
        if any(x not in I and leq(x,y) for y in I for x in P):
            continue
        out.append((objective(ds,U,q,vs),vs))
    return maximum(out),out

def main():
    rng=Random(3417)
    checks=0
    for _ in range(160):
        ds=sorted(rng.sample(range(1,8),rng.randrange(1,5)))
        ms=[rng.randrange(1,4) for d in ds]
        p=rng.choice([2,3,5])
        probs=[[(F(rng.randrange(0,7),6),F(rng.randrange(0,7),6))
                for j in range(d)] for d in ds]
        U,q=unary_factors(ds,ms,p,probs)
        score,path=solve(ds,U,q)
        (best,_),vs=exhaustive(ds,U,q)
        assert score==best, (ds,score,best)
        assert objective(ds,U,q,path)==best
        checks+=1
    print(checks,"exact randomized DP-vs-exhaustive instances passed.")
    # Verify actual orbit-size product on tiny groups via direct coordinate
    # valuation-based ideal generation and frequency enumeration.
    for ds,ms,p in [([2,4],[1,1],2),([1,3],[2,1],2),([1,2],[1,2],3)]:
        P=ideal(ds,[0]*len(ds))
        lengths=[d for d,m in zip(ds,ms) for _ in range(m)]
        counts={}
        for a in product(*(range(p**d) for d in lengths)):
            points=[]
            for value,d in zip(a,lengths):
                if not value:continue
                v=0
                while value%p==0:v+=1;value//=p
                points.append((v,d))
            I=frozenset(x for x in P if any(leq(x,y) for y in points))
            counts[I]=counts.get(I,0)+1
        mult=dict(zip(ds,ms))
        for I,count in counts.items():
            predicted=F(p**sum(mult[d] for v,d in I))
            for v,d in maximal(I):predicted*=1-F(1,p**mult[d])
            assert predicted==count
    print("Exact orbit-size formula frequencies checked in three tiny groups.")
    print("ALL MAP CHECKS PASSED.")

if __name__=="__main__":main()
