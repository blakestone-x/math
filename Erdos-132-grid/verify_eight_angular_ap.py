"""Exact eight-term angular AP projection for step order >=15; SymPy 1.14."""
from sympy import QQ,Poly,Symbol,cyclotomic_poly
from sympy.polys.rings import ring
from itertools import combinations,permutations
from collections import Counter,defaultdict
F,z=ring('z',QQ);O=F.one;Z=z**14
C=lambda j:z**(14+abs(j))+z**(14-abs(j))
D=[2*Z-C(2*j) for j in range(1,8)]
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
def union(g,h):
 if not g or not h:return F.zero
 return g.lcm(h).monic()
fcts={};rows=defaultdict(list);idc=Counter()
def save(g,row,not_unit_rad):
 if not g:
  assert not not_unit_rad
  idc[row[0]]+=1
  return
 for h,e in g.factor_list()[1]:
  h=h.monic()
  if not not_unit_rad.rem(h):continue
  H=key(h);fcts[H]=h;rows[H].append(row)

for k in range(1,8):
 Cset=[C(j) for j in sorted({abs(2*l-k) for l in range(8)})]
 for a,b in combinations(range(3),2):
  c0,c1=Cset[a],Cset[b]
  rem=[c for j,c in enumerate(Cset) if j not in [a,b]]
  Q=c1-c0;Q2=Q*Q
  for i,j in permutations(range(7),2):
   P=D[i]-D[j];PQ=P*Q;BASE=Z*(P*P+Q2)
   eq=lambda c,d:BASE-PQ*c-Q2*d
   H0=H1=norm(eq(c0,D[i]))
   for c in rem:
    Rs=[eq(c,d) for d in D]
    H1=union(H0,meet(H1,Rs));H0=meet(H0,Rs)
    if H1==O:break
   save(H1,('axis',k,a,b,i,j,P,Q),P*P-Q2)
 print('axis',k,'factors',len(fcts),flush=True)
A1,B1=z**12-Z,z**16-Z
A2,B2=z**10-Z,z**18-Z
Q=A1*B2-A2*B1;Q2=Q*Q
for i,j,l in permutations(range(7),3):
 e,f=D[i]-D[j],D[i]-D[l]
 P=e*B2-f*B1;R=A1*f-A2*e
 PR=P*R
 if PR==Q2:continue
 BASE=Z*(Q2+PR)
 def rs(n):
  K=BASE-Q*(P*z**(14-2*n)+R*z**(14+2*n))
  return [K-d*Q2 for d in D]
 H=norm(BASE-Z*(P+R)*Q-D[i]*Q2)
 H=meet(H,rs(3))
 if H==O:continue
 RR={n:rs(n) for n in range(-4,8) if n not in range(4)}
 for a in range(5):
  need=[n for n in range(-a,8-a) if n not in range(4)]
  H0=H1=H
  for n in need:
   H1=union(H0,meet(H1,RR[n]));H0=meet(H0,RR[n])
   if H1==O:break
  save(H1,('off',a,i,j,l,P,R,Q),PR-Q2)
assert Counter(p.degree() for p in fcts.values())=={4:1,8:1,12:1} and idc=={'axis':3}
zz,ss=Symbol('z'),Symbol('s')
T=[Poly(2,ss,domain=QQ),Poly(ss,ss,domain=QQ)]
for j in range(2,1+max(p.degree() for p in fcts.values())//2):T.append(T[1]*T[-1]-T[-2])
live={}
for H,g in fcts.items():
 p=Poly.from_dict(dict(g),zz,domain=QQ)
 if p.is_cyclotomic:
  order=next(m for m in range(1,300) if not Poly(zz**m-1,zz,domain=QQ).rem(p))
  if order//(2 if order%2==0 else 1)<15:continue
 else:
  order=None
  if p.degree()%2:continue
  h=p.degree()//2
  if not all(p.nth(h-j)==p.nth(h+j) for j in range(1,h+1)):continue
  tr=Poly(p.nth(h),ss,domain=QQ)+sum(p.nth(h+j)*T[j] for j in range(1,h+1))
  if not tr.count_roots(QQ(0),QQ(2)):continue
 live[p]=[(order,row[:2]) for row in rows[H]]

assert live=={Poly(cyclotomic_poly(36,zz),zz,domain=QQ):[(36,('axis',7))]}
print('Three projected factors; only z of order 36 survives, at one signed midpoint-axis radius.')
