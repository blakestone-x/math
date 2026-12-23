"""Exact small-instance sanity checks for the manuscript; Python 3 standard library.
This is not a replacement for the mathematical proof.
"""
from fractions import Fraction as Q
from itertools import product
from random import Random

rng = Random(1256)

def update(B, F, x, cap, rate, lin, lout):
    deficit = F-x
    delta = lin*max(0, deficit) + min(0, deficit)/lout
    return min(cap, B+min(rate, delta))

def exhaustive(jobs, F, b0, cap, rate, lin, lout):
    for starts in product(*[range(r,d-l+2) for r,d,l,e in jobs]):
        B=b0
        for t,f in enumerate(F,1):
            x=sum(e for (r,d,l,e),s in zip(jobs,starts) if s<=t<s+l)
            B=update(B,f,x,cap,rate,lin,lout)
            if B<0: break
        else:
            return True
    return False

def frontier(jobs, F, b0, cap, rate, lin, lout):
    H=max([d-r+1 for r,d,l,e in jobs] + [1])
    states={(0,)*H:b0}
    for t,f in enumerate(F,1):
        for r,d,l,e in jobs:
            if r!=t: continue
            nxt={}
            for vector,B in states.items():
                for start in range(r,d-l+2):
                    v=list(vector)
                    for j in range(start-t,start-t+l): v[j]+=e
                    v=tuple(v)
                    nxt[v]=max(nxt.get(v,-1),B)
            states=nxt
        nxt={}
        for v,B in states.items():
            C=update(B,f,v[0],cap,rate,lin,lout)
            if C>=0:
                w=v[1:]+(0,)
                nxt[w]=max(nxt.get(w,-1),C)
        states=nxt
    return bool(states)

for case in range(2000):
    T=rng.randrange(2,8)
    jobs=[]
    for i in range(rng.randrange(0,7)):
        r=rng.randrange(1,T+1)
        d=rng.randrange(r,T+1)
        l=rng.randrange(1,d-r+2)
        e=Q(rng.randrange(1,8),rng.randrange(1,4))
        jobs.append((r,d,l,e))
    F=[Q(rng.randrange(0,15),rng.randrange(1,4)) for t in range(T)]
    cap=Q(rng.randrange(0,8))
    b0=Q(rng.randrange(int(cap)+1))
    rate=Q(rng.randrange(0,8),rng.randrange(1,4))
    lin=Q(1,rng.randrange(1,4))
    lout=Q(1,rng.randrange(1,4))
    assert exhaustive(jobs,F,b0,cap,rate,lin,lout)==frontier(jobs,F,b0,cap,rate,lin,lout), (case,jobs,F,cap,rate,lin,lout)

for case in range(300):
    T=rng.randrange(2,8); E=[]
    for i in range(rng.randrange(1,10)):
        u,v=sorted(rng.sample(range(1,T+1),2)); E.append((u,v,rng.randrange(1,3)))
    C=[rng.randrange(0,5) for _ in range(T)]
    F=[C[t-1]+sum(w for u,v,w in E if u<t<v) for t in range(1,T+1)]
    ok=False
    for bits in product((0,1),repeat=len(E)):
        load=[0]*T
        for (u,v,w),b in zip(E,bits):load[(v if b else u)-1]+=w
        if all(a<=b for a,b in zip(load,C)):ok=True;break
    assert exhaustive([(u,v,v-u,w) for u,v,w in E],F,0,0,0,Q(1),Q(1))==ok,(case,E,C)
print("PASS 2000 rational-battery frontier tests and 300 graph-orientation tests against exhaustive scheduling.")
