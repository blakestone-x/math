#!/usr/bin/env python3
"""Exact Groebner verification for finite instances of the threshold family."""
import sympy as s
import json
x,y=s.symbols('x y')
cases=[]
for p in [2,3,5,7]:
 for a,m in [(2,2),(2,3),(3,2),(3,3),(4,2)]:
  l=a*m;g=y**l+x*y**((a-1)*m)
  for n in [1,2,3]:
   for r in sorted(set([0,1,a-2,a-1,a,a+2])):
    gen=[s.expand(x**(a*(n-k))*g**k*x**i*y**(r-i)) for k in range(n+1) for i in range(r+1)]
    G=s.groebner(gen,x,y,modulus=p)
    cutoff=n*l+(a-1)*(m-1)+max(r,a-1)
    survivors=[i for i in range(cutoff+1) if G.reduce(x**i*y**(cutoff-i))[1]!=0]
    witness=G.reduce(y**(cutoff-1))[1]
    assert not survivors and witness!=0,(p,a,m,n,r,cutoff,survivors,witness)
    cases.append(dict(p=p,a=a,M=m,n=n,r=r,l=l,cutoff=cutoff,nonmembership_remainder=str(witness)))
print(json.dumps(dict(total=len(cases),cases=cases,status='all exact Groebner cutoff assertions passed'),indent=2))
