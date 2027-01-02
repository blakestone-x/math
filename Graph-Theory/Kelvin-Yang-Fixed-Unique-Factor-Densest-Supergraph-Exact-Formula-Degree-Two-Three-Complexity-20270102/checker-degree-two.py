from itertools import combinations
from fractions import Fraction
import random
def generic(adj):
 n=len(adj); N=1<<n; dp={0:0}; nb={0:0}; best=0
 for S in range(1,N):
  b=S&-S; i=b.bit_length()-1; T=S^b
  if T not in dp or adj[i]&T:continue
  nb[S]=nb[T]|adj[i]
  dp[S]=nb[S].bit_count()+min(dp[S^(1<<j)] for j in range(n) if S>>j&1)
  z=S.bit_count();best=max(best,z*n-z*(z+1)//2-dp[S])
 return best
def fast(adj):
 n=len(adj);seen=set();chains=[]
 for u in range(n):
  if u in seen:continue
  todo=[u];seen.add(u);comp=[]
  while todo:
   x=todo.pop();comp.append(x)
   for y in range(n):
    if (adj[x]>>y&1) and y not in seen:seen.add(y);todo.append(y)
  ell=len(comp);cycle=all(adj[x].bit_count()==2 for x in comp)
  a=ell//2 if cycle else (ell+1)//2
  w=[1]*a
  if cycle:w[0]=2
  if (cycle and ell%2==0) or (not cycle and ell%2==1):w[-1]=0
  chains.append(w)
 chains.sort(key=lambda w:Fraction(sum(w),len(w)))
 z=sum(map(len,chains));cost=0;total=0
 for w in chains:
  for v in w:total+=v;cost+=total
 return z*n-z*(z+1)//2-cost
for n in range(1,7):
 E=list(combinations(range(n),2));tested=0
 for F in range(1<<len(E)):
  adj=[0]*n
  for i,(a,b) in enumerate(E):
   if F>>i&1:adj[a]|=1<<b;adj[b]|=1<<a
  if any(a.bit_count()>2 for a in adj):continue
  assert fast(adj)==generic(adj),(n,F,fast(adj),generic(adj));tested+=1
 print(f'n={n}: {tested} labeled max-degree-two graphs exact PASS')
rng=random.Random(20270102)
count=0
for _ in range(100):
 n=rng.randrange(7,15); adj=[0]*n; u=0
 while u<n:
  ell=rng.randrange(1,n-u+1)
  for i in range(u,u+ell-1):adj[i]|=1<<(i+1);adj[i+1]|=1<<i
  if ell>=3 and rng.choice([True,False]):adj[u]|=1<<(u+ell-1);adj[u+ell-1]|=1<<u
  u+=ell
 assert fast(adj)==generic(adj),(n,adj,fast(adj),generic(adj));count+=1
print(f'{count} seeded disconnected path/cycle compositions n=7..14 exact PASS')
