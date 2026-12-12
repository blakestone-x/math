"""Eight of two rotated regular pentagons: no noncentral off-circle attachment.
Exact SymPy 1.14 polynomial certificate, no input files.
"""
from collections import Counter,defaultdict
from itertools import combinations,permutations
from sympy import QQ,Poly,Symbol,resultant
from sympy.polys.rings import ring
u0=Symbol('u')
K=QQ.algebraic_field((Poly(u0**4+u0**3+u0**2+u0+1,u0),u0));w=K.unit
W=lambda i:w**(i%5)
F,z=ring('z',K);O=F.one;Z=z*z
D=[(K.convert(2)-W(j)-W(-j))*Z for j in [1,2]]
D += [2*Z-W(j)*z**4-W(-j)*O for j in range(5)]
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
def extend(G,cases,misses):
 H=[G]*(misses+1)
 for Rs in cases:
  for k in range(misses,-1,-1):
   H[k]=union(H[k-1],meet(H[k],Rs)) if k else meet(H[k],Rs)
  if H[-1]==O:break
 return H[-1]
factors={};row=defaultdict(list);ident=Counter()
def save(g,record,unit):
 if not g:
  ident[(record[0],not unit)]+=1
  assert not unit
  return
 for h,e in g.factor_list()[1]:
  h=h.monic()
  if not unit.rem(h):continue
  k=key(h);factors[k]=h;row[k].append(record)

for k in [0,1]:
 allC=[W(j)*z**(2+2*a-k)+W(-j)*z**(2-2*a+k) for a in [0,1] for j in range(5)]
 C=list({key(c):c for c in allC}.values())
 assert len(C)==[8,5][k]
 misses=[3,2][k]
 for a,b in combinations(range(misses+2),2):
  Q=C[b]-C[a];Q2=Q*Q
  rem=[c for j,c in enumerate(C) if j not in [a,b]]
  for i,j in permutations(range(7),2):
   P=D[i]-D[j];PQ=P*Q;BASE=Z*(P*P+Q2)
   unit=P*P-Q2
   if not unit:continue
   X=lambda c,d:BASE-PQ*c-Q2*d
   G=normalize(X(C[a],D[i]))
   G=extend(G,([X(c,d) for d in D] for c in rem),misses)
   save(G,('axis',k,a,b,i,j,P,Q),unit)
 assert not factors and not ident
 print('Axis projection',k,'has no nonunit factors.',flush=True)

A1,B1=(W(-1)-K.one)*Z,(W(1)-K.one)*Z
A2,B2=(W(-2)-K.one)*Z,(W(2)-K.one)*Z
Q=A1*B2-A2*B1;Q2=Q*Q
anchors=[(W(j)*z**(2+2*a),W(-j)*z**(2-2*a)) for a in [0,1] for j in range(5)]
for i,j,l in permutations(range(7),3):
 e,f=D[i]-D[j],D[i]-D[l]
 P=e*B2-f*B1;R=A1*f-A2*e;PR=P*R
 unit=PR-Q2
 if not unit:continue
 BASE=Z*(Q2+PR)
 G=normalize(BASE-Z*(P+R)*Q-D[i]*Q2)
 cases=([BASE-Q*(P*pjbar+R*pj)-d*Q2 for d in D] for pj,pjbar in anchors[3:])
 G=extend(G,cases,3)
 save(G,('off',i,j,l,P,R,Q),unit)

assert not factors and not ident
print('Off-axis projection has no nonunit factors; two-pentagon eight-anchor branch verified.')
