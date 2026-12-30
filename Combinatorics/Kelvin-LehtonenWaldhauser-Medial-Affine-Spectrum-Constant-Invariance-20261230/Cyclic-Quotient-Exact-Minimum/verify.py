from itertools import product
from math import lcm, prod

def parts(n,lo=1):
 if n==0: yield ()
 for k in range(lo,n+1):
  for tail in parts(n-k,k): yield (k,)+tail

def orders(p,exps):
 mod=tuple(p**e for e in exps)
 pts=list(product(*(range(v) for v in mod))); index={v:i for i,v in enumerate(pts)}; n=len(pts)
 imgs=[[v for v in pts if all((m*u)%q==0 for u,q in zip(v,mod))] for m in mod]
 ans=set(); count=0
 for js in product(*imgs):
  # map is invertible iff induced matrix on A/pA is
  ids=set()
  for v in product(range(p),repeat=len(mod)):
   ids.add(tuple(sum(a*w[i] for a,w in zip(v,js))%p for i in range(len(mod))))
  if len(ids)!=p**len(mod):continue
  count+=1
  perm=[index[tuple(sum(a*w[i] for a,w in zip(v,js))%mod[i] for i in range(len(mod)))] for v in pts]
  seen=set(); o=1
  for i in range(n):
   if i in seen:continue
   j=i;c=0
   while j not in seen:seen.add(j);j=perm[j];c+=1
   o=lcm(o,c)
  ans.add(o)
 return ans,count
def ordmod(p,d):
 if d==1:return 1
 f=1;a=p%d
 while a!=1:a=a*p%d;f+=1
 return f

def min_length(p,m):
 divisors=[d for d in range(1,m+1) if m%d==0]
 w={}
 for u in divisors[1:]:
  a=0;d=u
  while d%p==0:d//=p;a+=1
  w[u]=ordmod(p,d)*(a+1+(p==2 and d==1 and a>=3))
 dp={1:0}
 for v in divisors:
  if v not in dp:continue
  for u,c in w.items():
   z=lcm(v,u)
   if z>v:dp[z]=min(dp.get(z,10**9),dp[v]+c)
 return dp[m]

rows=0; maps=0; orders_checked=0
for p,cap in [(2,4),(3,3),(5,2)]:
 best={}
 for l in range(1,cap+1):
  for exps in parts(l):
   ans,count=orders(p,exps); rows+=1;maps+=count
   for m in ans:best.setdefault(m,l)
  # local p-power max exact
  def ispower(m):
   while m%p==0:m//=p
   return m==1
  actual=max(m for m,b in best.items() if ispower(m))
  expect=p**(l-1 if p!=2 or l<=3 else l-2)
  assert actual==expect,(p,l,actual,expect)
 for m in range(2,p**cap+1):
  # Aut element order bounded by local size, but only compare this finite range
  got=min_length(p,m)
  assert (best.get(m,cap+1)==got if got<=cap else m not in best),(p,m,got,best.get(m))
  orders_checked+=1
 print(p,cap,'min_lengths',sorted(best.items()))
print('PASS',rows,'groups',maps,'automorphisms',orders_checked,'local order thresholds')
