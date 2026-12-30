from itertools import combinations
from math import comb
def Q(n,missing):
 E=[e for e in combinations(range(n),2) if e not in missing]
 m=len(E);N=sum(comb(sum(v in e for e in E),2) for v in range(n))
 c=[0]*(1<<m);ns=[0]*(1<<m)
 ad=[sum(1<<j for j,f in enumerate(E) if i!=j and (e[0] in f or e[1] in f)) for i,e in enumerate(E)]
 for mask in range(1<<m):
  if mask:
   i=(mask&-mask).bit_length()-1
   ns[mask]=ns[mask^(1<<i)]+(ad[i]&mask).bit_count()
  # retained complement
  s=1
  while True:
   t=s
   for j,(u,v) in enumerate(E):
    if not(mask>>j&1) and (s>>u&1 or s>>v&1): t|=(1<<u)|(1<<v)
   if s==t:break
   s=t
  c[mask]=int(s==(1<<n)-1)
 for j in range(m):
  for mask in range(1<<m):
   if not(mask>>j&1):c[mask]-=c[mask|1<<j]
 agg=[0]*(N+1)
 for s,x in enumerate(c):agg[ns[s]]+=x
 q=[sum(x*comb(j,i) for j,x in enumerate(agg) if j>=i) for i in range(N+1)]
 return N,q
for n in range(4,8):
 nm,qm=Q(n,{(0,1),(2,3)})
 na,qa=Q(n,{(0,1),(0,2)})
 assert na==nm+1
 diff=[(qm[i] if i<=nm else 0)+(qm[i-1] if i>=1 else 0)-qa[i] for i in range(na+1)]
 print(n,nm,na,[(i,x) for i,x in enumerate(diff) if x],all(x>=0 for x in diff),flush=True)
