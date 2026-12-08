from collections import Counter
from itertools import permutations,combinations
from sympy import QQ,Poly,Symbol,cyclotomic_poly
from sympy.polys.rings import ring
x=Symbol('x');R,y=ring('y',QQ)
T=[2*R.one,y]
for j in range(2,40):T.append(y*T[-1]-T[-2])
def scalar_domain(m):
 cy=Poly(cyclotomic_poly(m,x),x,domain=QQ)
 h=cy.degree()//2
 P=cy.nth(h)*R.one+sum(cy.nth(h+j)*T[j] for j in range(1,h+1))
 return QQ.algebraic_field((Poly(P.as_expr(x),x,domain=QQ),x))
def run(m,miss):
 K=scalar_domain(m)
 O,Z=K.one,K.zero
 t=K.unit
 S=O-t*t/4
 T=[2*O,t]
 U=[Z,O]
 for j in range(2,m):T.append(t*T[-1]-T[-2]);U.append(t*U[-1]-U[-2])
 D=[2*O-T[j] for j in range(1,1+m//2) if j!=miss]
 assert len(set(D))==m//2-1
 tries=0;inter=0;good=Counter();pivots=Counter();witness=[]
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

def axis(m,k,miss):
 K=scalar_domain(2*m)
 O,Z=K.one,K.zero;s=K.unit
 C=[2*O,s]
 for j in range(2,2*m):C.append(s*C[-1]-C[-2])
 H=Counter(C[abs(2*j-k)] for j in range(m))
 D={2*O-C[2*j] for j in range(1,m//2+1) if j!=miss}
 assert len(D)==7
 extra=Counter()
 count=0
 for a,b in combinations(H,2):
  for d,e in permutations(D,2):
   count+=1
   r=(d-e)/(b-a)
   n=sum(w for c,w in H.items() if O+r*r-r*c in D)
   if n>=6:extra[r]+=1
 return count,list(sorted(extra.values())),set(extra)<={O,-O}

if __name__=='__main__':
 for miss in range(1,9):
  a=run(16,miss)
  assert a[0]==4410
  A=axis(16,0,miss);B=axis(16,1,miss)
  print('missing chord',miss,A,B,flush=True)
  assert not a[-1] and A[-1] and B[-1] and B[1]==[]
 print('All eight possibilities for the one absent regular-16 chord verified.')
