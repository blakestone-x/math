"""Exact algebra and estimates for the radius subtraction. Requires SymPy."""
from fractions import Fraction as F
from math import factorial as fac
import sympy as S

j=S.symbols("j",nonnegative=True,integer=True)
q=4*(j+2)*(2*j+2)*(2*j+1)/((j+1)*(2*j+6)*(2*j+5))
num,den=S.fraction(S.cancel((q-1).subs(j,j+1)))
assert all(min(S.Poly(p,j).all_coeffs())>0 for p in (num,den))
def ratio(k):
    return F((k+1)*2**(2*k+3)*fac(2*k),fac(2*k+4))
assert ratio(0)==F(1,3) and ratio(1)==F(8,45)>F(1,10)
assert all(ratio(i+1)/ratio(i)==q.subs(j,i) for i in range(50))
print("PASS: G' coefficient ratio, base cases and monotonicity from j=1.")

amax=F(1,8000)
dmax=amax/(100*100)
zmax=4*F(22,7)**2*amax
assert 1+F(1,16)+F(1,24)<F(3,2) # zeta(4) by integral from 2
assert 8*F(1,100*100)<F(1,20)
assert zmax<F(1,200)
assert zmax/(3*(1-zmax))<F(1,500)
assert F(4,500)+16*dmax<F(1,100)
assert 2*amax/50<F(1,100)
assert F(49,100)*F(2,5)**8*100**5/fac(8)>1
assert F(3,100**3)+F(6,100)<1
assert F(1,4)>F(1,100)*(1+2)
assert F(1,2)+F(3,2)*amax==F(5001875,10**7)
assert F(1)+24*amax==F(1003,1000)
print("PASS: derivatives, small-t constants, spin margins and c=1.003 gap.")

e,t,m,n=S.symbols("E t m n",positive=True)
en=m*m*t+n*n/(4*t)
assert S.cancel((t*S.diff(en,t))**2-en**2+(m*n)**2)==0
roots=S.solve(en-e,t)
assert len(roots)==2 and S.simplify(sum(roots)-e/m**2)==0
assert S.simplify(-S.diff(n*n/(4*e),e)-n*n/(4*e**2))==0
assert S.cancel(e/n**2 - n*n/(4*e) - (2*e-n*n)*(2*e+n*n)/(4*e*n*n))==0
assert S.cancel(1/n**2 - n*n/(4*e**2) - (2*e-n*n)*(2*e+n*n)/(4*e*e*n*n))==0
for k in range(1,1001):
    assert sum(S.mobius(i) for i in S.divisors(k))==int(k==1)
print("PASS: spinning Jacobian and roots, scalar pairing and 1000 inversion coefficients.")
