from itertools import permutations,product
from math import factorial
from random import Random
def finite(q,d):
 N=q**d;ds=[tuple((x//q**i)%q for i in range(d)) for x in range(N)]
 enc=lambda a:sum(v*q**i for i,v in enumerate(a))
 plus=[[enc(tuple((a[i]+b[i])%q for i in range(d))) for b in ds]for a in ds]
 minus=[[enc(tuple((a[i]-b[i])%q for i in range(d))) for b in ds]for a in ds]
 flags=[]
 for k in range(d+1):
  for u in range(k+1):
   ts=[]
   for coeff in product(range(q),repeat=u*(d-k)):
    ts.append([sum((sum(coeff[i*(d-k)+j]*x[k+j] for j in range(d-k))%q)*q**i for i in range(u)) for x in ds])
   flags.append((u,k,ts))
 sc=0;counts={(u,k):0 for u,k,_ in flags};checked=0
 for f in permutations(range(N)):
  psi=[plus[x][f[x]] for x in range(N)]
  if len(set(psi))!=N or len({minus[f[x]][x] for x in range(N)})!=N:continue
  sc+=1
  for u,k,ts in flags:
   direct=all(len({plus[psi[x]][T[x]] for x in range(N)})==N for T in ts)
   mapping={};struct=True
   for x,y in enumerate(psi):
    a=y//q**u;b=x//q**k
    if a in mapping and mapping[a]!=b:struct=False;break
    mapping[a]=b
   assert direct==struct
   if direct:counts[u,k]+=1
   checked+=1
 return sc,counts,checked,factorial(N)
checks=total=0;S={}
for q,Ds in [(2,range(4)),(3,range(3))]:
 for d in Ds:
  s,c,n,t=finite(q,d);S[q,d]=s;checks+=n;total+=t
  for (u,k),v in c.items():
   pred=d==0 or d>=2 and not(u==k and (u==1 or d-k==1))
   assert bool(v)==pred
   if u==k:assert v==S[q,d-u]*S[q,u]**(q**(d-u))
sc2=[f for f in permutations(range(4)) if len({x^f[x] for x in range(4)})==4]
seen=set();out_values=0
Ts=[tuple(((a if x&4 else 0)^(b if x&8 else 0)) for x in range(16)) for a,b in product(range(4),repeat=2)]
for qf in sc2:
 for kernels in product(sc2,repeat=4):
  f=tuple(kernels[x>>2][x&3]+4*qf[x>>2] for x in range(16));seen.add(f)
  assert len(set(f))==16
  psi=tuple(x^f[x] for x in range(16));assert len(set(psi))==16
  for T in Ts:assert len({psi[x]^T[x] for x in range(16)})==16;out_values+=16
assert len(seen)==8**5
print(dict(total_perms=total,flag_checks=checks,constructed=len(seen),shear_products=out_values))
R=Random(20261231)
def rank(rows,q,n):
 rows=[list(x) for x in rows];r=0
 for j in range(n):
  i=next((i for i in range(r,len(rows)) if rows[i][j]%q),None)
  if i is None:continue
  rows[r],rows[i]=rows[i],rows[r];a=pow(rows[r][j]%q,-1,q);rows[r]=[a*x%q for x in rows[r]]
  for i in range(r+1,len(rows)):
   a=rows[i][j]%q
   if a:rows[i]=[(x-a*y)%q for x,y in zip(rows[i],rows[r])]
  r+=1
 return r
def subspaces(q,n):
 vec=list(product(range(q),repeat=n));zero=(0,)*n;seen={frozenset([zero])};todo=[frozenset([zero])]
 while todo:
  S=todo.pop()
  for v in vec:
   if v in S:continue
   W=frozenset(tuple((a+b*c)%q for a,c in zip(x,v)) for x in S for b in range(q))
   if W not in seen:seen.add(W);todo.append(W)
 return seen
count=bad=good=checks=0
for q in [2,3]:
 for d in [3,4]:
  for k in range(d+1):
   for u in range(k+1):
    c=d-k
    if u*c>4:continue
    for S in subspaces(q,u*c):
     count+=1
     mats=[[[z[i*c+j] if i<u and j<c else 0 for j in range(c)]for i in range(u)]for z in S]
     ud=rank([tuple(T[i][j] for i in range(u))for T in mats for j in range(c)],q,u)
     kd=d-rank([tuple(T[i][j] for j in range(c))for T in mats for i in range(u)],q,c)
     ok=not(ud==kd and (ud==1 or d-kd==1))
     if not ok:
      bad+=1
      assert len(S)==q**(ud*(d-kd))
      continue
     good+=1
     for it in range(30000):
      psi=[[R.randrange(q) for j in range(d)]for i in range(d)]
      if any(rank([[ (psi[i][j]-(z if i==j else 0))%q for j in range(d)]for i in range(d)],q,d)<d for z in set([0,1,2%q])):continue
      if all(rank([[(psi[i][j]+(T[i][j-k] if i<u and j>=k else 0))%q for j in range(d)]for i in range(d)],q,d)==d for T in mats):break
     else:raise AssertionError((q,d,u,k,ud,kd,len(S)))
     checks+=len(S)
print(dict(subspaces=count,bad=bad,good=good,linear_family_checks=checks))
