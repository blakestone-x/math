from itertools import combinations, product
def d(P,Q,p):return ((P[0]-Q[0])*(P[1]-Q[1]))%p
def mcase(n,p):
 assert all(p%j for j in range(2,int(p**.5)+1))
 w=next(t for t in range(2,p) if pow(t,n,p)==1 and len({pow(t,k,p) for k in range(n)})==n)
 V=[(pow(w,k,p),pow(w,-k,p)) for k in range(n)]
 D={d(V[0],Q,p) for Q in V[1:]}
 assert len(D)==n//2 and 0 not in D and 1 not in D
 holes=[(0,)] if n==16 else [(0,k) for k in range(1,9)]
 for omit in holes:
  K=[Q for k,Q in enumerate(V) if k not in omit]
  assert {d(P,Q,p) for P,Q in combinations(K,2)}==D
  (a,b),(c,e),(f,g)=K[:3]
  A,B,C,E=(b-e)%p,(a-c)%p,(b-g)%p,(a-f)%p
  det=(A*E-B*C)%p; assert det
  Dinv=pow(det,-1,p); R=set()
  for t,u,v in product(D,repeat=3):
   P=((E*(u-t)-B*(v-t))*Dinv%p,(A*(v-t)-C*(u-t))*Dinv%p)
   if all(d(P,Q,p) in D for Q in K): R.add(P)
  assert R=={V[i] for i in omit},(n,omit,R)
  print(n,omit,'all candidates are omitted vertices',len(R))
mcase(16,1009);mcase(17,1021)
