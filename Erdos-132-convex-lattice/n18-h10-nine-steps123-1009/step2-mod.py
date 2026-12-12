from itertools import combinations,product,accumulate
P=1009
assert all(P%d for d in range(2,32))
def d(a,b):return (a[0]-b[0])*(a[1]-b[1])%P
def find(n,A,budget):
 w=next(t for t in range(2,P) if pow(t,n,P)==1 and len({pow(t,k,P) for k in range(n)})==n)
 V=[(pow(w,k,P),pow(w,-k,P)) for k in A]
 C=(0,0);S=V+[C]
 D={d(a,b) for a,b in combinations(S,2)}
 assert len({d(V[0],(pow(w,k,P),pow(w,-k,P))) for k in range(n)})==1+n//2 and 1 in D
 assert len(D)==9-budget and 0 not in D
 N=set();K=0
 for (a,b),(c,e),(f,g) in combinations(V[:(5 if budget else 3)],3):
  A,B,C,E=(b-e)%P,(a-c)%P,(b-g)%P,(a-f)%P
  det=(A*E-B*C)%P;assert det;inv=pow(det,-1,P)
  for t,u,v in product(D,repeat=3):
   q=((E*(u-t)-B*(v-t))*inv%P,(A*(v-t)-C*(u-t))*inv%P)
   K+=1
   if q in S or 1 not in (d(q,V[0]),d(q,V[-1])):continue
   if len({d(q,x) for x in S}-D)<=budget:N.add(q)
 assert not N,(n,A,N)
 print(n,w,tuple(V[0]),len(D),K,len(N),sorted(N))
find(42,list(range(9)),1)
for i in [1,2,3,4,5,6]:
 g=[1]*8;g[i]=2;find(48,[0]+list(accumulate(g)),0)
find(48,[0]+list(accumulate([2,1,1,1,1,1,1,2])),0)
