"""Symbolic and numerical checks for the optimal cubic. Python 3.11+."""
from itertools import product
from math import pi
import sympy as sp
from scipy.integrate import quad_vec
import numpy as np

if not __debug__:
    raise RuntimeError('Enable assertions')

def identities():
    a,c,d,y = sp.symbols("a c d y", real=True)
    i = sp.I
    k = -d-a*c-a**2
    u,t = k+a*a,a*a
    r = d*d+t
    U = y**2+c*y+d+i*(y+a+c)
    C = sp.expand((y-i)*U)
    B,A = C.as_real_imag()
    assert sp.expand(A-a*y+d)==0
    assert sp.expand(B-y**3-c*y**2-(d+1)*y-a-c)==0
    # Laurent coefficients determining the arc contributions.
    assert sp.degree(sp.expand(y**3*A-(a*y+u)*C),y)<=2
    v,L = 2*c+a,2-d
    D = v*v+L*L
    m = [2*(r+2*k)/D,a+2*(d*v-a*L)/D]
    m.append(u-m[0])
    residue = A.subs(y,i)/U.subs(y,i)
    for j,arc in enumerate([0,a,u]):
        assert sp.cancel(arc-2*sp.re(i**j*residue)-m[j])==0
    assert sp.cancel((m[0]*m[2]-m[1]**2)*D-r*(t+2*k))==0
    assert sp.cancel(D-r-4-4*k-4*(d+k)**2/t)==0
    assert sp.cancel(D-(r+2*k)**2/r-4*(r+d*k)**2/(t*r))==0
    z,b,w = sp.symbols("z b w", positive=True)
    # Only b,z are required positive. Polynomial identities extend to real w.
    x = b+w**2
    r,t,k,d = 4*z*z*x,4*z*z*b,2*z*z,-2*z*w
    Z = (x/z-w)/((x+1)*sp.sqrt(b))
    assert sp.cancel(4*(r+d*k)**2/(t*(r+2*k)**2)-Z**2)==0
    E = 16*r**2/((r+2*k)**2*(t+2*k))
    assert sp.cancel(E-4*x*x/(z*z*(x+1)**2*(1+b)))==0
    s = sp.sqrt(b)/sp.sqrt(1+b)
    assert sp.simplify(2*(x/z-w)/((x+1)*sp.sqrt(1+b))-2*s*Z)==0
    P,Q = y**3-y,2
    Delta = sp.expand((y+i)*(y*y+i*y-2))
    assert sp.expand(Delta*sp.conjugate(Delta)-P**2-Q**2)==0
    assert sp.expand((y*y/3-1)*P*Q-sp.im(sp.expand(Delta**2))/6)==0
    # Check moment extraction from partial fractions for the maximizing cubic.
    for j,expected in enumerate([1,0,1]):
        H = sp.rem(y**j*Q**2*sp.invert(sp.conjugate(Delta),Delta,y),Delta,y)
        assert sp.expand(H*sp.conjugate(Delta)+sp.conjugate(H)*Delta-y**j*Q**2)==0
        assert 2*sp.im(H.coeff(y,2))==expected
    print("PASS cubic factorization, residues, variance, normalized inequality, spectral identity and partial fractions")

def independent():
    worst=0
    count=0
    for a,c,k in product((-1.3,-.1,0.,.4,1.1),(-2.,0.,.75),(0.5,2.,4.)):
        d = -k-a*c-a*a
        U = np.array([1., c+1j, d+1j*(a+c)])
        assert max(np.roots(U).imag)<0
        def moments(y):
            C = (y-1j)*np.polyval(U,y)
            return np.array([1.,y,y*y])*(C.imag/abs(C))**2/pi
        m,err = quad_vec(moments,-np.inf,np.inf,epsabs=1e-12,epsrel=1e-12)
        D = (2-d)**2+(2*c+a)**2
        M = 2*(a*a+d*d+2*k)/D
        J = a+2*(d*(2*c+a)-a*(2-d))/D
        worst = max(worst,max(abs(m-np.array([M,J,k+a*a-M]))))
        f = m[0]**4/(m[0]*m[2]-m[1]**2)
        if a==c==0 and k==2:
            assert abs(f-1)<1e-12
        else:
            assert f<1
        count+=1
    assert worst<1e-10
    print("PASS quadrature cases", count, "max normalized moment discrepancy", worst)

if __name__ == "__main__":
    identities()
    independent()
