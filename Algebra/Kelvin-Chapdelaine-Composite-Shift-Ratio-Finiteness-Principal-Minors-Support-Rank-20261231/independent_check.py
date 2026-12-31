# Independent verification of shifted-support column ranks, Dec 31 2026.
from itertools import product
from math import gcd,lcm
groups=[(4,),(8,),(2,4),(9,),(3,3),(2,2),(2,2,2)]
primes={2:23,4:41,8:89,9:109,3:31}
expected=[(2,6,16,2,0),(4,28,1584,180,0),(4,28,1256,508,0),(6,48,5736,360,0),(18,144,13968,4320,0),(4,12,24,12,0),(28,196,5096,7252,0)]
total=[0]*5
for ds,exp in zip(groups,expected):
 e=lcm(*ds);p=primes[e]
 assert p>=2 and all(p%d for d in range(2,int(p**.5)+1))
 z=next(z for z in range(2,p) if len({pow(z,j,p) for j in range(e)})==e and pow(z,e,p)==1)
 V=list(product(*(range(d) for d in ds))); N=len(V); idx={v:i for i,v in enumerate(V)}
 upper=[(i,j) for i in range(len(ds)) for j in range(i,len(ds))]
 vals=[tuple(range(0,e,e//gcd(ds[i],ds[j]))) for i,j in upper]
 counts=[0,0,0,0,0]
 for chosen in product(*vals):
  F=[]
  for x in V:
   row=[]
   for y in V:
    a=sum(t*(x[i]*y[j]+(x[j]*y[i] if i!=j else 0)) for (i,j),t in zip(upper,chosen))
    row.append(pow(z,a%e,p))
   F.append(row)
  if len(set(map(tuple,F)))!=N:continue
  counts[0]+=1
  for g in range(1,N):
   counts[1]+=1
   h=V[g]; H={(0,)*len(ds)}
   while True:
    nH=H|{tuple((a+b)%d for a,b,d in zip(v,h,ds)) for v in H}
    if nH==H: break
    H=nH
   masks=set()
   for x in V:
    masks.add(sum(1<<idx[tuple((a+b)%d for a,b,d in zip(x,v,ds))] for v in H))
   for mask in range(1,1<<N):
    if mask&((1<<0)|(1<<g)):continue
    if any(mask&M==M for M in masks):counts[3]+=1;continue
    counts[2]+=1
    A=[i for i in range(N) if mask>>i&1]; rows=[0,g]+A
    basis={}
    for j in A:
     col=[F[i][j] for i in rows]
     for k,b in sorted(basis.items()):
      c=col[k]
      if c:col=[(x-c*y)%p for x,y in zip(col,b)]
     k=next((k for k,x in enumerate(col) if x),None)
     if k is None:continue
     inv=pow(col[k],p-2,p)
     basis[k]=[x*inv%p for x in col]
    if len(basis)!=len(A):counts[4]+=1
 assert tuple(counts)==exp,(ds,counts,exp)
 total=[a+b for a,b in zip(total,counts)]
 print(ds,counts)
assert total==[66,462,27680,12634,0]
print("PASS",total)

