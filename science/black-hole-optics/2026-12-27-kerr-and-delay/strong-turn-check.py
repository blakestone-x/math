"""Identity checks and vacuum quadrature only; not nonlinear EV verification."""
import sympy as S
import math
from scipy.integrate import quad

r,m,b,L,w,E,rho,j,p,A=S.symbols("r m b L w E rho j p A", real=True)
expr=2*m*w*w/r**2-8*S.pi*r*(rho-j*E/w)*w*w+8*S.pi*r*j*w*E-2*(m/r**2+4*S.pi*r*p)*E**2+2*A*L/r**3
expected=-2*b*b*m/r**2+2*L/r**3-6*m*L/r**4-8*S.pi*r*(p*E**2-2*j*w*E+rho*w*w)
assert S.simplify((expr-expected).subs({A:1-2*m/r,E**2:b*b+w*w+L/r**2}))==0
print("exact affine acceleration cancellation: verified")
M=S.Symbol('M', positive=True)
A0=1-2*M/r
U0=A0/r**2
assert S.simplify(1-27*M**2*U0-(r-3*M)**2*(r+6*M)/r**3)==0
assert S.simplify(r*r*(1/(27*M*M)-U0)-(r-3*M)**2*(r+6*M)/(27*M*M*r))==0
assert S.simplify(S.diff(U0,r)+2*(r-3*M)/r**4)==0
x,y=S.symbols('x y', positive=True)
U=lambda r:(r-2)/r**3
z=x-y
delta=y-3
assert S.simplify(U(y)-U(x)-z*(2*y*y*delta+(y-2)*(3*y*z+z*z))/(y**3*x**3))==0
print("photon potential factorizations and derivative: verified")

# M=1, d=10. Use r=p+(d-p)u² to regularize simple root.
d=10.
A0=lambda r:1-2/r
def exact_delay(delta):
    p=3.+delta
    U_p=U(p)
    def integrand(u):
        z=(d-p)*u*u
        x=p+z
        # factor exact: ratio= z*[2p²δ+(p-2)(3 p z+z²)]/(p³ x³ U(p))
        K=(2*p*p*delta+(p-2)*(3*p*z+z*z))/(p**3*x**3*U_p)
        # dr/sqrt(z)=2sqrt(d-p) du incl u=0
        return 2*math.sqrt(d-p)/(A0(x)*math.sqrt(K))
    I,err=quad(integrand,0,1,epsabs=1e-10)
    return 2*math.sqrt(A0(d))*I
c=6*math.sqrt(3)*math.sqrt(A0(d))
print(f"d=10M predicted log coefficient = {c:.10f}")
for delta in [1.,.1,.01,.001,.0001,.00001,.000001]:
    T=exact_delay(delta)
    crude=6*math.log((d-3)/delta)
    assert T>=crude
    print(f"delta={delta:g}, vacuum detector roundtrip={T:.10f}, elementary lower={crude:.10f}, T-c log(1/delta)={T-c*math.log(1/delta):.8f}")
slope=(exact_delay(1e-6)-exact_delay(1e-5))/math.log(10)
assert abs(slope-c)<1e-3
print(f"last decade slope={slope:.10f}; converges to predicted coefficient (diagnostic)")
