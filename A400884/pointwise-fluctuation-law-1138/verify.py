"""Exact finite audits for the A400884 note. No package dependencies."""
from collections import defaultdict
from math import gcd,isqrt,lcm
from fractions import Fraction as F
from pathlib import Path
import hashlib
N=1000
p=Path(__file__).with_name('bfile')
# Local source comparison optional; no network on replay.
def brute():
 for y in range(2,N+1):
  for x in range(1,y):
   z=isqrt(x*x+y*y)
   if z*z==x*x+y*y and gcd(x,y)==1:yield (x,y,z)
def euclid():
 for u in range(2,isqrt(4*N//3)+1):
  for v in range(1,u):
   if gcd(u,v)==1 and (u-v)%2:
    x,y=sorted([u*u-v*v,2*u*v])
    if y<=N:yield (x,y,u*u+v*v)
P=list(euclid())
assert sorted(P)==sorted(brute())
data=[sum((n//y+n//z)**2 for x,y,z in P) for n in range(1,N+1)]
if p.exists():
 assert [(int(i),int(j)) for i,j in (l.split() for l in p.read_text().splitlines() if l and l[0].isdigit())]==list(enumerate(data,1))
s=''.join(f'{i} {j}\n' for i,j in enumerate(data,1))
print('Primitive triples (two engines)',len(P),'terms',len(data),'SHA256 normalized rows',hashlib.sha256(s.encode()).hexdigest())
assert hashlib.sha256(s.encode()).hexdigest()=='3e6828883eb5dc684573da24a8dbec37fd56b40c2d3d57212888cc155af73e84'
# Restriction to this finite P is exact in the decomposition when K
# is likewise truncated. Exercises y<=n<z and n<y branches.
b=defaultdict(F);K=F(0)
for x,y,z in P:
 w=F(1,y)+F(1,z);K+=w*w
 for q in (y,z):b[q]+=w
for n in range(1,N+1):
 H=F(0)
 for x,y,z in P:
  a,c=F(n,y),F(n,z)
  H+=(a+c)**2-(n//y+n//z)**2-2*(a+c)*((a%1 if a>=1 else 0)+(c%1 if c>=1 else 0))
 main=sum(v*(q-1)/q for q,v in b.items() if q<=n)
 centered=sum(v*(2*(n%q)-q+1)/q for q,v in b.items() if q<=n)
 assert H/n+main+centered==n*K-F(data[n-1],n)
print('Exact decomposition',N,'checks')
count=0
for q in range(2,61):
 for M in range(1,41):
  g=gcd(q,M)
  for r in range(M):
   assert sum(2*((r+j*M)%q)-q+1 for j in range(q//g))==(q//g)*(2*(r%g)-g+1)
   count+=1
print('Conditional means',count,'checks')
# Covariance on all residue pairs; confirms non-degenerate variance.
count=0
for q in range(2,46):
 for t in range(2,46):
  L=lcm(q,t)
  assert 3*sum((2*(i%q)-q+1)*(2*(i%t)-t+1) for i in range(L))==L*(gcd(q,t)**2-1)
  count+=1
print('Covariances',count,'checks')
