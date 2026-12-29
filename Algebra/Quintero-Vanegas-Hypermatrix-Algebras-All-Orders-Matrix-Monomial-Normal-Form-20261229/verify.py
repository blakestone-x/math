#!/usr/bin/env python3
"""Exact integer verification of full hypermatrix normal-form map."""
from itertools import product
from collections import defaultdict

def clean(d):return {k:v for k,v in d.items() if v}
def source_unit(i,j,d):return (i,)+(j,)*(d-1)
def prod_basis(a,b):
 if a[-1]!=b[0]:return {}
 d=len(a); out=defaultdict(int)
 for r in range(1,d):out[a[:r]+b[r:]]+=1
 for r in range(1,d-1):out[a[:r]+(b[0],)+b[r+1:]]-=1
 return clean(out)
def prod_dict(a,b):
 out=defaultdict(int)
 for x,u in a.items():
  for y,v in b.items():
   for z,w in prod_basis(x,y).items():out[z]+=u*v*w
 return clean(out)
def expand_corner(a):
 assert a[0]==a[-1]==0
 opts=[[(-1,0)] if v==0 else [(-1,0),(j,v)] for j,v in enumerate(a[1:-1])]
 # -1 sentinel means select reference e_0, other pair means slot difference.
 return {tuple(q for q in x if q[0]>=0):1 for x in product(*opts)}
def phi_basis(a):
 i,j=a[0],a[-1]; d=len(a); c=prod_dict(prod_basis(source_unit(0,i,d),a),{source_unit(j,0,d):1})
 out=defaultdict(int)
 for z,v in c.items():
  for w,u in expand_corner(z).items():out[(i,j,w)]+=u*v
 return clean(out)
def phi(a,phis):
 out=defaultdict(int)
 for x,u in a.items():
  for w,v in phis[x].items():out[w]+=u*v
 return clean(out)
def normal_prod(a,b):
 out=defaultdict(int)
 for (i,j,w),u in a.items():
  for (k,l,z),v in b.items():
   if j==k and (not w or not z or w[-1][0]<z[0][0]):out[(i,l,w+z)]+=u*v
 return clean(out)

def check(m,d):
 B=list(product(range(m),repeat=d)); phis={x:phi_basis(x) for x in B}
 for i,j,k,l in product(range(m),repeat=4):
  assert prod_basis(source_unit(i,j,d),source_unit(k,l,d))==({source_unit(i,l,d):1} if j==k else {})
 for a in B:
  for b in B:
   assert phi(prod_basis(a,b),phis)==normal_prod(phis[a],phis[b]),(m,d,a,b)
 print(f'm={m}, d={d}: {len(B)**2} natural basis products passed',flush=True)
 return len(B)**2
if __name__=='__main__':
 total=sum(check(m,d) for m,d in [(1,2),(1,5),(2,2),(2,3),(2,4),(2,5),(2,6),(3,2),(3,3),(3,4),(3,5)])
 print(f'Total {total} exact integer basis products passed')
