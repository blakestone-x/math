import sympy as s
from functools import lru_cache
y,z,e=s.symbols('y z e')
K=s.QQ.frac_field(e)
def pcoef(m,n,l,c,shift):
 # P critical centered variable z: actual spectral exponent z-1/2+shift.
 p=s.Poly((-1)**m,z,domain=K if shift==e else s.QQ)
 for j in range(1,m+1):
  p*=s.Poly(z+shift-s.Rational(n+2*l+4*j-4,2),z,domain=p.domain)
  p*=s.Poly(z+shift+s.Rational(n+2*l-4*j,2),z,domain=p.domain)
 return p+c
def ab(p):
 A=s.Poly.from_dict({(j,):coef*(-1)**(j//2) for (j,),coef in p.terms() if j%2==0},y,domain=p.domain)
 B=s.Poly.from_dict({(j,):coef*(-1)**((j-1)//2) for (j,),coef in p.terms() if j%2==1},y,domain=p.domain)
 return A,B
def sign(a,formal):
 if formal:
  num,den=s.fraction(s.cancel(a))
  pn=s.Poly(num,e);pd=s.Poly(den,e)
  return int(s.sign(pn.terms()[-1][1])*s.sign(pd.terms()[-1][1]))
 return int(s.sign(a))
def getcount(m,n,l,c):
 p=pcoef(m,n,l,c,0);A,B=ab(p);g=s.gcd(A,B)
 formal=False
 if B.is_zero or (g.degree()>0 and g.count_roots(-s.oo,s.oo)>0):
  p=pcoef(m,n,l,c,e);A,B=ab(p);formal=True
 seq=[A,B]
 while not seq[-1].is_zero:
  r=-seq[-2].rem(seq[-1])
  if r.is_zero:break
  seq.append(r)
 seq=[q for q in seq if not q.is_zero]
 L=[sign(q.LC(),formal)*(-1)**q.degree() for q in seq]
 R=[sign(q.LC(),formal) for q in seq]
 var=lambda l:sum(l[i]!=l[i+1] for i in range(len(l)-1))
 index=var(L)-var(R)
 assert index%2==0
 return m-index//2
from math import prod
X=s.Symbol('X')
def phase_test(m,n,l,c):
 ds=[(s.Rational(n,2)+l-m+2*j)**2-m*m for j in range(m)]
 A=abs(prod(ds))
 k=sum(1 for x in ds if x<0)
 if c<=0:return all(x>=0 for x in ds) and -c<=prod(ds)
 if c<A:return k==0
 if c==A:return k==0 or (k==1 and sum(1/x for x in ds)<=0)
 Ds=[4*x for x in ds]
 Xp=s.Poly(X,X,domain=s.QQ)
 mag=s.Poly(1,X,domain=s.QQ)
 R=s.Poly(1,X,domain=s.QQ)
 I=s.Poly(0,X,domain=s.QQ)
 Is=[]
 for d in Ds:
  mag*=((Xp+d)**2+16*m*m*Xp)
  R,I=R*(Xp+d)-4*m*Xp*I,4*m*R+I*(Xp+d)
  Is.append(I)
 P=mag-4**(2*m)*c*c
 lo=s.Rational(0);hi=s.Rational(1)
 assert P.eval(lo)<0
 while P.eval(hi)<0:hi*=2
 def sign_at_root(Q):
  nonlocal lo,hi
  g=s.gcd(P,Q)
  if g.degree()>0 and g.count_roots(0,s.oo)>0:return 0
  while True:
   if P.eval(lo)==0:return s.sign(Q.eval(lo))
   if P.eval(hi)==0:return s.sign(Q.eval(hi))
   if Q.count_roots(lo,hi)==0:return s.sign(Q.eval((lo+hi)/2))
   mid=(lo+hi)/2
   if P.eval(mid)<0:lo=mid
   else:hi=mid
 for j,Q in enumerate(Is):
  v=sign_at_root(Q)
  if v<0 or (j<m-1 and v==0):return False
 return True
cnt=0
for m in range(1,5):
 for n in range(2,12):
  for l in range(4):
   ds=[(s.Rational(n,2)+l-m+2*j)**2-m*m for j in range(m)]
   A=abs(prod(ds)); vals=sorted(set([-A-1,-A,-A+1,-1,0,1,A-1,A,A+1,100,10**6]))
   for c in vals:
    a=phase_test(m,n,l,c);b=getcount(m,n,l,c)==m
    assert a==b,(m,n,l,c,ds,a,b)
    cnt+=1
 print(m,cnt,"PASS",flush=True)
print("PASS",cnt,"exact rational per-channel tests with all three coupling comparisons",flush=True)
