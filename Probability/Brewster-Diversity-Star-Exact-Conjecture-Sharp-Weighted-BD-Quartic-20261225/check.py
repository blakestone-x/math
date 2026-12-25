import sympy as S
from fractions import Fraction as F
from itertools import product
def canon(x):
 d={};return tuple(d.setdefault(c,len(d)) for c in x)
def parts(N): 
 seq={(0,)}
 for k in range(1,N):seq={x+(j,) for x in seq for j in range(max(x)+2)}
 return sorted(seq)
def calc(N,j,BD):
 n=N-1; states=[x for x in parts(N) if len(set(x))>j];ids={x:i for i,x in enumerate(states)}
 M=S.eye(len(states)); rhs=S.ones(len(states),1)
 for i,x in enumerate(states):
  for l in range(1,N):
   for u,v in [(0,l),(l,0)]:
    den=N*(n if (u if BD else v)==0 else 1)
    y=list(x);y[v]=y[u];y=canon(y)
    if y in ids:M[i,ids[y]]-=S.Rational(1,den)
 t=M.inv()*rhs # small
 val=t[ids[tuple(range(N))]]
 H=sum(F(1,k) for k in range(j,n+1));target=n*H+(F(n**3,j)-n*n if BD else F(n,j)-1)
 assert val==S.Rational(target.numerator,target.denominator),(N,j,BD,val,target)
for N in range(2,7):
 for j in range(1,N):
  for BD in [False,True]:calc(N,j,BD)
print('30 exact independent forward partition systems passed')
