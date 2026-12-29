#!/usr/bin/env python3
"""Independent finite exact integer corroboration of both hyperincidence filtrations."""
from itertools import product, combinations
from collections import defaultdict
from functools import lru_cache

def tidy(d):return {x:a for x,a in d.items() if a}
def mul_basis(a,b):
 if a[-1]!=b[0]:return {}
 d=len(a); z=defaultdict(int)
 for r in range(1,d):z[a[:r]+b[r:]]+=1
 for r in range(1,d-1):z[a[:r]+(b[0],)+b[r+1:]]-=1
 return tidy(z)
def mul(a,b):
 z=defaultdict(int)
 for x,u in a.items():
  for y,v in b.items():
   for r,w in mul_basis(x,y).items():z[r]+=u*v*w
 return tidy(z)
def cube(x,y,n,S,V):
 # V gives a nominal value for each marked position.
 # For repeated selected values this cube vanishes automatically.
 z=defaultdict(int); prev=x; idx=0; choices=[]
 for j in range(n):
  if idx<len(S) and S[idx]==j:
   v=V[idx]; choices.append(((v,1),(prev,-1)));prev=v;idx+=1
  else:choices.append(((prev,1),))
 for a in product(*choices):
  key=(x,)+tuple(t[0] for t in a)+(y,);c=1
  for t in a:c*=t[1]
  z[key]+=c
 return tidy(z)
def label_cube(a):
 # a -> own canonical basis label; x, y, S, V.
 x,y=a[0],a[-1];prev=x;S=[];V=[]
 for i,v in enumerate(a[1:-1]):
  if v!=prev:S.append(i);V.append(v);prev=v
 return x,y,tuple(S),tuple(V)
def to_canonical(a):
 x,y=a[0],a[-1]; interior=a[1:-1];n=len(interior);out={}
 for k in range(n+1):
  for S in combinations(range(n),k):
   V=tuple(interior[j] for j in S)
   if V and (x==V[0] or any(a==b for a,b in zip(V,V[1:]))):continue
   out[x,y,S,V]=1
 return out
def convert(a):
 z=defaultdict(int)
 for x,u in a.items():
  for l,v in to_canonical(x).items():z[l]+=u*v
 return tidy(z)
def onecube(x,y,n,j,vl,vr):
 # Before mark use vl, after mark use vr, endpoints x and y.
 a=(x,)+(vl,)*j+(vr,)*(n-j)+(y,)
 b=(x,)+(vl,)*(j+1)+(vr,)*(n-j-1)+(y,)
 return {a:1,b:-1}
def posets(m):
 pairs=list(combinations(range(m),2))
 for bits in product((0,1),repeat=len(pairs)):
  e=set(x for x,b in zip(pairs,bits) if b);e.update((i,i) for i in range(m))
  if any((a,c) not in e for a,b in e for b2,c in e if b==b2):continue
  yield e

def check(m,d,e):
 n=d-2; B=[a for a in product(range(m),repeat=d) if all((x,y) in e for x,y in zip(a,a[1:]))]
 @lru_cache(None)
 def longest(x,y):
  if x==y:return (x,)
  return max(((x,)+longest(z,y) for z in range(m) if z!=x and (x,z) in e and (z,y) in e),key=len)
 def chain(a):
  out=[a[0]]
  for x,y in zip(a,a[1:]):out.extend(longest(x,y)[1:])
  return out
 L={a:len(chain(a))-1 for a in B};C={label_cube(a):cube(*label_cube(a)[:2],n,*label_cube(a)[2:]) for a in B};nc=0;nf=0;np=0;nj=0
 for a in B:
  # Check exact conversion by expanding all canonical terms.
  z=defaultdict(int)
  for l,c in to_canonical(a).items():
   for w,v in C[l].items():z[w]+=c*v
  assert tidy(z)=={a:1}
  nc+=1
  x,y,S,V=label_cube(a);k=len(S)
  if k:
   z=None
   for i,(j,v) in enumerate(zip(S,V)):
    prev=x if i==0 else V[i-1];end=y if i==k-1 else v
    f=onecube(prev,end,n,j,prev,v)
    z=f if z is None else mul(z,f)
   assert z==C[x,y,S,V]
   nf+=1
  # Factor natural tuple through a maximally long refinement chain, for every q.
  ch=chain(a)
  for q in range(1,L[a]+1):
   endpoints=ch[:q]+[ch[-1]]
   current=a;factors=[]
   for z in endpoints[1:-1]:
    r=sum((v,z) in e for v in current[1:-1]);A=(current[0],)+current[1:r+1]+(z,)*(n-r)+(z,)
    B2=(z,)+(z,)*r+current[r+1:-1]+(current[-1],)
    assert mul_basis(A,B2)=={current:1};factors.append(A);current=B2
   factors.append(current);p={factors[0]:1}
   for f in factors[1:]:p=mul(p,{f:1})
   assert p=={a:1};nj+=1
 for a,u in C.items():
  for b,v in C.items():
   if a[1]!=b[0]:continue
   z=convert(mul(u,v))
   assert all(len(r[2])>=len(a[2])+len(b[2]) for r in z)
   np+=1
 for a in B:
  for b in B:
   if a[-1]!=b[0]:continue
   z=mul_basis(a,b)
   assert all(L[c]>=L[a]+L[b] for c in z)
 return nc,nf,np,nj
if __name__=='__main__':
 totals=[0]*4;cases=0
 for m in range(1,5):
  for d in range(2,6):
   subt=[0]*4;count=0
   for e in posets(m):
    ans=check(m,d,e);count+=1;cases+=1
    subt=[x+y for x,y in zip(subt,ans)];totals=[x+y for x,y in zip(totals,ans)]
   print(f'm={m}, d={d}, posets={count}, conversion/factorK/productK/factorJ={subt}',flush=True)
 print(f'All {cases} poset/order cases passed, conversion/factorK/productK/factorJ={totals}')
