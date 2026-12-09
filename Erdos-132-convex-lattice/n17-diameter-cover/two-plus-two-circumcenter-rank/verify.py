#!/usr/bin/env python3
"""Exact one-specialization separation of the 2+2 circumcenter charts."""
from itertools import combinations
from fractions import Fraction as F
from collections import defaultdict, Counter
from math import lcm

def unit(p,q):
    return F(q*q-p*p,q*q+p*p), F(2*p*q,q*q+p*p)

A=[unit(0,1),unit(1,7)]
B=[unit(2,5),unit(3,4)]
A += [(-x,-y) for x,y in A]
B += [(-x,-y) for x,y in B]
W=lcm(*(x.denominator for v in A+B for x in v))
A=[tuple(int(W*x) for x in v) for v in A]
B=[tuple(int(W*x) for x in v) for v in B]
D=[(x-u,y-v) for u,v in A for x,y in B]
assert len(set(D)) == 16

def center(X,Y,Z):
    a,b=X
    c,d=Y[0]-a,Y[1]-b
    f,g=Z[0]-a,Z[1]-b
    u,v=c*c+d*d,f*f+g*g
    K=2*(c*g-d*f)
    assert K
    return F(a*K+u*g-v*d,K), F(b*K+v*c-u*f,K)

groups=defaultdict(set)
for T in combinations(range(16),3):
    groups[center(*(D[x] for x in T))].add(T)

pure={tuple(-z for z in A[i]):set(combinations(range(4*i,4*i+4),3))
      for i in range(4)}
pure.update({tuple(B[j]):set(combinations(range(j,16,4),3))
             for j in range(4)})
assert len(pure)==8 and all(groups[x]==Ts for x,Ts in pure.items())
assert len(groups)==536 and all(len(w)==1 or x in pure for x,w in groups.items())
print("Scaled exact angle sample",W)
print("Centered differences",len(D),"noncollinear triples",sum(map(len,groups.values())))
print("Center group-size histogram",sorted(Counter(map(len,groups.values())).items()))
print("Mixed triple centers are distinct and distinct from every pure center")
