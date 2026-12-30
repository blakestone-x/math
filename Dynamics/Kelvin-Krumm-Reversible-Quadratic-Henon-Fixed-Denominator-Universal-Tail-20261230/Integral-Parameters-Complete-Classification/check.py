#!/usr/bin/env python3
"""Exact finite certificate for all-integer reversible quadratic Henon profiles.
Sequence recurrence x[i+1]+delta*x[i-1]=x[i]^2-T.
Finite small orbit boxes plus symbolic six-symbol tail tables; no numerics.
"""
from itertools import product
from math import isqrt

def canonical(seq):
    seq=tuple(seq)
    return min(seq[i:]+seq[:i] for i in range(len(seq)))

def cycles(nodes, successor):
    """All distinct directed cycles of a partial function on a finite set."""
    done=set(); out=set()
    for start in nodes:
        path=[]; seen={}; x=start
        while x in nodes and x not in seen and x not in done:
            seen[x]=len(path); path.append(x); x=successor.get(x)
        if x in seen:
            cyc=path[seen[x]:]
            out.add(canonical(tuple(y for _,y in cyc)))
        done.update(path)
    return out

def expected(delta,T):
    out=set()
    def add(v):
        v=tuple(v)
        assert all(v[(i+1)%len(v)]+delta*v[(i-1)%len(v)]==v[i]**2-T for i in range(len(v)))
        assert len(set(zip(v,v[1:]+v[:1])))==len(v)
        out.add(canonical(v))
    def root(n):
        if n<0:return None
        x=isqrt(n);return x if x*x==n else None
    if delta==-1:
        M=root(T)
        if M is not None:
            add((M,))
            if M>0: add((-M,));add((-M,M))
        N=root(T-1)
        if N is not None and N>=1:
            M=N+1;add((-M,M,M-2,-M+2))
        if T==6:add((-3,3,0))
    else:
        N=root(T+1)
        if N is not None:
            add((1+N,));add((1-N,))
        N=root(T-3)
        if N is not None and N>=1:
            M=N+1;add((-M,M-2))
        N=root(T-1)
        if N is not None:
            M=N+1;add((-M,M-1,M-1))
            if N>=1:add((-N,-N,N-1))
        M=root(T)
        if M is not None and M>=1:add((-M,-M,M,M))
    return out

small_cycles=small_points=0
for delta in (-1,1):
    nodes=set(product(range(-6,7),repeat=2))
    for T in range(-1,49):
        successor={(x,y):(y,y*y-T-delta*x) for x,y in nodes}
        actual=cycles(nodes,successor)
        target={z for z in expected(delta,T) if max(map(abs,z))<=6}
        assert actual==target,(delta,T,actual,target)
        small_cycles+=len(actual);small_points+=sum(map(len,actual))

S=tuple(product((-1,1),range(3)))
tail_expected={
(-1,0,0):[((-1,0),),((1,0),),((-1,0),(1,0))],
(-1,2,2):[((-1,0),(1,0),(1,2),(-1,2))],
(1,-2,0):[((-1,0),)],
(1,0,0):[((-1,0),(-1,0),(1,0),(1,0))],
(1,0,1):[((-1,0),(-1,0),(1,1))],
(1,2,0):[((1,0),)],
(1,2,2):[((-1,0),(1,1),(1,1))],
(1,2,4):[((-1,0),(1,2))]
}
tail_cycles=tail_points=0; triple_checks=0
for delta in (-1,1):
    nodes=set(product(S,repeat=2))
    for C in (-2,0,2):
        for R in range(-4,5):
            next_pair={}
            for x,y in nodes:
                e,a=x; f,b=y
                for z in S:
                    g,c=z
                    triple_checks+=1
                    if C==2*b+g+delta*e and R==b*b+g*c+delta*e*a:
                        assert (x,y) not in next_pair
                        next_pair[x,y]=(y,z)
            actual={seq for seq in cycles(nodes,next_pair) if any(a==0 for e,a in seq)}
            target={canonical(seq) for seq in tail_expected.get((delta,C,R),[])}
            assert actual==target,(delta,C,R,actual,target)
            for seq in actual:
                # Direct consistency at representative tail M; proof makes identities symbolic.
                M=7;T=M*M-C*M+R
                q=canonical(tuple(e*(M-a) for e,a in seq))
                assert q in expected(delta,T)
            tail_cycles+=len(actual);tail_points+=sum(map(len,actual))
print('PASS',100,'small parameter-sign cases',16900,'small states',small_cycles,'small cycles',small_points,'small periodic points',54,'tail coefficient-sign cases',triple_checks,'tail triples',tail_cycles,'tail cycles',tail_points,'tail periodic profiles')
