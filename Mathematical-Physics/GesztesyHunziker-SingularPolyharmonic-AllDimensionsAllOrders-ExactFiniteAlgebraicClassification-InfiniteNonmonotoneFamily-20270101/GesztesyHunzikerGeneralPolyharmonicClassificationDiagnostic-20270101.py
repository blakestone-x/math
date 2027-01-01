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
for n in [2,3,4,5,20]:
 for c in [-2,-1,0,1,2,100]:
  cnt=getcount(1,n,0,c)
  assert (cnt==1)==(c>=-s.Rational(n*(n-4),4)),(n,c,cnt)
print('PASS m1 endpoints all dims',flush=True)
for n in [2,3,4,5,8,10,20]:
 c0=3*(n+2)*(6-n) if n<=5 else -s.Rational(n*(n+4)*(n-4)*(n-8),16)
 for c in [c0-1,c0,c0+1]:
  got=all(getcount(2,n,l,c)==2 for l in range(13))
  assert got==(c>=c0),(n,c,got)
print('PASS m2 exact thresholds and endpoint',flush=True)
for c,expected in [(-1,False),(0,True),(10**10,True),(15*10**9,False),(20*10**9,True)]:
 got=all(getcount(5,20,l,c)==5 for l in range(61))
 print(c,got,flush=True)
 assert got==expected
print('PASS m5 n20 island samples',flush=True)

from fractions import Fraction as F
for m,y0,expected_im in [(6,F(6),F(-4271217868800)),(5,F(45,8),F(-3016831337185275,67108864))]:
    R,I=F(1),F(0)
    for j in range(m):
        d=(m+2*j)**2-m*m
        a=y0*y0+d; b=2*m*y0
        R,I=R*a-I*b,I*a+R*b
    assert I==expected_im<0
print("PASS exact radial phase products m5 and m6")
