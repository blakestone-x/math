"""Independent compact-switch and delay-moment algebra. No author code."""
from fractions import Fraction as F
import sympy as s
if not __debug__:
    raise RuntimeError("assertions required")

# Right-minus-left derivative jumps at switch t. Write a=t v'(t), u=U(t).
t,E=s.symbols("t E", positive=True)
a=1-E
u=(a-t*E)/2
dv3=(a/t)**2/t
du2=(a/t)*u/t-(a/t)**2/2
jump=u**2/2-t**2*du2/2-t**3*dv3/6
assert s.expand(jump-(t*t*E**2/8-a*a/24))==0
q=F(6,5)
assert q-q*q/4+q**3/18<1
assert (1+q/2+q*q/6)**2>3
print("switch F jump = (3*t^2*exp(-2t)-(1-exp(-t))^2)/24 < 0")

# Independent integral over [0,d] of a positive affine function.
# Compare a cap-clipped triangle, including the strip crossing an endpoint.
cases=0
for m in (F(1,3),F(1),F(7,2)):
    for i in range(1,16):
        d=F(i,8)
        for j in range(-2,i+3):
            b=F(j,8)
            for l in range(-10,11):
                v=F(l,16)
                a=max(F(0),min(d,b))
                c=max(F(0),min(d,b-v/m))
                # Integrate by trapezoid, then subtract the linear part.
                true=(d-c)*(m*((c+d)/2-b)+v)-(d-a)*(m*((a+d)/2-b)+v)
                # The full triangular defect minus the tails at 0 and d.
                lo,hi=sorted((b,b-v/m))
                def cut(left,right):
                    l,h=max(lo,left),min(hi,right)
                    return F(0) if l>=h else m*(h-l)*abs((h+l)/2-(b-v/m))
                expected=cut(0,d)
                assert true==expected
                if 0<=lo and hi<=d: assert true==v*v/(2*m)
                cases+=1
print("endpoint-clipped affine hinge integrals:",cases)

# Differential algebra in inverse square-root time x=1/z with symbolic
# P,C2. Form the radial delay moments directly; Hessian source separately.
x,P,C2=s.symbols("x P C2")
h=s.sqrt(2)/2
kap=h/4
def trunc(p,n):
    return s.expand(sum(c*x**j for (j,),c in s.Poly(s.expand(p),x).terms() if j<=n))
def D(p):
    return s.expand(-x*x*s.diff(p,x)+x*kap*s.diff(p,P))
H=h+x/12+h*x*x/16
def moment(i,j,n):
    m=sum(s.binomial(i,l)*(-x)**l*H**(j+l+1)/(j+l+1) for l in range(i+1))
    return trunc(4*m/s.factorial(j),n)
assert moment(2,1,2)==1-h*x+x**2/18
assert moment(2,2,1)==h/3-x/6
assert moment(2,3,0)==s.Rational(1,24)
def advection(i,n):
    return trunc((i-1)*x + moment(i,0,n)-moment(1,0,n),n)
B=advection(2,3)
B2=advection(3,2)
assert B==h*x*x/3+x**3/36
assert B2==4*h*x*x/3

# Independently differentiate using the integral for u'', avoiding
# differentiating an O term. Cutoff shifts are built into H.
up=2*h-x/6-h*x*x/72-x**3/864
y=s.Symbol("y")
def shift(df,n):
    out=0
    for j in range(1,n+1):
        out+=trunc(df,n)*(-y)**j/s.factorial(j)
        df=D(df)
    return trunc(out,n)
def integral(p,n):
    return trunc(sum(4*c*H**(j+1)/(j+1) for (j,),c in s.Poly(p,y).terms()),n)
gain=1+shift(up,4)
assert trunc(gain.subs(y,H),2)==0
assert integral((1-x*y)*gain,3)==up
upp=integral((1-x*y)*shift(D(up),3)+x*x*y*gain,3)
assert D(up).expand().coeff(x,2)==upp.coeff(x,2)
assert upp==x*x/6+h*x**3/36
g=P-h*(P+kap)*x/6-P*x*x/144
g1=D(g)
res=(g1+moment(2,1,2)*g1-moment(2,2,1)*D(g1)+moment(2,3,0)*D(D(g1))
     -B*g-(x*up-upp)/4)
assert trunc(res,3)==0
# Transform the moving endpoint and the time part of F directly.
J0=h**3*(P+kap)**2
F0=J0-(3*P-4*kap)/8-(6*h)/48
k=C2+x*(-h*P**2/2+P/8+kap/16-2*h*C2/3)
assert trunc(D(k)*(1+moment(3,1,0))-B2*k-2*x*x*F0,2)==0
print("radial advection and three delay profiles: PASS")

