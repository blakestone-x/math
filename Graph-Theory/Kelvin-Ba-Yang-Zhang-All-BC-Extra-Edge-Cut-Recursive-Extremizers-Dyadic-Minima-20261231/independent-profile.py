from collections import Counter
checks=0;ties=0;totcand=0
for n in range(1,15):
 N=1<<(n-1)
 E=[0]*(N+1)
 for r in range(1,N+1):
  k=r.bit_length()-1;b=1<<k;t=r-b
  E[r]=(k*b)//2+t+E[t]
 profile=[n*r-2*E[r] for r in range(N+1)]
 best=10**9;opt=[];mult=0;maxm=[]
 M=(N+2)//3
 sat=[]
 for m in range(N,0,-1):
  f=profile[m]
  if f<best:best=f;opt=[m]
  elif f==best:opt.insert(0,m)
  cand=sorted(set(((m+(1<<j)-1)>>j)<<j for j in range(n)))
  cval=min(profile[r] for r in cand);corder=[r for r in cand if profile[r]==cval]
  assert cval==best and corder==opt
  assert (best==N)==(m>=M)
  if m==M:sat=opt[:]
  cnt=len(opt)
  if cnt>mult:mult=cnt;maxm=[m]
  elif cnt==mult:maxm.append(m)
  checks+=1;totcand+=len(cand);ties+=cnt
 assert mult==n//2+1 and maxm==[M]
 assert sat==sorted(set(((M+(1<<j)-1)>>j)<<j for j in range(n)))
print(dict(cases=checks,candidates=totcand,optimal_orders=ties,status="PASS"))

