"""Aperiodic critical-plus-one AP5 quotient: exact nonunit projection. SymPy 1.14."""
from collections import Counter,defaultdict
from itertools import combinations,permutations
from sympy import QQ,Poly,Symbol,resultant
from sympy.polys.rings import ring
i0=Symbol('i')
K=QQ.algebraic_field((Poly(i0*i0+1,i0),i0));I=K.unit
F,z=ring('z',K);O=F.one;Z=z**8
key=lambda p:tuple(sorted(p.items()))
def norm(g):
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
  return norm(p)
 p=O
 for r in Rs:
  p=p.lcm(g.gcd(r))
  if p==g:return g
 return p
def pairings(J):
 if not J:
  yield [];return
 p=J[0]
 for q in J[1:]:
  for L in pairings(tuple(k for k in J if k not in [p,q])):
   yield [(p,q)]+L
def setup(e):
 D=[4*Z]+[2*Z+a*(z**(8+2*k)+z**(8-2*k)) for k in [1,2,3] for a in [-1,1]]
 D+=[2*Z-e*(z**16+O)]
 pts=[(1,0)]+[(b,k) for k in [1,2,3] for b in [-1,1]]+[(e,4)]
 return D,pts
fields={};oof={};rows={}
for e in [-1,1]:
 D,pts=setup(e);af={};of={};AR=defaultdict(list)
 for a in range(5):
  for l in range(2):
   C=[b*(I**(-l)*z**(8+2*k-a)+I**l*z**(8-2*k+a)) for b,k in pts]
   C=list({key(c):c for c in C}.values())
   c0,c1,*rem=C
   Q=c1-c0;Q2=Q*Q
   for i,j in permutations(range(8),2):
    P=D[i]-D[j];unit=P*P-Q2
    if not unit:continue
    B=Z*(Q2+P*P);PQ=P*Q
    eq=lambda c,d:B-PQ*c-Q2*d
    G=norm(eq(c0,D[i]))
    for c in rem:
     G=meet(G,[eq(c,d) for d in D])
     if G==O:break
    assert G
    for g,n in G.factor_list()[1]:
     g=g.monic()
     if not unit.rem(g):continue
     H=key(g);af[H]=g;AR[H].append((l,a,i,j,P,Q))
  print('axis',e,a,len(af),flush=True)
 for J in combinations(range(8),6):
  for ((a,b),(c,d),(f,g)) in pairings(J):
   U,V,W=D[a]+D[b],D[c]+D[d],D[f]+D[g]
   P=norm((U-V).gcd(U-W))
   if not P:
    assert U==4*Z
    continue
   for h,n in P.factor_list()[1]:
    h=h.monic()
    if not (U-4*Z).rem(h):continue
    of[key(h)]=h
 assert len(af)==(6 if e==-1 else 4) and len(of)==2
 print('Axial/off-axis field factors:',e,len(af),len(of),flush=True)
 fields[e]=af;oof[e]=of;rows[e]=AR
zz,ss=Symbol('z'),Symbol('s')
live={}
for e,af in fields.items():
 fac=defaultdict(list)
 for H,g in (af|oof[e]).items():
  f=sum(sum(a*i0**i for i,a in enumerate(reversed(c.to_list())))*zz**j for (j,),c in g.items())
  for p,n in Poly(resultant(i0*i0+1,f,i0),zz,domain=QQ).factor_list()[1]:fac[p.monic()].append(g)
 assert len(fac)==(5 if e==-1 else 4)
 T=[Poly(2,ss,domain=QQ),Poly(ss,ss,domain=QQ)]
 for j in range(2,1+max(p.degree() for p in fac)//2):T.append(T[1]*T[-1]-T[-2])
 for p,rr in fac.items():
  order=None
  if p.is_cyclotomic:
   order=next(m for m in range(1,500) if not Poly(zz**m-1,zz,domain=QQ).rem(p))
   if order//__import__('math').gcd(order,4)<9:continue
  if p.degree()%2:continue
  h=p.degree()//2
  if not all(p.nth(h+j)==p.nth(h-j) for j in range(1,h+1)):continue
  tr=Poly(p.nth(h),ss,domain=QQ)+sum(p.nth(h+j)*T[j] for j in range(1,h+1))
  n=tr.count_roots(QQ(7,5),QQ(2))
  if not n:continue
  print('live',e,order,p.as_expr(),n,len(rr),flush=True)
  for g in rr:live[e,key(g)]=g
assert not live
print('No eligible nonunit root for three full pairs with singleton endpoints.')
