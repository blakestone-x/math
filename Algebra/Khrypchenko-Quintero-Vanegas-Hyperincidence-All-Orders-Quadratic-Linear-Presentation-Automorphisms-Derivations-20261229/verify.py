#!/usr/bin/env python3
"""Exact source-product verification of the presentation relations on all small posets."""
from collections import defaultdict
from itertools import product, combinations

def tidy(d):return {x:a for x,a in d.items() if a}
def add(*terms):
 out=defaultdict(int)
 for sign,t in terms:
  for x,v in t.items():out[x]+=sign*v
 return tidy(out)
def mul_basis(a,b):
 if a[-1]!=b[0]:return {}
 d=len(a);out=defaultdict(int)
 for r in range(1,d):out[a[:r]+b[r:]]+=1
 for r in range(1,d-1):out[a[:r]+(b[0],)+b[r+1:]]-=1
 return tidy(out)
def mul(a,b):
 z=defaultdict(int)
 for x,u in a.items():
  for y,v in b.items():
   for r,w in mul_basis(x,y).items():z[r]+=u*v*w
 return tidy(z)
def p(x,y,n):return {(x,)+(x,)*n+(y,):1}
def D(x,y,n,j):
 # j zero-indexed; nominal y at mark, earlier x, later y.
 return add((1,{(x,)+(x,)*j+(y,)*(n-j)+(y,):1}),(-1,{(x,)+(x,)*(j+1)+(y,)*(n-j-1)+(y,):1}))
def posets(m):
 P=list(combinations(range(m),2));diag={(x,x) for x in range(m)}
 for bits in product((0,1),repeat=len(P)):
  e=diag|{a for a,b in zip(P,bits) if b}
  if any((a,c) not in e for a,b in e for b2,c in e if b==b2):continue
  yield e
if __name__=='__main__':
 totals=[0,0,0];cases=0
 for m in range(1,6):
  for n in range(5):
   count=0
   for e in posets(m):
    cases+=1;count+=1
    for x,y,z in product(range(m),repeat=3):
     if (x,y) not in e or (y,z) not in e:continue
     assert mul(p(x,y,n),p(y,z,n))==p(x,z,n);totals[0]+=1
     for j in range(n):
      for k in range(j+1):
       assert not mul(D(x,y,n,j),D(y,z,n,k));totals[1]+=1
      left=mul(p(x,y,n),D(y,z,n,j))
      right=add((1,D(x,z,n,j)),(-1,mul(D(x,y,n,j),p(y,z,n))),*((-1,mul(D(x,y,n,j),D(y,z,n,k))) for k in range(j+1,n)))
      assert left==right,(x,y,z,n,j,left,right);totals[2]+=1
   print(f'm={m}, d={n+2}, posets={count}',flush=True)
 print(f'All {cases} cases passed p-composition, ordered-zero, twisted-Leibniz counts={totals}')
