"""Finite checks for the three-unit comparison. No floating-point arithmetic."""
from fractions import Fraction as F
from math import factorial as fac
import sympy as S
x,a,t,M,k,z,v=S.symbols("x a t M k z v")
p=F(1,3)
b=-a/(4*(1-a))
assert S.cancel((1-2*a*b)-(1-a+1/(1-a))/2)==0
assert S.cancel(1+2*b-p-2*(p+b))==0
assert S.cancel(1-2*a*p+2*a-1-F(4,3)*a)==0
assert S.cancel(1-2*a*(p+b)+2*a-1-F(4,3)*a-a*a/(2*(1-a)))==0
assert S.expand(2*M-((1-t)*2*M+t*F(3,2)*(M-1))-t*(M+3)/2)==0
assert S.expand((1-t)*k+t*F(3,2)-k-t*(F(3,2)-k))==0
print("PASS: both twisted levels, affine cancellation and clipping slack.")

# Chain rule with z = sqrt(1/a-b) w and dz/db = -w^2/(2z)
assert S.simplify(-v**2/(2*z)*S.diff(v**2*S.sin(z)/(2*z),z)-
                  v**4*(S.sin(z)-z*S.cos(z))/(4*z**3))==0
for m in range(1,61):
    assert abs(3*p**m-1)==1-F(1,3**(m-1))
    if m>=2:
        assert 1+F(2,2*m-1)<=F(5,3)
        assert (1+F(1,m))/2<=F(3,4)
assert F(5,3)+F(3,4)+F(5,64)<F(5,2)<3
assert 3*200+3+2<1000
assert 2*2*1000<20000//4
print("PASS: phase second derivative, zeta envelope and bounded-argument margin.")

assert F(57,100)**2<p<F(3,5)**2
assert F(1,2)*F(2,5)*200>3
assert F(1,2)+F(4,3)<2
assert sum(F(14**n,fac(n)) for n in range(25))>10**6
assert 10**6//4>9+6*200**2
assert F(7,100)*200>2
print("PASS: large-argument regrouping envelope and threshold.")
