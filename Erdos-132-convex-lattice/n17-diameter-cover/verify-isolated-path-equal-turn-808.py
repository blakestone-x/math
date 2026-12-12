from itertools import combinations,product
from collections import defaultdict,Counter
q=1009; z=2
assert all(q%d for d in range(2,32))
sqroots={i*i%q:i for i in range(q)}; db=next(a for a in range(2,q) if a not in sqroots)
# Elements represented by integer encoding a+q*b, b the coefficient of sqrt(db)
def elem(a,b=0):return (a%q)+q*(b%q)
def pair(a):return (a%q,a//q)
def add(a,b):x,y=pair(a);X,Y=pair(b);return elem(x+X,y+Y)
def sub(a,b):x,y=pair(a);X,Y=pair(b);return elem(x-X,y-Y)
def mul(a,b):x,y=pair(a);X,Y=pair(b);return elem(x*X+y*Y*db,x*Y+y*X)
def sc(a,b):x,y=pair(b);return elem(a*x,a*y)
def sq(a):return mul(a,a)
def dist(P,Q):return add(sq(sub(P[0],Q[0])),sq(sub(P[1],Q[1])))
def roots(A,B,C):
 if not A%q:raise ValueError('isotropic line')
 d=(B*B-4*A*C)%q
 r=elem(sqroots[d]) if d in sqroots else elem(0,sqroots[d*pow(db,-1,q)%q])
 return [sc(pow(2*A,-1,q),add(-B%q,sc(s,r))) for s in [-1,1]]
c=(z+pow(z,-1,q))*pow(2,-1,q)%q;s=(z-pow(z,-1,q))*pow(2*sqroots[q-1],-1,q)%q
t=(0,0);P=[t];step=(1,0)
for k in range(5):
 t=((t[0]+step[0])%q,(t[1]+step[1])%q);P.append(t)
 step=((-c*step[0]+s*step[1])%q,(-s*step[0]-c*step[1])%q)
S=sorted({dist(a,b) for a,b in combinations(P,2)});assert len(S)==5
pool=set()
def dot(U,V):return sum(i*j for i,j in zip(U,V))%q
def minus(A,B):return tuple((a-b)%q for a,b in zip(A,B))
for a,b,c in combinations(P,3):
 U=minus(b,a);V=minus(c,a);D=2*(U[0]*V[1]-U[1]*V[0]);idx=pow(D,-1,q)
 for A,B,C in product(S,repeat=3):
  L=A-B+dot(U,U);M=A-C+dot(V,V);Y=((L*V[1]-M*U[1])*idx%q,(U[0]*M-V[0]*L)*idx%q)
  if dot(Y,Y)==A:pool.add(((Y[0]+a[0])%q,(Y[1]+a[1])%q))
 # The transversality of all bisector-circle intersections at anchors is also checked below.
 if (a,b,c)==tuple(P[:3]):
  L=dot(U,U);M=dot(V,V);center=((a[0]+(L*V[1]-M*U[1])*idx)%q,(a[1]+(U[0]*M-V[0]*L)*idx)%q);pool.add(center)
for a,b in combinations(P,2):
 m=tuple((x+y)*pow(2,-1,q)%q for x,y in zip(a,b));u=minus(b,a);v=(-u[1],u[0])
 for c,R in product(P,S):
  o=minus(m,c)
  A,B,C=dot(v,v),2*dot(v,o),dot(o,o)-R
  if (B*B-4*A*C)%q==0:
   # A repeated root coinciding with an anchor would need extra multiplicity.
   l=(-B*pow(2*A,-1,q))%q; assert tuple((t+l*e)%q for t,e in zip(m,v)) not in P
  for l in roots(A,B,C):
   pool.add(tuple(add(t,sc(e,l)) for t,e in zip(m,v)))
Ps=defaultdict(list)
for p in pool:
 pat=tuple(dist(p,x) for x in P); unknown=frozenset(set(pat)-set(S))
 if len(unknown)<=2:Ps[unknown].append((p,pat))
print('all, surviving, types', len(pool), sum(map(len,Ps.values())),Counter(len(s) for s in Ps))
single={a for s in Ps if len(s)==1 for a in s}
Ufrom={s for s in Ps if len(s)==2}|{frozenset([a,b]) for a,b in combinations(single,2)}|set(Ps)
from itertools import combinations_with_replacement
records=[(p,s,pat) for s,ps in Ps.items() for p,pat in ps if p not in P]
GHOST=q*q
val=sorted(set(S)|{v for _,s,_ in records for v in s}|{GHOST})
radius=dist(center,P[0]);assert radius not in S and all(dist(center,p)==radius for p in P)
hi=0
for L,M in combinations_with_replacement(val,2):
 labels=S+[L,M]; count=Counter(labels); pools=[(p,pat) for p,_,pat in records if all(count[u] for u in pat)]
 total=0
 for p,pat in pools:
  # Every noncenter candidate cover uses at least one known distance; at this fiber the center has none.
  ms=sorted(count[v] for v in pat); total+=1 if p==center else ms[0]*ms[1]*ms[2]
 hi=max(hi,total)
print('chain palette',S,'center radius squared',radius,'nonanchor candidates',len(records),'shared-label capacity',hi)
assert len(pool)==389 and len(records)==35 and radius==785 and hi==4
