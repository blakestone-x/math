"""Eight-circle angular single-coset: exact regular m=9..17 screens.
Imports the published nonagon and cyclotomic axis checks, plus SymPy 1.14.
"""
from collections import Counter
from itertools import permutations,combinations
from sympy import QQ,Poly,Symbol,cyclotomic_poly
from sympy.polys.rings import ring
from verify_nine_concyclic import run as regular_axis, nonagon
x=Symbol('x');R,y=ring('y',QQ)
T=[2*R.one,y]
for j in range(2,40):T.append(y*T[-1]-T[-2])
def scalar_domain(m):
 cy=Poly(cyclotomic_poly(m,x),x,domain=QQ)
 h=cy.degree()//2
 P=cy.nth(h)*R.one+sum(cy.nth(h+j)*T[j] for j in range(1,h+1))
 return QQ.algebraic_field((Poly(P.as_expr(x),x,domain=QQ),x))
def off_axis(m):
 K=scalar_domain(m)
 O,Z=K.one,K.zero
 t=K.unit
 S=O-t*t/4
 T=[2*O,t]
 U=[Z,O]
 for j in range(2,m):T.append(t*T[-1]-T[-2]);U.append(t*U[-1]-U[-2])
 D=[2*O-c for c in T[1:1+m//2]]
 assert len(set(D))==m//2
 tries=0;inter=0;good=Counter();witness=[]
 for G1 in range(1,m//3+1):
  for G2 in range(G1,(m-G1)//2+1):
   G3=m-G1-G2
   assert G1<=G2<=G3
   j,k=G1,G1+G2
   aj,bj=T[j]-2*O,2*S*U[j]
   ak,bk=T[k]-2*O,2*S*U[k]
   den=aj*bk-ak*bj
   assert den
   d2=den*den
   for d0,dj,dk in permutations(D,3):
    tries+=1
    A,B=d0-dj,d0-dk
    X=A*bk-B*bj
    Y=aj*B-ak*A
    if (O-d0)*d2+X*X+S*Y*Y-2*X*den:continue
    inter+=1
    X/=den;Y/=den
    if not X and not Y:continue
    vals=[d0+2*X-X*T[j]-2*S*Y*U[j] for j in range(m)]
    # Repeated radii means it lies on a full-polygon axis; elsewhere
    # eight anchors need all L old colors to have <=8 total.
    if len(set(vals))<m:continue
    assert Z not in vals
    oldhits=len(set(vals)&set(D))
    good[oldhits]+=1
    if oldhits==len(D):witness.append((X,Y,j,k))
 print(m,tries,inter,dict(good),'potential off-axis',len(witness),flush=True)
 return tries,inter,good,len(witness)
def canon_subset(m,B):
 return min(tuple(sorted(((q*x+a)%m for x in B))) for a in range(m) for q in [-1,1])
def small_axis(m):
 K=scalar_domain(2*m)
 F,r=ring('r',K);one=F.one
 O,Z=K.one,K.zero;t=K.unit
 T=[2*O,t]
 for j in range(2,2*m+1):T.append(t*T[-1]-T[-2])
 D=[2*O-T[j] for j in range(2,2*(m//2)+1,2)];M=8-len(D)
 key=lambda p:tuple(sorted(p.items()))
 sc=lambda x:F({(0,):x})
 old={key(sc(d)) for d in D}
 def minimal(y,g):
  if y.is_ground:return r-y
  y0,y1=y.get((0,),Z),y[1,]
  return sum(c*(r-sc(y0))**j*y1**(g.degree()-j) for (j,),c in g.items())
 def rads(k):
  pts=[T[abs(2*j-k)] for j in range(m)]
  G={}
  if m!=12:
   for c in set(pts):
    for d in D:
     expr=r*r-c*r+sc(O-d)
     for g,e in expr.factor_list()[1]:
      g=g.monic()
      if g in [r,r-one,r+one]:continue
      G[key(g)]=g
  else:
   for a,b in combinations(set(pts),2):
    for d,e in permutations(D,2):
     q=(d-e)/(b-a)
     if q in [Z,O,-O] or O+q*q-q*a!=d:continue
     if sum(O+q*q-q*c in D for c in pts)<4:continue
     g=r-sc(q);G[key(g)]=g
  out=[]
  for g in G.values():
   Y=[(one+r*r-r*c).rem(g) for c in pts]
   vals={key(y):key(minimal(y,g)) for y in Y if key(y) not in old}
   out.append((g,[key(y) for y in Y],vals))
  return out
 axis=[rads(k) for k in (range(1) if m==9 else range(m))]
 print('m, axis factor counts',m,[len(A) for A in axis],flush=True)
 cases=[B for B in combinations(range(m),m-8) if B==canon_subset(m,B)]
 capcount=Counter()
 for B in cases:
  A=[j for j in range(m) if j not in B]
  rows=[]
  for k,L in enumerate(axis):
   for g,y,vals in L:
    new=set(y[j] for j in A)-old
    if len(new)>M:continue
    S=Counter(vals[q] for q in new)
    if not S:print('all old!',m,B,k,g.as_expr(),flush=True)
    rows.append((k,g,S,g.degree()))
  def code(C):return frozenset(C.items())
  prof={code(s):s for k,g,s,n in rows}
  C0=Counter()
  visit={code(C0):C0}
  for P in prof.values():
   for Q in tuple(visit.values()):
    L=P|Q
    if sum(L.values())<=M:visit[code(L)]=L
  center=Counter([key(r-one)]) if O not in D else Counter()
  cap=0
  for C in visit.values():
   for zc in [0,1]:
    if zc and sum((C|center).values())>M:continue
    selected=[(k,g,s,n) for k,g,s,n in rows if s<=C]
    cap=max(cap,sum(n for k,g,s,n in selected)+zc)
  capcount[cap]+=1

 print('omitted sets and safe membership caps',m,len(cases),capcount)
 return len(cases),capcount

if __name__=='__main__':
 expected={
  9:(168,27,{}),10:(480,38,{3:2}),11:(600,55,{}),12:(1440,98,{3:2}),
  13:(1680,104,{}),14:(3360,159,{4:22,3:3}),15:(3990,180,{}),
  16:(7056,229,{3:11}),17:(8064,272,{}),
 }
 for m,tuple0 in expected.items():
  tries,num,ns,surv=off_axis(m)
  assert (tries,num,ns)==tuple0 and not surv
 nonagon()
 for m,E in {9:(1,{3:1}),10:(5,{3:4,4:1}),11:(10,{1:5,2:5}),
             12:(29,{1:2,2:5,3:19,4:2,5:1})}.items():
  assert small_axis(m)==E
 for m,k,checks in [(13,0,(630,15,0)),(14,0,(1176,78,0)),
                    (14,1,(882,0,0)),(15,0,(1176,21,0)),
                    (16,0,(2016,106,0)),(16,1,(1568,0,0)),
                    (17,0,(2016,28,0))]:
  assert regular_axis(m,k,8)==checks
 print("Eight-circle regular single-coset screens verified (m=9 through m=17).")
