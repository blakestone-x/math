"""Numerical diagnostics for fixed.md and bessel.md. No interval certification."""
import math
import numpy as np
from scipy.integrate import quad
from scipy.special import ive,kve,jv,jvp
from scipy.optimize import brentq
from mpmath import mp


def step_constant(nu):
    mu=(nu-1)/2
    def f(z):
        u=z**4
        return z**(4*nu-1)*np.exp(-2*u)*kve(mu,u)/ive(mu,u)
    f0=quad(f,0,3.2,epsabs=5e-13,epsrel=5e-13,limit=300)[0]
    return 8*f0/np.pi**(nu+1)


def c(nu,k,E):
    """Leading coefficient of d/(k L R)."""
    b=np.pi*E**(1/nu)
    return np.exp((np.log(b/2)-(k-1)*np.log(16)
                   +2*math.lgamma(k)-2*(k-1)*np.log(k))/(2*k))


def sample_error(nu):
    """Compare Bessel-node quadrature with direct integration for an even
    bandwidth-8/11 test sinc(t/11)^16. Truncate each side near t=400.
    """
    mu=(nu-1)/2
    q,w=np.polynomial.legendre.leggauss(36)
    q,w=(q+1)/2,w/2
    def D(t):
        return np.sinc(t/11)**16
    t=np.arange(1,400)[:,None]+q
    num=np.sum(w*D(t)*t**nu)+np.sum(w*2*q**(1+2*nu)*D(q*q))
    approx=np.arange(1,401)+mu/2-.25
    x=np.array([brentq(lambda u:jv(mu,np.pi*u),a-.49,a+.49,xtol=2e-14)
                for a in approx])
    sampled=np.sum(2*x**(nu-1)*D(x)/(np.pi*jvp(mu,np.pi*x))**2)
    return abs(sampled/num-1)


def saddle(k,w):
    """Evaluate the exact complex pole product for shifted centers and
    compare it with the predicted exponential in the proof of (6).
    Here w is L/(4k), nu=2. The test includes the folded outer gap.
    """
    mp.dps=80
    L=4*k*w
    sigma=mp.exp(-L/2)
    b=mp.pi/mp.sqrt(12)
    m0=(b/(2*16**(k-1))*(mp.factorial(k-1)/k**(k-1))**2*
        L**(2*k-1)/sigma)**(mp.mpf(1)/(2*k))
    m=mp.ceil(m0)
    widths=[sigma*m0/b]
    for j in range(1,k):
        widths.append(widths[-1]*16*m0**2/(L*j/k)**2)
    assert abs(2*m0*widths[-1]/L-1)<mp.mpf('1e-64')
    poles=[]
    for j,gam in enumerate(widths):
        z=gam*(mp.j+mp.mpf('.17')*(-1)**j)
        root=z/(1+mp.sqrt(1-z*z))
        poles.append(root)
    poles.extend([1/mp.conj(z) for z in poles[::-1]])
    worst=mp.mpf(0)
    for j in range(1,k+1):
        A=m*sum(z.imag for z in poles[:j])
        B=m*sum(z.imag/abs(z)**2 for z in poles[j:])
        r=mp.sqrt(A/B)
        for log_y in [-1,-.5,0,.5,1]:
            y=mp.exp(log_y)
            t=mp.j*r*y
            v=mp.mpc(1)
            for i,z in enumerate(poles):
                f=(t-z)/(t-mp.conj(z))
                if i>=j:
                    f*=mp.conj(z)/z
                v*=f**m
            worst=max(worst,abs(v*mp.exp(2*mp.sqrt(A*B)*(y+1/y))-1))
    return float(worst)


if __name__=='__main__':
    print("nu  bandlimited error   c(1)        c(2)        c(3)        quadrature discrepancy")
    for nu in (.5,1.,1.5,2.,3.,4.,5.,6.):
        E=step_constant(nu)
        err=sample_error(nu)
        assert err<2e-10
        if nu==2:
            assert abs(E-1/12)<1e-12
        print("%3g %.12g   %.9f %.9f %.9f    %.3g"%(nu,E,*(c(nu,k,E) for k in (1,2,3)),err))
    print("k   max relative complex product error, L/(4k)=24 and 60")
    for k in [1,2,3]:
        a,b=saddle(k,24),saddle(k,60)
        assert a<1e-4 and b<1e-16
        print("%d        %.4g          %.4g"%(k,a,b))
