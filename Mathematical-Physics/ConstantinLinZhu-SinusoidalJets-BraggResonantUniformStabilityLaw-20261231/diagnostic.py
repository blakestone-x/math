"""Illustrative double-precision Floquet checks; not part of proof."""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import minimize_scalar, brentq
from math import pi, sin, cos, sqrt

def trace_increment(q,e,eta):
    # Shift the velocity minimum to t=0 and use symmetry to integrate
    # over [0,pi]. The factorized full trace is 2(ad+bc), since the
    # transfer from -pi to 0 equals diag(1,-1) F^-1 diag(1,-1).
    def rhs(t,y):
        P=(e+eta)/(e+2*sin(t/2)**2)
        return [y[2],y[3],(P-q*q)*y[0],(P-q*q)*y[1]]
    # y=(a,b,c,d) for half transfer.
    a,b,c,d=solve_ivp(rhs,(0,pi),[1,0,0,1],rtol=2e-11,atol=2e-12).y[:,-1]
    return (2*(a*d+b*c)-2*cos(2*pi*q))/(4*pi*pi)

C=(9/(16*sqrt(6)))**(2/3)
for n in [16,32,64,128,256,512]:
    q=.5
    r=.5-1/n
    J=(2*cos(2*pi*r)+2)/(4*pi*pi)
    def opt(eta):
        res=minimize_scalar(lambda lx:trace_increment(q,eta*np.exp(lx),eta),bounds=(-4,3),method='bounded',options={'xatol':1e-8})
        return res.fun,np.exp(res.x)
    eta=brentq(lambda x:opt(x*n**(-4/3))[0]-J,.15,.6,xtol=1e-9)*n**(-4/3)
    print(n, f'{eta*n**(4/3):.9f}', f'{opt(eta)[1]:.9f}')
print('limiting constants',f'{C:.9f}',f'{1/3:.9f}')
