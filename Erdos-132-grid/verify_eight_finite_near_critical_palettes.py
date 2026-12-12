"""Finite cyclic palettes from the critical-plus-one angular reduction. SymPy 1.14."""
from collections import Counter
from itertools import combinations,permutations
from sympy import QQ,Poly,Symbol,cyclotomic_poly
from sympy.polys.rings import ring
x=Symbol('x');R,y=ring('y',QQ)
T=[2*R.one,y]
for j in range(2,50):T.append(y*T[-1]-T[-2])
def field(m):
 cyclo=Poly(cyclotomic_poly(m,x),x,domain=QQ)
 h=cyclo.degree()//2
 P=cyclo.nth(h)*R.one+sum(cyclo.nth(h+j)*T[j] for j in range(1,h+1))
 return QQ.algebraic_field((Poly(P.as_expr(x),x,domain=QQ),x))
def offaxis(m,omits):
 K=field(m);O,Z=K.one,K.zero;t=K.unit
 S=O-t*t/4
 C=[2*O,t];U=[Z,O]
 for j in range(2,m):C.append(t*C[-1]-C[-2]);U.append(t*U[-1]-U[-2])
 D=[2*O-C[j] for j in range(1,1+m//2)]
 pals=[set(d for j,d in enumerate(D,1) if j not in miss) for miss in omits]
 assert len(set(map(len,pals)))==1 and len(pals[0]) in [7,8]
 Ds=set().union(*pals)
 triples=tuple((A,A-B,A-C) for A,B,C in permutations(Ds,3))
 tested=intercepts=0; possibles=set()
 for G1 in range(1,m//3+1):
  for G2 in range(G1,(m-G1)//2+1):
   j,l=G1,G1+G2
   aj,bj=C[j]-2*O,2*S*U[j]
   ak,bk=C[l]-2*O,2*S*U[l]
   den=aj*bk-ak*bj
   d2=den*den;assert den
   for d0,A,B in triples:
    tested+=1
    X=A*bk-B*bj;Y=aj*B-ak*A
    if (O-d0)*d2+X*X+S*Y*Y-2*X*den:continue
    intercepts+=1
    X/=den;Y/=den
    if not X and not Y:continue
    vals={d0+2*X-X*C[j]-2*S*Y*U[j] for j in range(m)}
    if len(vals)!=m:continue
    if any(p<=vals for p in pals):possibles.add((X,Y))
 return tested,intercepts,len(possibles)
def axes(m,omits):
 K=field(2*m);O,Z=K.one,K.zero;u=K.unit
 C=[2*O,u]
 for j in range(2,2*m+1):C.append(u*C[-1]-C[-2])
 D=[2*O-C[2*j] for j in range(1,m//2+1)]
 pals=[set(d for j,d in enumerate(D,1) if j not in miss) for miss in omits]
 Ds=set().union(*pals)
 aa=[];supports=[Counter() for P in pals]
 needed=2*len(pals[0])-8
 for k in [0,1]:
  H=Counter(C[abs(2*j-k)] for j in range(m))
  tests=0;qs=set();bad=set()
  for a,b in combinations(H,2):
   Q=b-a
   for d,e in permutations(Ds,2):
    tests+=1
    r=(d-e)/Q
    if r in [O,-O,Z] or O+r*r-r*a!=d:continue
    qs.add(r)
  for r in qs:
   vals=[O+r*r-r*C[abs(2*j-k)] for j in range(m)]
   for p,S in zip(pals,supports):
    ids=[j for j,d in enumerate(vals) if d in p]
    if len(ids)>=needed:bad.add(r)
    if len(ids)<8:continue
    # Each scaled candidate occupies one axis of the selected parity.
    # m/2 rotations suffice since opposite signed radius is also tested.
    for a in range(m//2):
     J=sorted((j+a)%m for j in ids)
     for A in combinations(J,8):S[A]+=1
  aa.append((tests,len(qs),len(bad)))
 return aa,[(len(S),max(S.values(),default=0)) for S in supports]
groups={18:[{j} for j in range(1,9)],
        20:[{5,j} for j in range(1,10) if j!=5]+[{j,10-j} for j in range(1,5)],
        24:[{3,9,j,12-j} for j in [1,2,4,5]]}

expected={
18:((13608,372,0),[(3240,20,0),(2592,8,0)],[(0,0)]*8),
20:((23760,520,0),[(4950,16,0),(4050,0,0)],[(0,0)]*12),
24:((34560,558,0),[(7020,22,2),(5940,12,4)],[(24,1),(48,1),(0,0),(24,1)]),
}
for m,L in groups.items():
 data=offaxis(m,L),*axes(m,L)
 assert data==expected[m]
 print(m,len(L),data,flush=True)
L=[{3,9}]
assert offaxis(18,L)==(5670,180,0)
stats,support=axes(18,L)
assert [p[-1] for p in stats]==[0,0] and support==[(0,0)]
print("The seven-chord R18 palette missing steps 3 and 9 also has no nonunit additions.")
