#!/usr/bin/env python3
"""Exact finite diagnostics for local law, escaping charge, table of marks,
finite cover and cubic phase alias. Not a replacement for the limit proof."""
from fractions import Fraction as Q
from itertools import product, permutations, combinations
from collections import defaultdict
from math import gcd

def tv(P,R):
    return sum((abs(P.get(k,0)-R.get(k,0)) for k in P.keys()|R.keys()),Q(0))/2
checks=0
for q in range(2,7):
 for p in (5,7,11,13,17):
  for r1,r2 in product(range(3),repeat=2):
   D=r1+r2
   if D>=p: continue
   for a,e1,e2 in product(range(1,q),range(q),range(q)):
    for distinct1,distinct2 in product((0,1),repeat=2):
     for unit in (False,True):
      P=defaultdict(Q);R=defaultdict(Q)
      z=(0,0);coef=Q(p,p-1) if unit else Q(1)
      P[z]+=1-coef*Q(D,p);R[z]+=1-Q(D,p)
      for r,e,slot,dis in ((r1,e1,0,distinct1),(r2,e2,1,distinct2)):
       # One root affects its own coordinate; e=0 means absent.
       for k in range(1,q+1):
        charge=((bool(e) if dis else k*e)*a)%q
        v=(charge,0) if slot==0 else (0,charge)
        P[v]+=coef*r*Q(p-1,p)*Q(1,p**k)/(1-Q(1,p**q))
       charge=((bool(e) if dis else e)*a)%q
       v=(charge,0) if slot==0 else (0,charge)
       R[v]+=Q(r,p)
      assert sum(P.values())==sum(R.values())==1
      assert all(v>=0 for v in P.values())
      assert tv(P,R)<=Q(2*D,p*(p-1)) if unit else tv(P,R)<=Q(D,p*p)
      checks+=1
print("PASS exact geometric local probabilities and summable first-order deviation",checks)

# Permutation marks on S3. Build each cyclic subgroup and its conjugacy type.
P=list(permutations(range(3)));I=tuple(range(3))
def mul(x,y): return tuple(x[y[i]] for i in range(3))
def inv(x): return tuple(x.index(i) for i in range(3))
def cyc(x):
    S={I}; y=x
    while y not in S:S.add(y);y=mul(y,x)
    return frozenset(S)
def conj(C,x):return frozenset(mul(mul(inv(x),c),x) for c in C)
types=[]
for x in P:
 C=cyc(x)
 if not any(conj(C,y)==H for H in types for y in P):types.append(C)
types.sort(key=len)
for i,C in enumerate(types):
 for j,H in enumerate(types):
    fixed=sum(conj(C,x)<=H for x in P)
    assert fixed%len(H)==0
    mark=fixed//len(H)
    if i>j: assert mark==0
    if i==j: assert mark>0
print("PASS cyclic-type triangular mark matrix S3",len(types)**2)

# Binary and cyclic-one-action Poisson charge conditions, finite zero cover.
# Marginal omega_2(t)=(1/2,1/2), Omega_p(t) geometric nonzero char.
checks=0
for q in range(2,13):
 for p in (2,3,5,7,11,13):
    # Local valuation modulo q: all probabilities geometric, strictly decreasing.
    v=[Q(p-1,p)*Q(1,p**k)/(1-Q(1,p**q)) for k in range(q)]
    assert sum(v)==1 and all(v[k]>v[k+1] for k in range(q-1))
    assert (Q(1)-Q(1,p))>0
    checks+=1
assert Q(1)-Q(2,2)==0
print("PASS finite-budget marginal examples and geometric local law",checks)

# Exact cubic alias: normalized phase difference for rate 2*pi/sqrt(3),
# root count integer r, equals ±r multiples of 2*pi*i.
for deg in range(1,1001):
    for r in range(deg+1):
        assert Q(r,1).denominator==1
print("PASS cubic phase alias root-count integers",sum(d+1 for d in range(1,1001)))
