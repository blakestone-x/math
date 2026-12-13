"""Exact small-state and normalized delay-coefficient diagnostics.
No external dependencies.  Run python3 -IB verify.py (Python 3.10+).
"""
from fractions import Fraction as F
from math import comb, factorial
if not __debug__:
    raise RuntimeError("assertions required")

# Truncated series in t=1/R, R=sqrt(2) z, through t^2.
class Jet(tuple):
    def __new__(cls,a=0,b=0,c=0):
        return tuple.__new__(cls,(F(a),F(b),F(c)))
    def __add__(self,b):
        b=jet(b)
        return Jet(*(self[j]+b[j] for j in range(3)))
    __radd__=__add__
    def __neg__(self):
        return Jet(*(-a for a in self))
    def __sub__(self,b):
        return self+(-jet(b))
    def __rsub__(self,b):
        return -self+b
    def __mul__(self,b):
        b=jet(b)
        return Jet(*(sum(self[i]*b[j-i] for i in range(j+1)) for j in range(3)))
    __rmul__=__mul__
    def __pow__(self,n):
        assert n>=0
        a=Jet(1)
        for _ in range(n):a*=self
        return a
def jet(a):
    return a if isinstance(a,Jet) else Jet(a)
t=Jet(0,1)
# In normalized coordinates Ubar(R) = u(R/sqrt(2))
# = R -(log R)/6 + const + 1/(72R)+O(R^-2).
def drop(x):
    return x-x*t*F(1,6)-(x*x*F(1,12)+x*F(1,72))*t**2
eta=Jet(1)
for j in range(2):
    eta+=1-drop(eta)
assert drop(eta)==Jet(1)
assert eta==Jet(1,F(1,6),F(1,8))

# G(R)=sqrt(2)g(R/sqrt(2)).
# G' = 2 int_0^eta (1-x/R)^2 (G(R-x)-G(R)) dx
#      + (1-eta^2+2 eta^3/(3R)) G/R + Ubar'/(2R)-Ubar''/2.
def residual(ell,xi,a,b):
    # ell=log R; xi=sqrt(2) C - log(sqrt(2))/4
    x0=ell*F(1,4)+xi
    G=x0+(a*ell+b)*t
    Gprime=t*F(1,4)+(a-a*ell-b)*t**2
    # Shift G from R to R-x. Coefficients of x^1, x^2.
    delta=[Jet(0),-Gprime,-t**2*F(1,8)]
    weight=[Jet(1),-2*t,t**2]
    delay=Jet()
    for i,x in enumerate(delta):
        for j,y in enumerate(weight):
            p=i+j+1
            delay+=x*y*eta**p*F(2,p)
    pot=(1-eta**2+F(2,3)*t*eta**3)*t*G
    src=((1-t*F(1,6)-t**2*F(1,72))*t-t**2*F(1,6))*F(1,2)
    return Gprime-delay-pot-src
for xi in (F(-2),F(0),F(3)):
    # Solve the two affine coefficient equations at log R=0,1;
    # then independently check on two other values.
    y0,y1=(residual(l,xi,0,0)[2] for l in (0,1))
    a=(y1-y0)/2
    b=a+y0/2
    assert a==-F(1,24) and b==-F(1,24)-xi/6
    for l in (-5,0,1,7):
        assert residual(l,xi,a,b)==Jet()
assert a/4==-F(1,96) # x=1: R=sqrt(2n); z/n * 1/(sqrt(2)R)=1/(2n)
print("normalized cutoff:",*(str(i) for i in eta))
print("G correction: -(log R)/24 - 1/24 - xi/6; discrete log(n)/n:",a/4)

# Compact cap s<=1: all offers that fit are accepted. Generate ordinary
# Bellman polynomials and compare to the exact falling-factorial identity.
# Coefficientwise first correction is (1-(s+1) exp(-s))/2.
def exact(N,s):
    return sum(F((-1)**(j-1)*comb(N,j),j)*(s/N)**j for j in range(1,N+1))

def v(s,m):
    return sum(F((-1)**(j-1),j*factorial(j))*s**j for j in range(1,m+1))
def expneg(s,m):
    return sum((-s)**j/factorial(j) for j in range(m+1))
def U(s,m):
    return (1-(1+s)*expneg(s,m))/2

a=[F(0)]
for j in range(1,49):
    a=a+[F(0)]
    for i in range(j,0,-1):
        a[i]+=a[i-1]*(F(1,i)-1)
    a[1]+=1
    assert all(a[i]==F((-1)**(i-1)*comb(j,i),i) for i in range(1,j+1))
for j in range(1,49):
    # Test compact evolution s U' - U = A_1 U - s^2 v''/2.
    c=F((-1)**j*(j-1),2*factorial(j))
    prev=F((-1)**(j-1)*(j-2),2*factorial(j-1)) if j>=2 else F(0)
    c0=F((-1)**(j-1),j*factorial(j))
    assert (j-1)*c==prev*(F(1,j)-1)-j*(j-1)*c0/2

cases=0
for N in (1,2,3,7,16,40,100,257):
    for j in range(1,17):
        s=F(j,16)
        # Alternating-series brackets.
        lo=v(s,20)+U(s,20)/N
        hi=v(s,19)+U(s,19)/N
        a=exact(N,s)
        assert lo<=hi and hi-F(1,N*N)<=a<=lo+F(1,N*N)
        cases+=1
print("compact Bellman and correction coefficient checks through degree 48")
print("exact compact-state residual enclosures:",cases)
print("PASS")
