from itertools import combinations,product
from math import isqrt

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def run(N,h):
 p=next(p for p in range(2000,4000)if (p-1)%N==0 and prime(p))
 root=next(g for g in range(2,p)if len({pow(g,k,p)for k in range(N)})==N and pow(g,N,p)==1)
 V=[(pow(root,k,p),pow(root,-k,p))for k in range(N)]
 def ds(a,b):return (a[0]-b[0])*(a[1]-b[1])%p
 old={ds(V[0],v)for v in V[1:]};assert len(old)==N//2 and 0 not in old
 assert (1 in old)==(N%6==0)
 orbits=set()
 for omit in combinations(range(N),N-h):
  can=min(sum(1<<((a+sg*j)%N)for j in omit)for a in range(N)for sg in [-1,1]);orbits.add(can)
 b=9-len(old);trials=0
 for mask in sorted(orbits):
  K=[V[i]for i in range(N)if not(mask>>i&1)];assert len(K)==h
  assert {ds(a,b)for a,b in combinations(K,2)}==old
  anchors=(K[::2]+K[1::2])[:2*b+3]
  candidates=set()
  for a,v,w in combinations(anchors,3):
   A=(v[1]-a[1])%p;B=(v[0]-a[0])%p;C=(w[1]-a[1])%p;F=(w[0]-a[0])%p
   det=(A*F-B*C)%p;assert det;iv=pow(det,-1,p)
   for r,s,t in product(sorted(old),repeat=3):
    trials+=1;x=(F*(r-s)-B*(r-t))*iv%p;y=(A*(r-t)-C*(r-s))*iv%p;q=(x,y)
    if ds(q,a)==r:candidates.add(q)
  accepted={q for q in candidates if q not in K and len({ds(q,a)for a in K}-old)<=b}
  if b:accepted.add((0,0))
  expected={V[i]for i in range(N)if mask>>i&1}
  if b or N%6==0:expected.add((0,0))
  assert accepted==expected,(N,h,p,mask,accepted^expected)
 print('PASS',h,N,'p',p,'root',root,'orbits',len(orbits),'old assignments',trials,flush=True)
 return len(orbits)
counts={h:sum(run(N,h)for N in range(h,20))for h in [14,13]}
assert counts=={14:462,13:1122}
print('PASS independent alternate-prime, alternate-anchor, bitmask-orbit saturation:',counts)
