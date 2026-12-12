"""Nine angular AP: exact scan for a noncentral attachment when the step has order >=17."""
from sympy import QQ,Poly,Symbol,cyclotomic_poly
from sympy.polys.rings import ring
from collections import defaultdict,Counter
from itertools import permutations
F,z=ring('z',QQ)
O=F.one
Z=z**16
def C(j):
 j=abs(j)
 return z**(16+j)+z**(16-j)
D=[2*Z-C(2*j) for j in range(1,9)]
key=lambda p:tuple(sorted(p.items()))
fcts={}
cand=defaultdict(list)
ident=[]
for k in range(1,9):
 projs=sorted({abs(2*j-k) for j in range(9)})
 cs=[C(j) for j in projs]
 c0,c1,*rest=cs
 Q=c1-c0;Q2=Q*Q
 count=Counter()
 for i,j in permutations(range(8),2):
  d0,d1=D[i],D[j]
  P=d0-d1;P2=P*P
  B=Z*(Q2+P2);PQ=P*Q
  X=lambda c,d:B-PQ*c-d*Q2
  g=X(c0,d0)
  live=[]
  if g:
   for h,e in g.factor_list()[1]:
    if h==z:continue
    live.append(h.monic())
  for c in rest:
   if not g: # generic pivot equivalence: one matched polynomial can be zero
    L=[X(c,d) for d in D]
    if any(not h for h in L):continue
    g=O
    for h in L:g*=h
    live=[h.monic() for h,e in g.factor_list()[1] if h!=z]
   else:
    live=[h for h in live if any(not X(c,d).rem(h) for d in D)]
   if g and not live:break
  if not g:
   ident.append((k,i,j,P==Q,P==-Q))
  for h in live:
   count[h.degree()]+=1
   hx=key(h);fcts[hx]=h
   cand[hx].append((k,P,Q,i,j))
 print('axis',k,projs,count,flush=True)

assert not ident and len(fcts)==24
assert Counter(h.degree() for h in fcts.values())=={1:2,2:3,4:4,6:2,8:5,10:2,12:3,16:3}
x=Symbol('x')
survivors={}
orders=set()
for hx,h in fcts.items():
 p=Poly.from_dict(dict(h),x,domain=QQ)
 assert p.is_cyclotomic
 order=next(m for m in range(1,151) if not Poly(x**m-1,x,domain=QQ).rem(p))
 assert p==Poly(cyclotomic_poly(order,x),x,domain=QQ)
 orders.add(order)
 if order//(2 if order%2==0 else 1)>=17:
  survivors[order]=[(k,i,j) for k,P,Q,i,j in cand[hx]]
assert survivors=={m:[(k,7,6) for k in [1,3,5,7]] for m in [17,34]}
print('24 cyclotomic factors, orders',sorted(orders))
print('Nine-term angular AP verified: possible noncentral attachments only with step order 17.')
