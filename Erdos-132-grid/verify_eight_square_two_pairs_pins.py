"""Exact inner-point obstruction for a square plus two antipodal pairs.
SymPy 1.14; pins at the square vertices give a short independent check.
"""
from itertools import combinations_with_replacement
from collections import Counter
from math import gcd
from sympy import QQ,Poly,Symbol,cyclotomic_poly
from sympy.polys.rings import ring
x=Symbol('i')
K=QQ.algebraic_field((Poly(x*x+1,x),x));I=K.unit
F,z=ring('z',K);O=F.one;Z=z*z
zz=Symbol('z')
B=O
for n in range(1,17):
 if n//gcd(n,4)<5:
  B*=F(dict(Poly(cyclotomic_poly(n,zz),zz,domain=QQ).terms()))
key=lambda p:tuple(sorted(p.items()))
for h in [0,1]:
 D=[2*Z]+[2*Z+e*p for p in [z**3+z,I*(z**3-z),I**(-h)*z**4+I**h*O] for e in [-1,1]]
 suffix=[(Z,O*z**3,O*z),(Z,-z**3,-z),
         (Z,I**h*z,I**(-h)*z**3),(Z,-I**h*z,-I**(-h)*z**3)]
 PP=[(d+e,e-d) for d,e in combinations_with_replacement(D,2)]
 stats=Counter();rows={}
 assert len(PP)==28
 for S,X in PP:
  for T,Y in PP:
   # x_coord=X/(4Z), y_coord=Y/(4Z)
   if not X and not Y:continue
   q2=X*X+Y*Y # 16Z^2 |q|^2
   if q2==16*Z*Z:continue
   Q=(8*Z*S-16*Z*Z-q2).gcd(S-T)
   assert Q # no unfixed nonzero radial family
   if Q.is_ground:continue
   while (0,) not in Q:Q=Q.quo(z)
   Q=Q.sqf_part().monic()
   Q=Q.quo(Q.gcd(B*(q2-16*Z*Z)))
   if Q.is_ground:continue
   stats[Q.degree()]+=1
   for f,n in Q.factor_list()[1]:
    for e in [-1,1]:
     for d in [-1,1]:
      P=e*X+d*I*Y;PR=e*X-d*I*Y
      if not all(any(not (8*Z*S-4*(P*pbar+PR*p)-16*Z*r).rem(f) for r in D) for _,p,pbar in suffix):
       continue
      rows[key(f)]=f
 assert stats==([{8:6,4:4,2:4,6:4},{8:10,4:4,2:4}][h])
 assert not rows
 print('Endpoint phase',h,': no noncentral inner point.')
