"""Finite-width numerical stress test of the new stage on moderate fixed states."""
from math import pi, sqrt, tanh
import numpy as np
from scipy.optimize import root, brentq
from scipy.integrate import quad

a = 1/6
c = sqrt((1-a*a)/2)
e = 0.01
v = 3
roots = [(0,3),(0,1),(0,2),(1,3),(2,3),(1,2)]
i,j = np.array(roots).T
D = 2-3*e
q = np.array([.5,1/3,2/3,(1-e)/D,(1-2*e)/D,-1/(3*D)])
s = np.array([0,e,2*e,1])
r = np.array([0,e*e,-e*e,0])
d = s[j]-s[i]
z0 = (r[i]-r[j])/d
X = v+(1+s[i])*z0+r[i]
weight = .25/np.cosh(X/2)**2
sigma = 1/sqrt(3-2*a)
b = sqrt(3)*sigma
M = (3-2*a)*(1-a*a)**2*pi/(4*(1-a)*sqrt(2*(1-a)))
widths = np.sqrt(abs(q)/(d*weight*M*b))
incidence = np.eye(4)[i]-np.eye(4)[j]
vstar = brentq(lambda x:x*tanh(x/2)-3,3.,4.)
Kstar = 9/4*vstar**3/(4*np.cosh(vstar/2)**2)
limit = (9/4)*v**3*(3/2)**3/(sum(np.sqrt(d/weight)*abs(q)**1.5)**2)*M/(2*sqrt(3)*sigma)/Kstar


def stage(x):
    matrix = np.zeros((len(x),2,2),dtype=complex)
    matrix[:,0,0] = x*x-a+1j*c
    matrix[:,1,1] = x*x-a-1j*c
    matrix[:,0,1] = c
    matrix[:,1,0] = -c
    return matrix/(x*x-1+1j*sqrt(2*(1-a))*x)[:,None,None]


def profile(x):
    return (1-a*a)**2/(x**4-2*a*x*x+1)**2


def check():
    x = np.linspace(-25,25,2501)
    U = stage(x)
    assert np.max(abs(U@U.conj().transpose(0,2,1)-np.eye(2)))<3e-14
    assert np.max(abs(abs((U@U.transpose(0,2,1))[:,0,1])**2-profile(x)))<3e-14
    for j,target in [(0,M),(2,M*sigma**2)]:
        value,error = quad(lambda x:x**j*profile(x),-np.inf,np.inf,
                           epsabs=1e-12,epsrel=1e-12)
        assert abs(value-target)<1e-12 and error<5e-12


def response(t,n):
    x,w = np.polynomial.legendre.leggauss(n)
    positions = [0.,-100.,100.]
    for z,scale in zip(z0,widths):
        points = scale*t*2.**np.arange(-2,38)
        positions.extend([z,*(z-points),*(z+points)])
    breaks = np.unique(np.clip(positions,-100.,100.))
    half = (np.diff(breaks)/2)[:,None]
    z = (breaks[:-1,None]+half*(1+x)).ravel()
    weights = (half*w).ravel()
    logits = v+z[:,None]*(1+s)+r
    diff = (z[:,None]-z0)*d
    cosh = np.cosh(logits/2)
    density = weights[:,None]*np.sinh(diff/2)/(2*cosh[:,i]*cosh[:,j]*t**2)

    def evaluate(adjust,full=False):
        scale = t*widths*np.r_[1.,adjust,1.]
        S = np.tile(np.eye(4,dtype=complex),(len(z),1,1))
        # Work from innermost pair out to enforce each return transpose.
        for k in reversed(range(6)):
            selected = list(roots[k])
            u = stage((z-z0[k])/scale[k]-np.sign(q[k])*b)
            S[:,selected,:] = u @ S[:,selected,:]
            S[:,:,selected] = S[:,:,selected] @ u.transpose(0,2,1)
        flow = density*abs(S[:,i,j])**2
        net = np.column_stack((flow.sum(axis=0)@incidence,(z@flow)@incidence))
        bal = (net[1:3]/np.array([1,e])).ravel()
        if not full:
            return bal
        assert np.max(abs(S-S.transpose(0,2,1)))<5e-14
        assert np.max(abs(S@S.conj().transpose(0,2,1)-np.eye(4)))<5e-14
        assert np.max(abs(bal))<1e-9
        J,L = net[0]
        entropy = np.sum(flow*diff)
        assert abs(L/entropy-1)<1e-7
        P = 2*v*t*t*J
        Q = 2*P+4*t*t*L
        gap = L/(v*J+L)
        assert min(P,Q,gap)>0
        return P,Q,gap,P/(Kstar*gap**2),np.max(abs(bal))
    return evaluate


if __name__=='__main__':
    if not __debug__:
        raise ValueError('Use assertions')
    check()
    print('t, P, Q, relative deficit, normalized power, balance residual')
    for t in (1e-6,1e-7,1e-8):
        sol=root(response(t,18),np.ones(4),tol=1e-11)
        assert np.max(abs(sol.fun))<1e-10 and min(sol.x)>0
        out=response(t,32)(sol.x,True)
        print(t,*out)
        assert out[3]>2.1
    print('Predicted fixed-state limit',limit)
    assert abs(out[3]-limit)<3e-5
