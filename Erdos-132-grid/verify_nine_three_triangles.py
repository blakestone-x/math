"""Three complete triangle cosets, with 3-term AP quotient: exact projection."""
from sympy import QQ,Poly,Symbol,cyclotomic_poly,resultant
from sympy.polys.rings import ring
from itertools import combinations,permutations
from collections import defaultdict,Counter
x=Symbol('w')
K=QQ.algebraic_field((Poly(x*x+x+1,x),x))
w=K.unit
F,z=ring('z',K)
O=F.one
Z=z**4
def C(j,e):
 return w**(j%3)*z**(4+e)+w**((-j)%3)*z**(4-e)
D=[3*Z]+[2*Z-C(j,2*a) for a in [1,2] for j in range(3)]
key=lambda p:tuple(sorted(p.items()))
def normalize(g):
 if not g:return g
 if g.is_ground:return O
 while (0,) not in g:g=g.quo(z)
 return g.sqf_part().monic()
def meet(g,Rs):
 if g==O:return g
 if not g:
  if any(not r for r in Rs):return g
  p=O
  for r in Rs:p*=r
  return normalize(p)
 p=O
 for r in Rs:
  q=g.gcd(r)
  p=p.lcm(q)
  if p==g:return g
 return p
def union(g,h):
 if not g or not h:return F.zero
 return g.lcm(h).monic()
rows=defaultdict(list);fcts={}
ident=[]
for k in range(3):
 SS=[C(j,2*a-k) for a in range(3) for j in range(3)]
 R=list({key(c):c for c in SS}.values())
 assert len(R)==[8,6,5][k]
 n=Counter()
 for a,b in combinations(range(3),2):
  c0,c1=R[a],R[b]
  rem=[c for j,c in enumerate(R) if j not in [a,b]]
  Q=c1-c0;Q2=Q*Q
  for i,j in permutations(range(7),2):
   d0,d1=D[i],D[j]
   P=d0-d1;PQ=P*Q;BASE=(Q2+P*P)*Z
   X=lambda c,d:BASE-PQ*c-Q2*d
   G0=G1=normalize(X(c0,d0))
   for c in rem:
    Rs=[X(c,d) for d in D]
    if G0==G1==O:break
    G1=union(G0,meet(G1,Rs))
    G0=meet(G0,Rs)
   if not G1:
    ident.append((k,a,b,i,j,P==Q,P==-Q))
   elif G1!=O:
    for h,e in G1.factor_list()[1]:
     h=h.monic();keyh=key(h);fcts[keyh]=h;rows[keyh].append((k,a,b,i,j,P,Q))
     n[h.degree()]+=1
 assert n==[
  {1:246,2:71,3:4,4:33},
  {1:252,2:18,3:48,4:36},
  {1:234,2:57,3:36,4:27},
 ][k]
 print('axis type',k, 'verified',flush=True)
assert len(fcts)==22 and Counter(h.degree() for h in fcts.values())=={1:6,2:3,3:4,4:9}
assert len(ident)==4 and all(k%2==0 and plus and not minus for k,a,b,i,j,plus,minus in ident)
zz=Symbol('z')
fac=defaultdict(list)
for hx,h in fcts.items():
 f=sum(sum(a*x**k for k,a in enumerate(reversed(c.to_list())))*zz**j for (j,),c in h.items())
 n=Poly(resultant(x*x+x+1,f,x),zz,domain=QQ)
 for p,e in n.factor_list()[1]:fac[p.monic()].extend((h,row) for row in rows[hx])
ss=Symbol('s')
T=[Poly(2,ss,domain=QQ),Poly(ss,ss,domain=QQ)]
for j in range(2,1+max(p.degree() for p in fac)//2):T.append(T[1]*T[-1]-T[-2])
surv={}
for p,rr in fac.items():
 if p.is_cyclotomic:
  ord=next(m for m in range(1,300) if not Poly(zz**m-1,zz,domain=QQ).rem(p))
  to=ord//(2 if ord%2==0 else 1)
  qo=to//(3 if to%3==0 else 1)
  assert p==Poly(cyclotomic_poly(ord,zz),zz,domain=QQ)
  if qo>=5:surv[ord]=(qo,len(rr))
 else:
  if p.degree()%2:continue
  h=p.degree()//2
  if not all(p.nth(h-j)==p.nth(h+j) for j in range(1,h+1)):continue
  tr=Poly(p.nth(h),ss,domain=QQ)+sum(p.nth(h+j)*T[j] for j in range(1,h+1))
  n=tr.count_roots(QQ(17,10),QQ(2))
  assert not n
assert surv=={5:(5,3),10:(5,3),15:(5,6),30:(5,6)}
print('Three triangles verified: 22 field factors; any nontrivial physical attachment forces quotient step order 5 (regular 15-gon).')
