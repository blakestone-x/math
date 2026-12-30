from fractions import Fraction as F
from math import gcd
from itertools import combinations_with_replacement,product
from collections import defaultdict
from functools import lru_cache
T=20
pairs=[(a,b) for a in range(1,T+1) for b in range(1,T+1) if 2<=a*b<=T]
def det(M):
 (a,b,c),(d,e,f),(g,h,i)=M
 return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
@lru_cache(None)
def primes(n):
 n=abs(n);l=[];p=2
 while p*p<=n:
  if n%p==0:
   l.append(p)
   while n%p==0:n//=p
  p+=1
 if n>1:l.append(n)
 return tuple(l)
def possible(u,j,D):
 for h in range(D):
  if any((a+b*h)%D for a,b in zip(u,j)):continue
  # N=h+D*t. For every prime dividing D and h, need r_i unit.
  ok=True
  for p in primes(gcd(D,h)):
   if not any(all(((a+b*h)//D+b*t)%p for a,b in zip(u,j)) for t in range(p)):
    ok=False;break
  if ok:return True
 return False
@lru_cache(None)
def analyze(u,j,D):
 slope=F(0); lines=set(); intervals=0
 for h in range(D):
  cuts={F(0),F(1)}
  for a,b in zip(u,j):
   m=b*h
   for n in range(min(m,m+a)//D,max(m,m+a)//D+2):
    x=F(n*D-m,a)
    if 0<x<1:cuts.add(x)
  cuts=sorted(cuts)
  for x,y in zip(cuts,cuts[1:]):
   mid=(x+y)/2
   v=tuple(F(b*h,D)-(a*mid+b*h)//D for a,b in zip(u,j))
   if sum(v)==1:
    slope+=(y-x)/D
    intervals+=1
    lines.add(tuple(v[i]-F(u[i],u[0])*v[0] for i in range(1,4)))
 return slope,len(lines),intervals
def profile(u,j,D):
 return tuple(sorted((F(a,D),F(b,D)) for a,b in zip(u,j)))
target_profiles={
 profile((1,-5,-6,10),(0,0,0,0),1),
 profile((1,-4,-5,8),(0,0,0,0),1),
 profile((1,-2,-5,6),(0,0,0,0),1),
 profile((2,-10,10,-2),(0,0,1,1),2)}
stats=defaultdict(set);seen=set();fam=0;tor=0;max_intervals=0;small=0;sharp=0;found_sharp=set()
for typ in ('adj','disj'):
 pp=pairs if typ=='adj' else [p for p in pairs if p[0]<=p[1]]
 for (a,b),(c,d) in combinations_with_replacement(pp,2):
  A=[(a,b,0,0),(c,0,d,0) if typ=='adj' else (0,0,c,d),(1,1,1,1)]
  u=[(-1)**i*det([tuple(v for z,v in enumerate(row) if z!=i) for row in A]) for i in range(4)]
  if 0 in u:continue
  i=min(range(4),key=lambda i:abs(u[i]))
  u[0],u[i]=u[i],u[0]
  A=[list(row) for row in A]
  for row in A:row[0],row[i]=row[i],row[0]
  if u[0]<0:u=[-v for v in u]
  D=u[0];u=tuple(u)
  fam+=1
  for a in range(D):
   for b in range(D):
    c=(-a-b)%D;j=(0,a,b,c)
    if any(sum(x*y for x,y in zip(row,j))%D for row in A[:2]):continue
    if (u,j) in seen:continue
    seen.add((u,j))
    if not possible(u,j,D):continue
    tor+=1
    s,l,I=analyze(u,j,D)
    if l>1:
     assert s>=F(1,10), (u,j,s,l)
     max_intervals=max(max_intervals,I)
     if s==F(1,10):
      sharp+=1;key=profile(u,j,D);assert key in target_profiles
      found_sharp.add(key)
    if 0<s<F(1,10):
     small+=1;assert s==F(1,12) and l==1
    if s and s<=F(1,9):stats[s].add((l,u,j))
print('families',fam,'torsion',tor,'seen',len(seen))
for k in sorted(stats):
 l=stats[k];print(k,'lines',sorted(set(x[0] for x in l)),'profiles',len(l),'examples',sorted(l)[:3])

assert analyze((1,-4,-5,8),(0,0,0,0),1)==(F(1,10),2,2)
print('multi-line max intervals',max_intervals,'small positive profiles',small,'sharp multi-line profiles',sharp)
assert found_sharp==target_profiles
assert max_intervals==190
print('four sharp profiles confirmed')
print('PASS')
