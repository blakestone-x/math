"""Exact four antipodal pairs with a four-term quotient AP; SymPy 1.14."""
from collections import Counter,defaultdict
from itertools import combinations,permutations
from sympy import QQ,Poly,Symbol,resultant
from sympy.polys.rings import ring
I0=Symbol('i')
K=QQ.algebraic_field((Poly(I0**2+1,I0),I0));I=K.unit
F,z=ring('z',K);O=F.one;Z=z**6
D=[4*Z]+[2*Z+e*(z**(6+2*j)+z**(6-2*j)) for j in range(1,4) for e in [-1,1]]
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
  p=p.lcm(g.gcd(r))
  if p==g:return g
 return p
def union(g,h):
 if not g or not h:return F.zero
 return g.lcm(h).monic()
factors={};row=defaultdict(list);ident=Counter()
for k in range(4):
 for l in range(2):
  allC=[e*(I**(-l)*z**(6+2*a-k)+I**l*z**(6-2*a+k)) for a in range(4) for e in [-1,1]]
  C=list({key(c):c for c in allC}.values())
  assert len(C)>=4
  count=Counter()
  for a,b in combinations(range(3),2):
   c0,c1=C[a],C[b]
   Q=c1-c0;Q2=Q*Q
   rem=[c for j,c in enumerate(C) if j not in [a,b]]
   for i,j in permutations(range(7),2):
    d0,d1=D[i],D[j];P=d0-d1;PQ=P*Q;BASE=Z*(Q2+P*P)
    unit=P*P-Q2
    if not unit:continue
    match=lambda c,d:BASE-PQ*c-Q2*d
    G0=G1=normalize(match(c0,d0))
    for c in rem:
     Rs=[match(c,d) for d in D]
     G1=union(G0,meet(G1,Rs));G0=meet(G0,Rs)
     if G1==O:break
    assert G1 # all generic unit-norm profiles already discarded above
    for g,e in G1.factor_list()[1]:
     g=g.monic()
     if not unit.rem(g):continue
     h=key(g);factors[h]=g;row[h].append((l,k,a,b,i,j,P,Q));count[g.degree()]+=1
  print(l,k,len(C),count,flush=True)
def pairings(I):
 if not I:
  yield []
  return
 p=I[0]
 for j in I[1:]:
  for L in pairings(tuple(k for k in I if k not in [p,j])):
   yield [(p,j)]+L
off={};identity=[]
for J in combinations(range(7),6):
 for ((a,b),(c,d),(e,f)) in pairings(J):
  U,V,W=D[a]+D[b],D[c]+D[d],D[e]+D[f]
  X,Y=U-V,U-W
  g=normalize(X.gcd(Y))
  if not g:
   assert U==4*Z
   identity.append(((a,b),(c,d),(e,f)))
   continue
  for h,e in g.factor_list()[1]:
   h=h.monic()
   if not (U-4*Z).rem(h):continue
   off[key(h)]=h
assert len(factors)==12 and not off and identity==[((1,2),(3,4),(5,6))]
print('Twelve axial field factors and no nonunit off-axis factors.')
zz,ss=Symbol('z'),Symbol('s')
fac=defaultdict(list)
for H,g in (factors|off).items():
 expr=sum(sum(a*I0**i for i,a in enumerate(reversed(c.to_list())))*zz**j for (j,),c in g.items())
 for p,e in Poly(resultant(I0**2+1,expr,I0),zz,domain=QQ).factor_list()[1]:
  fac[p.monic()].append(g)
assert len(fac)==10
T=[Poly(2,ss,domain=QQ),Poly(ss,ss,domain=QQ)]
for j in range(2,1+max(p.degree() for p in fac)//2):T.append(T[1]*T[-1]-T[-2])
active={};retained=set()
for p,rr in fac.items():
 if p.is_cyclotomic:
  order=next(m for m in range(1,300) if not Poly(zz**m-1,zz,domain=QQ).rem(p))
  torder=order//(2 if order%2==0 else 1)
  qorder=torder//(2 if torder%2==0 else 1)
  if qorder<7:continue
  retained.add(p)
 else:
  if p.degree()%2!=0:continue
  h=p.degree()//2
  if not all(p.nth(h+j)==p.nth(h-j) for j in range(1,h+1)):continue
  tr=Poly(p.nth(h),ss,domain=QQ)+sum(p.nth(h+j)*T[j] for j in range(1,h+1))
  n=tr.count_roots(QQ(7,5),QQ(2))
  if not n:continue
  retained.add(p)
 for g in rr:active[key(g)]=g
assert retained=={Poly(zz**4-QQ(3,2)*zz**2+1,zz,domain=QQ),Poly(zz**4-QQ(1,2)*zz**2+1,zz,domain=QQ)}
assert len(active)==2

def fiber(g):
 def red(p):return F(p).rem(g)
 iz,_,h=z.gcdex(g);assert h==O
 iz=red(iz)
 old={key(red(d*iz**6)) for d in D}
 assert len(old)==7
 core=[(red(e*z**(2*a)),red(e*iz**(2*a))) for a in range(4) for e in [-1,1]]
 assert len({(key(p),key(pb)) for p,pb in core})==8
 def inv(p):
  q,_,h=red(p).gcdex(g);assert h==O
  return red(q)
 cand={}
 def tryq(p,pb):
  p,pb=red(p),red(pb)
  if red(p*pb)==O:return
  ds=[red((p-q)*(pb-qb)) for q,qb in core]
  if all(ds) and len({key(d) for d in ds}-old)<=1:cand[(key(p),key(pb))]=(p,pb)
 for l,k,a,b,i,j,P,Q in row[key(g)]:
  if not red(Q):continue
  r=red(P*inv(Q))
  p,pb=red(r*I**l*z**k),red(r*I**(-l)*iz**k)
  for e in [-1,1]:
   tryq(e*p,e*pb)
   tryq(e*z**6*pb,e*iz**6*p)
 tryq(F.zero,F.zero)
 return len(cand)

for g in active.values():
 assert len(row[key(g)])==4 and fiber(g)==3
print('Two field fibers; exactly three off-circle candidates each, including the possible center.')
