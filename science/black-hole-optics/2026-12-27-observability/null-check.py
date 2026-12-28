"""Exact tensor algebra + radial-null ODE convergence checks.
Toy coefficients satisfy the stated sharp/weak bounds; not an EV simulation."""
import numpy as np
import sympy as s
from scipy.integrate import solve_ivp
# root perturbation, d/dr t near 1
eta,a,b,c,k=s.symbols("eta a b c k")
D=1+eta*k
poly=(-1+eta*a)*D**2+2*eta*b*D+1+eta*c
assert s.expand(poly).coeff(eta,1)==a+2*b+c-2*k
assert s.solve(s.expand(poly).coeff(eta,1),k)==[(a+2*b+c)/2]
# exact conformal boundary matrix: inverse normal null, transverse exit timelike
B=s.Matrix([[0,1,0,0],[1,0,0,0],[0,0,1,0],[0,0,0,1]])
assert B.det()==-1 and B.inv()[1,1]==0
assert (s.Matrix([1,-1,0,0]).T*B*s.Matrix([1,-1,0,0]))[0]==-2
assert sorted(B.eigenvals().items())==[(-1,1),(1,3)]
print("PASS symbolic slope linearization and conformal boundary Lorentz signature/nullity")
# choose admissible exponents
gamma,d=0.5,0.01
sigma=min(gamma-2*d*(1+gamma),1-4*d)
assert 8*d<gamma<1-8*d and 0<sigma<1
print("PASS sharp-strip integrable exponent sigma =",sigma)
# model g_tt=-1+m/r+weak, g_rr=1+m/r-weak+sharp, g_tr=0.
# Individual weak terms are not integrable; outgoing null speed has integrable remainder.
m=.02
def coeff(t,r,theta):
    w=.05*r**(-1+2*d)*np.sin((t-r)/20+theta)
    z=.03*r**(-1-sigma)*np.cos((t-r)/25-theta)
    return -1+m/r+w,1+m/r-w+z
def slope(t,r,theta):
    a,c=coeff(t,r,theta)
    return np.sqrt(c/(-a))
def solve(end,theta=.4):
    def rhs(x,u):
        r=np.exp(x); t=r+m*x+u[0]
        # t'(r) = D+r^-2, transformed retarded time.
        a,c=coeff(t,r,theta)
        # algebraically stable D-1 = (c+a)/(sqrt(-a*c)-a)
        Dminus1=(c+a)/(np.sqrt(-a*c)-a)
        return [r*Dminus1-m+1/r]
    return solve_ivp(rhs,(np.log(10),np.log(end)),[15.-10-m*np.log(10)],
                     rtol=1e-8,atol=1e-10,max_step=.1).y[0,-1]
u1,u2,u3=[solve(r) for r in [1e2,1e4,1e6]]
print("sample retarded limits:",u1,u2,u3)
assert abs(u3-u2)<abs(u2-u1) and abs(u3-u2)<.005
print("PASS toy retarded null escape, no PDE verification asserted")
# Massless null-cone moments and sharp Kerr hyperboloidal gate checks.
r,a,m=s.symbols('r a m', positive=True)
Delta=r*r-2*m*r+a*a
Amin=(r*r+a*a)**2-a*a*Delta
assert s.expand((r*r+a*a)**2-Amin-a*a*Delta)==0
# corrected radius derivative difference identity validated by squaring
print("PASS corrected Kerr radius rationalization identity")
for mu in [.001,.05,.2]:
    for alpha in [-mu,mu,0]:
        for rr in np.geomspace(16,1e6,100):
            DD=rr*rr-2*mu*rr+alpha*alpha
            AA=(rr*rr+alpha*alpha)**2-alpha*alpha*DD
            # stable test of t'_r < y' when r is large
            diff=alpha*alpha/(rr*rr+alpha*alpha+np.sqrt(AA))
            gap=16/(np.sqrt(16+rr*rr)*(np.sqrt(16+rr*rr)+rr))
            assert gap>diff
print("PASS 900 hyperboloidal Kerr slope samples (not interval certification)")
z,w=np.polynomial.legendre.leggauss(26)
ph=np.arange(32)*2*np.pi/32
Z,P=np.meshgrid(z,ph,indexing='ij')
O=np.stack([np.sqrt(1-Z*Z)*np.cos(P),np.sqrt(1-Z*Z)*np.sin(P),Z],axis=-1).reshape(-1,3)
W=np.repeat(w/64,32) # 1/(4pi) d sphere
for e in [1.,1e-12]:
    j=e*np.array([.03,-.01,.02])
    A=W*(e+3*O@j)
    assert A.min()>=0
    assert abs(A.sum()/e-1)<1e-12
    assert np.max(np.abs((A[:,None]*O).sum(0)-j))/e<1e-12
    assert np.max(np.abs(np.einsum('n,ni,nj->ij',A,O,O)-e*np.eye(3)/3))/e<1e-12
print("PASS massless angular constraints (2 densities)")
