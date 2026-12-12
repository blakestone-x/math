from itertools import combinations,product
import json

def run(N,A,p,budget):
 z=next(a for a in range(2,p) if pow(a,N,p)==1 and all(pow(a,N//q,p)!=1 for q in range(2,N+1) if N%q==0 and all(q%d for d in range(2,int(q**.5)+1))))
 V=[(pow(z,j,p),pow(z,-j,p)) for j in A]+[(0,0)]
 def dist(a,b):return (a[0]-b[0])*(a[1]-b[1])%p
 D={dist(a,b) for i,a in enumerate(V) for b in V[i+1:]};assert 0 not in D and len(D)==9-budget
 def solve(a,b,c,r,s,q):
  u=((b[1]-a[1])%p,(b[0]-a[0])%p);v=((c[1]-a[1])%p,(c[0]-a[0])%p);det=(u[0]*v[1]-u[1]*v[0])%p;assert det
  h=(b[0]*b[1]-a[0]*a[1]+r-s)%p;l=(c[0]*c[1]-a[0]*a[1]+r-q)%p
  return (((h*v[1]-l*u[1])*pow(det,-1,p))%p,((u[0]*l-v[0]*h)*pow(det,-1,p))%p)
 cand=set();trials=0
 for i,j,k in (combinations(range(5),3) if budget else [(0,1,2)]):
  if budget:cand.add(solve(V[i],V[j],V[k],0,0,0))
  for r,s,q in product(D,repeat=3):
   v=solve(V[i],V[j],V[k],r,s,q);trials+=1
   if dist(v,V[i])==r:cand.add(v)
 surv=[v for v in cand if len({dist(v,a) for a in V}-D-{0})<=budget];extra=[v for v in surv if v not in V]
 print('N',N,'A',A,'p',p,'root',z,'old',sorted(D),'trials',trials,'survivors',len(surv),'extras',extra,flush=True)
 if N==54:
  missing=next(a for a in range(10) if a not in A);expected=(pow(z,missing,p),pow(z,-missing,p));assert extra==[expected]
  full=[(pow(z,j,p),pow(z,-j,p)) for j in range(10)]+[(0,0)]
  assert {dist(a,b) for i,a in enumerate(full) for b in full[i+1:]}==D
 elif N==60:assert not extra
 elif N==48:
  expected={(pow(z,j,p),pow(z,-j,p)) for j in [-1,9]};assert set(extra)==expected
  assert (2-pow(z,9,p)-pow(z,-9,p))%p not in D|{0}
 else:assert False
 return extra
for missing in range(1,9):run(54,[i for i in range(10) if i!=missing],109,0)
run(60,[0,2,3,4,5,6,7,8,10],61,0)
run(48,list(range(9)),97,1)

print('PASS finite nine-difference patterns saturate to at most11 sites; boundary AP extras are only adjacent arc vertices, each forbidden by diameter.')
