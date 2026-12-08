"""Exact rank-zero circle geometry; takes the C++ verifier output as an optional file."""
from pathlib import Path
from sys import argv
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
 assert all(len(p)==8 for p in pals)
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
 aa=[]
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
   vals={O+r*r-r*c:cnt for c,cnt in H.items()}
   if any(sum(vals.get(d,0) for d in p)>=8 for p in pals):bad.add(r)
  aa.append((tests,len(qs),len(bad)))
 return aa


groups={18:[{9}],19:[{j} for j in range(1,10)],20:[{j,10} for j in [2,4,6,8]]}
if len(argv)>1:
 expected={(m,tuple(j for j in range(1,m//2+1) if j not in miss))
           for m,L in groups.items() for miss in L}
 got=set()
 for line in Path(argv[1]).read_text().splitlines():
  bits=line.split()
  if bits and bits[0]=='P':got.add((int(bits[1]),tuple(map(int,bits[2:]))))
 assert got==expected
checks={
 18:((9072,309,0),[(2520,20,0),(2016,6,0)]),
 19:((15120,399,0),[(3240,0,0),(3240,0,0)]),
 20:((16632,440,0),[(3960,16,0),(3240,0,0)]),
}
for m,L in groups.items():
 data=offaxis(m,L),axes(m,L)
 assert data==checks[m]
 print(m,len(L),data,flush=True)
print('All 14 rank-zero palettes verified; no noncentral off-circle attachment.')
