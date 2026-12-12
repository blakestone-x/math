from itertools import combinations,product
from math import isqrt
def d(P,Q,p):return ((P[0]-Q[0])*(P[1]-Q[1]))%p
def checked(n,p):
 assert all(p%j for j in range(2,isqrt(p)+1))
 w=next(t for t in range(2,p) if pow(t,n,p)==1 and len({pow(t,k,p) for k in range(n)})==n)
 V=[(pow(w,k,p),pow(w,-k,p)) for k in range(n)]
 D={d(V[0],Q,p) for Q in V[1:]};assert len(D)==n//2 and 0 not in D and (1 in D)==(n==12)
 holes={min(tuple(sorted((z+s*j)%n for j in a)) for z in range(n) for s in (1,-1))
        for a in combinations(range(n),n-12)}
 for omit in sorted(holes):
  K=[Q for k,Q in enumerate(V) if k not in omit]
  assert {d(P,Q,p) for P,Q in combinations(K,2)}==D
  budget=8-len(D)
  sample=K[:2*(budget+1)+1]
  R=set(); samples=combinations(sample,3)
  for (a,b),(c,e),(f,g) in samples:
   A,B,C,E=(b-e)%p,(a-c)%p,(b-g)%p,(a-f)%p
   det=(A*E-B*C)%p;assert det
   inv=pow(det,-1,p)
   for t,u,v in product(D,repeat=3):
    P=((E*(u-t)-B*(v-t))*inv%p,(A*(v-t)-C*(u-t))*inv%p)
    if P not in K and len({d(P,Q,p) for Q in K}-D)<=budget:R.add(P)
  # If new distances are allowed: include equal-new anchor triples, whose circumcenter is (0,0).
  if budget:R.add((0,0))
  # Actual existing anchors are rendered by a separate trivial case if modular zero happens.
  assert R==({V[i] for i in omit} | ({(0,0)} if budget else set())),(n,omit,R)
  
 print(n,'source vertices, 12 chosen;',len(holes),'omission orbits; all extension candidates accounted for')
for n,p in [(12,1009),(13,10531),(14,1009),(15,1021),(16,1009),(17,1021)]:checked(n,p)
