from itertools import product,combinations,combinations_with_replacement
from collections import Counter
from math import gcd,lcm
from functools import lru_cache,cache
import numpy as np

def profiles(D):
 M=lcm(*range(1,D+1))
 values=[n for n in range(2,M+1) if M%n==0]
 for p in combinations_with_replacement(values,D+1):
  if any((x:=gcd(a,b))<2 or x>D for a,b in combinations(p,2)):continue
  if not all(lcm(*(gcd(p[j],p[i]) for j in range(D+1) if j!=i))==p[i] for i in range(D+1)):continue
  if all(max(gcd(a,b) for a,b in combinations(s,2))>=h for h in range(3,D+1) for s in combinations(p,h)):yield p
def owner(p,D):
 primes=[q for q in [2,3,5] if q<D]
 outputs=set()
 for a in product(range(D+1),repeat=len(primes)):
  if not all(gcd(p[i],q**10)==max(gcd(b,q**10) for b in p) for i,q in zip(a,primes)):continue
  m=list(p)
  for i,q in zip(a,primes):
   m[i]*=q**10
  outputs.add(tuple(sorted(m)))
 return sorted(outputs)

# Branch on residue classes modulo each successive incident gcd, avoiding one forbidden class at each constraint.
@cache
def check_residues(h):
 n=len(h)
 if any(1 in row for row in h[1:]):return False
 def go(r):
  i=len(r)
  if i==n:return True
  A={0}; m=1
  for j,y in enumerate(r):
   e=h[i][j]
   m2=lcm(m,e)
   A={z for x in A for z in range(x,m2,m) if z%e!=y%e}
   m=m2
   if not A:return False
  m2=lcm(m,*(h[j][i] for j in range(i+1,n)))
  return any(go(r+(z,)) for x in A for z in range(x,m2,m))
 return go((0,))

@cache
def passes(m):
 if len(m)<2:return True
 if len(m)<=4:
  return check_residues(tuple(tuple(gcd(x,y) for y in m[:i]) for i,x in enumerate(m)))
 return max(gcd(x,y) for x,y in combinations(m,2))>=len(m) and all(passes(s) for s in combinations(m,len(m)-1))

@cache
def allowed(m):
 return frozenset(i for i in range(1<<len(m)) if passes(tuple(sorted(x for j,x in enumerate(m) if i>>j&1))))

@cache
def E(r,x):
 return list(combinations(range(r),x))
def allconfigs(n,d,r):
 m=tuple(u*v//len(d) for u,v in zip(n,d))
 ok=allowed(m)
 perm=sorted(range(len(d)),key=lambda j:-d[j])
 @cache
 def nexts(rows,j):
  if j==len(d):
   return {rows}
  k=perm[j]
  result=set()
  for choice in E(r,d[k]):
   p=list(rows)
   for x in choice:
    p[x]|=1<<k
    if p[x] not in ok:break
   else:result.add(tuple(sorted(p)))
  return result
 def visit(rows,j):
  if j==len(d):
   yield rows
   return
  for nrow in nexts(rows,j):
   yield from visit(nrow,j+1)
 yield from visit((0,)*r,0)

def weights():
 include=[(0,0,1,1,1,2),(0,1,1,1,1,2),(0,1,1,1,1,3),(0,1,1,1,2,2),(1,1,1,1,1,2)]
 return np.asarray([z for z in product(range(4),repeat=6) if (max(z)==1 or tuple(sorted(z)) in include)])
W=weights()
R=np.asarray([[(i>>j)&1 for j in range(6)] for i in range(64)])
T=R@W.T
@cache
def capacities(m):
 return 6*T[list(allowed(m))].max(axis=0)

def good(n,d,weighted):
 if weighted:
  m=tuple(u*v//6 for u,v in zip(n,d))
  return np.all(W@np.asarray(d)<capacities(m))
 return next(allconfigs(n,d,len(n)-1),None) is not None

def verify(p,n,D):
 assert D in n
 n=list(n); n.remove(D);n=tuple(n)
 weighted=D==6 and any(b%5==0 for b in p)
 accepted=set()
 counts=0
 for d in product(*(tuple(l for l in range(1,D) if l*b%D==0) for b in n)):
  if any(n[j]==n[j+1] and d[j]>d[j+1] for j in range(D-1)):continue
  if good(n,d,weighted):accepted.add(d)
  counts+=1
 if D==6 and p==(6,)*7 and not any(x%(6*2**10*3**10)==0 for x in n):
  b=next(i for i,x in enumerate(n) if x%4==0)
  assert all((d.count(5)==5 if 5 in d else d[b]==3) for d in accepted)
 elif D==6 and p.count(4)>=2:
  assert not accepted
 else:
  from itertools import permutations
  for t in permutations(range(D)):
   if not all(n[i]==n[j] for i,j in enumerate(t)):continue
   assert not any(all(a[i]+b[j]<=D for i,j in enumerate(t)) for a in accepted for b in accepted)
 return counts,len(accepted)
for D in range(4,7):
 P=list(profiles(D));print('D',D,'profiles',P,flush=True)
 for p in P:
  if p[0]!=D and all(D%v==0 for v in p):continue
  size=0; one=0; O=owner(p,D)
  for n in O:
   s,a=verify(p,n,D);size+=s;one+=a
  print(p, len(O),size,one,flush=True)
n=(6,6,6,6,18,24);counts={}
for d in product(range(1,6),repeat=6):
 if d[:4]!=tuple(sorted(d[:4])):continue
 S=list(allconfigs(n,d,5))
 if S:
  assert len(S)==len(set(S))
  assert all(0 not in s for s in S)
  for s in S:
   for row in s:
    if not (row&(16 if 4 in d[:4] else 32)):
     assert not row&48
     assert sum(60//d[i] for i in range(4) if row>>i&1)==60
    if row.bit_count()==1:assert row<16 and d[row.bit_length()-1]==1
    for j in range(4):
     if d[j]==1 and row>>j&1: assert row==1<<j
  counts[d]=len(S)
print(counts)
