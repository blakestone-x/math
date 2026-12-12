from itertools import product,combinations
from collections import Counter
from sympy import Poly, symbols, QQ, Rational
x=symbols('x')
P=lambda f:Poly(f,x,domain=QQ)
one=P(1);u=P(x);h2=one-u*u
T=[one,u];S=[P(0),one]
for j in range(2,7):
 T.append(2*u*T[-1]-T[-2]); S.append(2*u*S[-1]-S[-2])
Q=[one,*[2-2*t for t in T[1:]]];bnd=Q[6]-one
lo,hi=Rational(197,200),Rational(1) # cos(pi/18)>0.9848? use below
lo=Rational(123,125) # 0.984 <cos(pi/18)
stats=Counter();surv=[];idnt=[]
def strip(p,q):
 if not p:return p
 while True:
  g=p.gcd(q)
  if g.degree()==0:return p
  p=p.exquo(g)
for i,j,k in combinations(range(5),3):
 A,B,C,E=(2*(T[i]-T[j]),2*(S[i]-S[j]),2*(T[i]-T[k]),2*(S[i]-S[k]))
 D0=A*E-B*C
 others=sorted(set(range(7))-{i,j,k})
 for ai,bi,ci in product(range(7),repeat=3):
  a,b,c=(Q[q] for q in (ai,bi,ci))
  X=E*(b-a)-B*(c-a); Z=A*(c-a)-C*(b-a)
  g=D0.gcd(X).gcd(Z);D=D0.exquo(g);X=X.exquo(g);Z=Z.exquo(g)
  rad=(a-one)*D+2*(X*T[i]+Z*S[i])
  H=strip(strip(X*X*h2+Z*Z-rad*D*h2, (u-one)*D0),bnd)
  if not H:
   if rad in (P(0),D):stats['unit identity']+=1
   else:idnt.append(((i,j,k,ai,bi,ci),rad.as_expr(),D.as_expr()))
   continue
  if H.degree()==0:stats['initial constant']+=1;continue
  vals=[a*D+2*(X*(T[i]-T[l])+Z*(S[i]-S[l])) for l in others]
  old=[]
  for v in vals:
   f=one
   for q in Q:f=(f*(v-D*q)).rem(H)
   old.append(f)
  for unknown in [None,*range(4)]:
   J=H
   for m in range(4):
    if m==unknown:continue
    f=old[m] if unknown is None else old[m]*(vals[m]-vals[unknown])
    J=J.gcd(f)
    if J.degree()==0:break
   J=strip(strip(J,rad-D) if rad!=D else P(1),rad) if rad else P(1)
   if J.degree()>0 and J.count_roots(lo,hi):
    surv.append(((i,j,k,ai,bi,ci,unknown),J.as_expr(),rad.as_expr(),D.as_expr()))
  stats['nonconstant']+=1
 print((i,j,k),stats,'survivors',len(surv),'nonunit identities',len(idnt),flush=True)
assert not idnt and not surv
print('PASS strict AP7:',stats,'no radius > 1 survivor',flush=True)
