import numpy as np
from scipy.integrate import quad
from scipy.special import ndtr
from scipy.linalg import eigh
from scipy.stats import norm
from math import pi, exp, cosh, sqrt
def sech(x):
    z=np.exp(-np.abs(x))
    return 2*z/(1+z*z)
def qpos(x):
    z=exp(-2*x)
    return -2*z/(1+z)+4*x*z/(1+z)**2
def qexp(x):
    if x>=0:
        z=exp(-x)
        return -2*z/(1+z*z)+4*x*z/(1+z*z)**2
    return (-2-qpos(-x))*exp(x)
def g(a,b):
    x=a*b
    return b/(1+np.expm1(-x)/x) if a!=np.inf else b
# Exact analytic coefficients evaluated independently by quadrature.
Cinf=2*quad(lambda x:x*x*sech(x),0,100,epsabs=1e-12)[0]
assert abs(Cinf-pi**3/4)<1e-11
assert abs(2*quad(sech,0,100)[0]-pi)<1e-11
assert abs(quad(qexp,-100,0)[0]+quad(qexp,0,100)[0])<1e-12
print("C(infinity) =", format(Cinf,'.12f'), "pi^3/4 =",format(pi**3/4,'.12f'))
print("instantaneous coefficient divided by a =",format(pi/2,'.12f'))
# Stable exact finite-mu scaled primitive quadrature on central region, with
# dropped far positive region bounded analytically in the paper.
for mu in [2,4,8,16,32]:
    w=lambda x:exp(-x*x/(2*mu*mu))
    Iq=quad(lambda x:qexp(x)*np.expm1(-x*x/(2*mu*mu)),-100,0,epsabs=1e-12)[0]+quad(lambda x:qexp(x)*np.expm1(-x*x/(2*mu*mu)),0,100,epsabs=1e-12)[0]
    delta=norm.pdf(mu)*Iq/mu
    def j(x):
        if x<0:
            return quad(lambda u:qexp(u)*w(u),-100,x,epsabs=1e-12)[0]-Iq*ndtr(x/mu-mu)
        return -quad(lambda u:qexp(u)*w(u),x,100,epsabs=1e-12)[0]+Iq*ndtr(mu-x/mu)
    v=quad(lambda x:j(x)**2*exp(-x+x*x/(2*mu*mu)),-min(35,mu*mu),0,epsabs=1e-9)[0]+quad(lambda x:j(x)**2*exp(-x+x*x/(2*mu*mu)),0,min(35,mu*mu),epsabs=1e-9)[0]
    short=2*quad(lambda x:w(x)*sech(x),0,100)[0]/(1-norm.pdf(mu)/mu*2*quad(lambda x:w(x)*sech(x),0,100)[0])/2
    print(f"mu={mu:2d}  long_scaled_central={v/(1+delta)**2:.9f}  short_scaled={short:.9f}")
# Independent Galerkin lower bounds on the crossover, using FFT integration
# and a finite Gaussian even basis H. These are diagnostic, not certified
# approximations to the complete optimum.
n=16384; L=40.; dx=2*L/n; x=np.arange(n)*dx-L
width=np.geomspace(.12,4.5,20)
H=np.exp(-x[:,None]**2/(2*width[None,:]**2))
R=np.exp(-x[:,None]/2)*H
M=dx*(R.T@R)
s,U=eigh(M)
A=U[:,s>1e-9]/np.sqrt(s[s>1e-9])
R=R@A; H=H@A
ell=dx*H.sum(axis=0)
F=np.fft.fft(R,axis=0, norm='ortho')*sqrt(dx)
b=(2*pi*np.fft.fftfreq(n,dx))**2+0.25
last=0
for a in [.001,.01,.1,1,10,100,np.inf]:
    E=(F.conj().T@(g(a,b)[:,None]*F)).real
    val=float(ell@np.linalg.solve(E,ell))
    assert val>last
    assert val<=Cinf+1e-5
    last=val
    print(f"Galerkin a={a}: C_lower~{val:.10f}")
print("PASS: coefficient, primitive and constrained crossover diagnostics")
