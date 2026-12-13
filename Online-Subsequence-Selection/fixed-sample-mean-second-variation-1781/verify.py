"""Exact checks of the Bellman expansions, independent of limiting arguments.

Python 3 with SymPy. Use python3 -IB verify.py with assertions enabled.
"""
from fractions import Fraction as F
from math import comb, factorial
import sympy as sp
if not __debug__:
    raise RuntimeError("assertions required")

t,X,y,D=sp.symbols("t X y D")
b,c,d,q2,q1,q0,qD=sp.symbols("b c d q2 q1 q0 qD")
def radial(P):
    """d/dR, t=1/R, X=log(R)/4+constant, D=second limit."""
    return sp.expand(-t**2*sp.diff(P,t)+t*sp.diff(P,X)/4)

def trunc(P,k):
    pp=sp.Poly(sp.expand(P),t)
    return sp.expand(sum(coeff*t**i for (i,),coeff in pp.terms() if i<=k))

def shift(P1,k):
    """Taylor expansion of P(R-y)-P(R), input P1=P'(R)."""
    delta=0
    for i in range(1,k+1):
        delta+=P1*(-y)**i/factorial(i)
        P1=radial(P1)
    return sp.expand(delta)

# Trial is V(R)+U(R)/n+Z(R)/n^2, R=sqrt(2nx).
# We work directly with the conditional gain integral (R-y)/n dy
# and the forward step R -> R sqrt(1+1/n), not the transformed delay ODEs.
V1=1-t/6-t**2/72-2*b*t**3
V2=radial(V1)
V3=radial(V2)
G=X-(X+sp.Rational(1,4))*t/6+(c*X+d)*t**2
K=D+(q2*X**2+q1*X+q0+qD*D)*t
U=G/(2*t)
Z=K/(2*t*t)
U1=radial(U)
U2=radial(U1)
Z1=radial(Z)
dV=trunc(shift(V1,3),3)
dU=trunc(shift(U1,3),2)
tdZ=trunc(t*shift(Z1,2),1)
cut=1+t/6+t**2/8
assert trunc(1+dV.subs(y,cut),2)==0

def gain(p,k):
    I=sp.integrate(trunc((1-t*y)*p,k),y)
    return trunc(I.subs(y,cut)-I.subs(y,0),k)
# Coefficients of 1/n, 1/n^2, 1/n^3 in the one-step trial increment.
# Divide the first two by R and the third by R^2.
D1=V1/2
D2=(V2/t-V1)/8+U1/2-t*U
D3=(V3/t-3*V2+3*t*V1)/48+(U2-5*t*U1+8*t*t*U)/8+t*Z1/2-2*t*t*Z
# The third-order boundary triangle needs only the leading shifted U.
triangle=t*dU.subs({y:1,t:0})**2/2
r1=trunc(D1-gain(1+dV,3),3)
r2=trunc(D2-gain(dU,2),2)
r3=trunc(D3-gain(tdZ,1)-triangle,1)
system=sum((sp.Poly(e,t,X,D).coeffs() for e in (r1,r2,r3)),[])
sol=sp.solve(system,(b,c,d,q2,q1,q0,qD),dict=True)
a=sp.Rational
assert sol==[{b:a(1,864),c:-a(1,72),d:0,q2:-a(1,4),q1:a(1,8),q0:a(1,64),qD:-a(2,3)}]
print("Poisson R^-2:",sol[0][b])
print("R^-2 in G:",G.expand().coeff(t,2).subs(sol[0]))
print("R^-1 in K:",K.expand().coeff(t,1).subs(sol[0]))

# At unit budget R=sqrt(2n), X=sqrt(2) (sqrt(2) log(n)/16+C).
ell,C=sp.symbols("ell C")
expr=(G.expand().coeff(t,2)/2+K.expand().coeff(t,1))/sp.sqrt(2)
unit=sp.expand(expr.subs(sol[0]).subs(X,ell/8+sp.sqrt(2)*C))
assert unit.coeff(ell,2)==-1/(256*sp.sqrt(2))
assert unit.coeff(ell)==17*sp.sqrt(2)/2304-C/16
unit2=sp.expand((b/2+D+G.expand().coeff(t,1)/2).subs(sol[0]).subs(X,ell/8+sp.sqrt(2)*C))
assert sp.expand(unit2-(D-sp.Rational(35,1728)-C/(6*sp.sqrt(2))-ell/96))==0
print("unit n^-1:",unit2)
print("unit n^(-3/2) log^2, log:",unit.coeff(ell,2),unit.coeff(ell))

# In the compact cap, the exact Bellman polynomial coefficient of s^j at
# x=s/n is (-1)^(j-1)/(j*j!) times prod_{i=0}^{j-1}(1-i/n).
# Check coefficients through order two against both the variational
# equations and the independent product expansion.
def e(j):return F((-1)**j,factorial(j)) if j>=0 else F(0)
def v(j):return -e(j)/j if j>0 else F(0)
def u(j):return -(e(j)+e(j-1))/2 if j>0 else F(0)
def z(j):return (3*e(j-3)+e(j-2)+2*e(j-1)+2*e(j))/24 if j>0 else F(0)
prod=[1,0,0]
for j in range(1,81):
    for h in (2,1):prod[h]-=(j-1)*prod[h-1]
    assert [prod[h]*v(j) for h in (0,1,2)]==[v(j),u(j),z(j)]
    assert (j-1)*u(j)==(F(1,j)-1)*u(j-1)-j*(j-1)*v(j)/2
    assert (j-2)*z(j)==(F(1,j)-1)*z(j-1)-(j-1)*(j-2)*u(j)/2-j*(j-1)*(j-2)*v(j)/6
print("cap product and differential coefficients through degree",j)

def exact(n,s):
    return sum(F((-1)**(j-1)*comb(n,j),j)*(s/n)**j for j in range(1,n+1))
def poly(n,s,m):
    return sum((v(j)+u(j)/n+z(j)/n**2)*s**j for j in range(1,m+1))
# Direct absolute tails: at 0<=s<=1 and n>=1 each coefficient at j>=4
# is bounded by j^3/j!, whose consecutive ratio is <1/2 at j>=24.
count=0
for n in (1,2,3,4,7,24,128,257):
    for i in range(1,21):
        s=F(i,20)
        err=abs(exact(n,s)-poly(n,s,24))+F(2*25**3,factorial(25))
        assert err*n**3<1
        count+=1
print("compact exact residual tests:",count)
print("PASS")
