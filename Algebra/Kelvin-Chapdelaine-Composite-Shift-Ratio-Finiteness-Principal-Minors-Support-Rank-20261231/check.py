from itertools import product,combinations
from math import lcm,isqrt
from collections import Counter

def prime(p):
 return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def primitive_order_root(E,p):
 assert prime(p) and (p-1)%E==0
 for z in range(2,p):
  if pow(z,E,p)==1 and all(pow(z,d,p)!=1 for d in range(1,E)):return z
 raise AssertionError("no primitive root")

def shapes(ds):
 n=1
 for d in ds:n*=d
 E=lcm(*ds)
 G=list(product(*[range(d) for d in ds]))
 p=10*E+1
 while not (prime(p) and (p-1)%E==0):p+=1
 z=primitive_order_root(E,p)
 pairs=list(combinations(range(len(ds)),2))+[(i,i) for i in range(len(ds))]
 for vals in product(*[[v for v in range(E) if (ds[i]*v)%E==0 and (ds[j]*v)%E==0] for i,j in pairs]):
  B=[[0]*len(ds) for _ in ds]
  for (i,j),v in zip(pairs,vals):B[i][j]=B[j][i]=v
  V=[[sum(x[i]*B[i][j]*y[j] for i in range(len(ds)) for j in range(len(ds)))%E for y in G] for x in G]
  if any(all(v==0 for v in V[i]) for i in range(1,n)):continue
  yield G,B,p,[[pow(z,v,p) for v in R] for R in V]

def rank(F,R,S,p):
 a=[[F[i][j] for j in S] for i in R];k=0
 for j in range(len(S)):
  i=next((i for i in range(k,len(R)) if a[i][j]),-1)
  if i<0:continue
  a[k],a[i]=a[i],a[k];r=pow(a[k][j],-1,p)
  for i in range(k+1,len(R)):
   t=a[i][j]*r%p
   for l in range(j,len(S)):a[i][l]=(a[i][l]-t*a[k][l])%p
  k+=1
 return k

def cosets(G,g,ds):
 n=len(G);L=set(range(n));C=[]
 while L:
  i=min(L);s=set();v=G[i]
  while v not in [G[j] for j in s]:
   j=G.index(v);s.add(j);v=tuple((x+y)%d for x,y,d in zip(v,G[g],ds))
  L-=s;C.append(s)
 return C

expected = {
 (4,):(2,6,16,2),
 (8,):(4,28,1584,180),
 (2,4):(4,28,1256,508),
 (9,):(6,48,5736,360),
 (3,3):(18,144,13968,4320),
 (2,2):(4,12,24,12),
 (2,2,2):(28,196,5096,7252),
}
total=Counter()
for ds in expected:
 fail=[];counts=Counter()
 for G,B,p,F in shapes(ds):
  n=len(G);counts['forms']+=1
  for g in range(1,n):
   counts['shifts']+=1
   C=cosets(G,g,ds); rest=[i for i in range(1,n) if i!=g]; fail_here=False
   for k in range(1,len(rest)+1):
    for S in combinations(rest,k):
     if any(T.issubset(S) for T in C):counts['coset_excluded']+=1;continue
     counts['rank_checks']+=1
     if rank(F,[0,g,*S],S,p)<k:
      counts['rank_fail']+=1
      if not fail_here:fail.append((B,g,S));fail_here=True
   if fail_here:counts['failed_shifts']+=1
 assert not fail
 assert tuple(counts[k] for k in ("forms","shifts","rank_checks","coset_excluded"))==expected[ds]
 total.update(counts)
 print(ds,p,dict(counts),flush=True)
assert total["rank_checks"]==27680 and total["coset_excluded"]==12634
assert total["forms"]==66 and total["shifts"]==462
print("PASS",dict(total))

