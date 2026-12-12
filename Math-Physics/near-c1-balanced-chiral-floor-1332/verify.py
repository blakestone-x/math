"""Exact finite consistency checks for the balanced spin-one displacement."""
from fractions import Fraction as F
from math import factorial
import sympy as S

a,b,j,E,d,k,u,t,M=S.symbols("a b J E d k u t M")
D=F(1,100)
r2=1-a
ec=(r2+1/r2)/2
bc=-a/(4*(1-a))
assert S.cancel(ec-(1-2*a*bc))==0
assert S.cancel(2*M-((1-t)*2*M+t*(M-1))-t*(M+1))==0
assert S.expand((1-t)*k+t-(k+t*(1-k)))==0
for s in [-1,1]:
    for sign in [-1,1]:
        arg=(1-2*a*b+s*sign)*(E+sign*j)
        q=(1/a-b if s*sign==1 else -b)
        assert S.cancel(arg-2*a*q*(E+sign*j))==0
for h in (S.Integer(0),S.Rational(1,100)):
    assert S.cancel((1-h)+(bc+h)-1-bc)==0
assert S.cancel(1-2*a*(1-S.Rational(1,100))+2*a-1-a/50)==0
print("PASS: circle energy, twist, clipping, both mode orientations and linear cancellation.")

# Coefficients in G, C'' and the one-variable envelope.
for n in range(2,31):
    assert F(n*(n-1),factorial(2*n))==F(2*n*(2*n-2),4*factorial(2*n))
    lhs=2*n*(2*n-2)
    rhs=8+(0 if n==2 else (2*n)*(2*n-1))
    assert lhs<=rhs
    for i in range(n+1):
        assert F(int(S.binomial(2*n,2*i)),factorial(2*n))==F(1,factorial(2*i)*factorial(2*n-2*i))
assert 1+F(1,8)+F(1,8)==F(5,4)
assert 1+F(1,16)+F(1,24)<F(9,8)
assert (10**2+8)//4==27 and 10+2<=27
assert 2*27*F(13,12)*D*F(9,8)<F(3,4)
print("PASS: auxiliary even coefficients through degree 60, zeta bounds and small-argument margin.")

def exp_lower(q):
    return sum(q**n/factorial(n) for n in range(13))
assert (1-D)**2<1-D
assert exp_lower(F(49,10))>120 and exp_lower(F(5))>100
assert (1-D)/(1+F(1,10000))>F(98,100)
assert F(98,100)*120>F(9,8)*10**2
assert 1+4*D+F(2,100)+(F(2)+F(5,100))/50<F(9,8)
print("PASS: large-argument exponential and polynomial comparison.")
