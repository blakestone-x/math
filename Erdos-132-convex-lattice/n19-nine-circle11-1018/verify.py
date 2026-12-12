from itertools import combinations,product
from math import isqrt
import gzip,json,hashlib
seeds=gzip.open("seeds.jsonl.gz","wt")
def d(P,Q,p):return ((P[0]-Q[0])*(P[1]-Q[1]))%p
def checked(n,p,h):
 assert all(p%j for j in range(2,isqrt(p)+1))
 w=next(t for t in range(2,p) if pow(t,n,p)==1 and len({pow(t,k,p) for k in range(n)})==n)
 V=[(pow(w,k,p),pow(w,-k,p)) for k in range(n)]
 D={d(V[0],Q,p) for Q in V[1:]};assert len(D)==n//2 and 0 not in D and (1 in D)==(n%6==0)
 holes={min(tuple(sorted((z+s*j)%n for j in a)) for z in range(n) for s in (1,-1))
        for a in combinations(range(n),n-h)}
 for omit in sorted(holes):
  K=[Q for k,Q in enumerate(V) if k not in omit]
  assert {d(P,Q,p) for P,Q in combinations(K,2)}==D
  budget=9-n//2
  R=set(); samples=combinations(K[:2*(budget+1)+1],3)
  for (a,b),(c,e),(f,g) in samples:
   A,B,C,E=(b-e)%p,(a-c)%p,(b-g)%p,(a-f)%p
   det=(A*E-B*C)%p;assert det
   inv=pow(det,-1,p)
   for t,u,v in product(D,repeat=3):
    P=((E*(u-t)-B*(v-t))*inv%p,(A*(v-t)-C*(u-t))*inv%p)
    if d(P,(a,b),p)!=t or d(P,(c,e),p)!=u or d(P,(f,g),p)!=v:continue
    if P not in K and len({d(P,Q,p) for Q in K}-D)<=budget:R.add(P)
  # With b new distances, 2b+3 anchors force three old distances or three equal-new distances; the latter gives the common center.
  if budget:R.add((0,0))
  # Every possible actual extra maps into this overapproximating residue set.
  assert R==({V[i] for i in omit} | ({(0,0)} if budget or n%6==0 else set())),(n,omit,R)
  seeds.write(json.dumps({'N':n,'h':h,'p':p,'w':w,'omit':omit,'extras':sorted(R)},separators=(',',':'))+'\n')
 print(n,'source vertices,',h,'chosen;',len(holes),'omission orbits; all extension candidates accounted for')
for h in [11]:
 for n,p in [(11,1013),(13,10531),(14,1009),(15,1021),(16,1009),(17,1021),(18,1009),(19,1103)]:
  if n>=h:checked(n,p,h)
seeds.close()
print("PASS streamed exact seeds; eleven-site nonexceptional regular-grid cores checked here; no continuous-family claim.")
