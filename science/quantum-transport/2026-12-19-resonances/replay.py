"""Full four-port numerical diagnostics for pole-budget.md. Binary64 only."""
from functools import cache
import json
from math import pi, sqrt, tanh
from pathlib import Path

import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq, root

if not __debug__:
    raise RuntimeError("Enable assertions")

P = 16/25
CANON = np.array([[1j,1.],[-1.,-1j]])/sqrt(2)
EYE = np.eye(4)
EDGES = [(0,3), (0,1), (0,2), (1,3), (2,3), (1,2)]
LEFT,RIGHT = np.array(EDGES).T
INCIDENCE = EYE[LEFT]-EYE[RIGHT]
MAIN = (0,3,4)
RETURNS = (1,2,5)
ORDER = MAIN+RETURNS
DATA = json.loads(Path(__file__).with_name("filters.json").read_text())
VSTAR = brentq(lambda x: x*tanh(x/2)-3,3.,4.)
KSTAR = (9/4)*VSTAR**3/(4*np.cosh(VSTAR/2)**2)


@cache
def polynomials(n):
    row = DATA[n-2]
    A = np.poly1d(np.array(row['A'][::-1])/1e6)
    B = np.poly1d(np.array(row['B'][::-1])/1e6)
    return A,B


@cache
def reactance(n,sign):
    """s=P/conj(P), with P monic on upper zeros of A+sign*iB."""
    A,B = polynomials(n)
    roots = (A+sign*1j*B).r
    p = np.poly1d(roots[roots.imag>0],r=True)
    num,den = np.poly1d(-p.c.imag),np.poly1d(p.c.real)
    poles = den.r
    assert max(abs(poles.imag))<1e-9
    poles = poles.real
    residues = num(poles)/den.deriv()(poles)
    assert min(residues)>0
    return poles,residues


def Kpair(x,n):
    result = []
    for sign in (1,-1):
        poles,residues = reactance(n,sign)
        result.append(sum(r/(x-a) for a,r in zip(poles,residues)))
    return (result[0]+result[1])/2,(result[0]-result[1])/2


def additive(xs,n):
    K = np.zeros((len(xs),4,4))
    for k,(i,j) in enumerate(EDGES):
        a,b = Kpair(xs[:,k],n if k in MAIN else 2)
        K[:,i,i] += a
        K[:,j,j] += a
        K[:,i,j] = K[:,j,i] = b
    return 2*np.linalg.inv(EYE+1j*K)-EYE


def stage(x,is_main):
    if is_main:
        a = x**3-(1-P)*x
        b = sqrt(P)
        den = (x+1j*b)*(x*x+1j*b*x-1)
    else:
        a,b,den = x,1.,x+1j
    return (a[:,None,None]*np.eye(2)+b*CANON)/den[:,None,None]


def reciprocal(xs,z0,widths,correct=True):
    result = np.tile(EYE.astype(complex),(len(xs),1,1))
    for k in ORDER:
        R = np.zeros((4,4))
        for l in ORDER[:ORDER.index(k)]:
            if l in RETURNS and correct:
                i,j = EDGES[l]
                R[i,j] = widths[l]/(sqrt(2)*(z0[k]-z0[l]))
                R[j,i] = -R[i,j]
        V = np.linalg.solve(EYE+.5*R,EYE-.5*R)
        U = stage(xs[:,k],k in MAIN)
        result = result@V
        result[:,:,list(EDGES[k])] = result[:,:,list(EDGES[k])]@U
        result = result@V.T
    return result@result.transpose(0,2,1)


@cache
def profile(n,main):
    if n:
        degree = n if main else 2
        A,B = polynomials(degree)
        def W(x):
            return B(x)**2/(A(x)**2+B(x)**2)
    elif main:
        def W(x):
            return (P/((x**3-(1-P)*x)**2+P))**2
    else:
        def W(x):
            return 1/(1+x*x)**2
    m = []
    for k in (0,2):
        value,err = quad(lambda x:x**k*W(x),-np.inf,np.inf,
                         epsabs=1e-12,epsrel=1e-12)
        assert err < 2e-10
        m.append(value)
    x = np.linspace(-8,8,2502)
    if n:
        a,b = Kpair(x,degree)
        actual = abs(1/(1+1j*(a+b))-1/(1+1j*(a-b)))**2
    else:
        U = stage(x,main)
        actual = abs((U@U.transpose(0,2,1))[:,0,1])**2
    assert max(abs(actual-W(x)))<5e-11
    sigma = sqrt(m[1]/m[0])
    return m[0],sqrt(3)*sigma,m[0]/(sqrt(12)*sigma)


def case(n,t,order,*,e=.01,v=3.,correct=True):
    D = 2-3*e
    q = np.array([.5,1/3,2/3,(1-e)/D,(1-2*e)/D,-1/(3*D)])
    s = np.array([0.,e,2*e,1.])
    r = np.array([0.,e*e,-e*e,0.])
    d = s[RIGHT]-s[LEFT]
    z0 = (r[LEFT]-r[RIGHT])/d
    X = v+(1+s[LEFT])*z0+r[LEFT]
    weight = .25/np.cosh(X/2)**2
    M,b,R = np.array([profile(n,k in MAIN) for k in range(6)]).T
    widths0 = t*np.sqrt(abs(q)/(d*weight*M*b))
    B = sum(np.sqrt(d/(weight*R))*abs(q)**1.5)
    predicted = (9/4)*v**3*1.5**3/(B*B*KSTAR)

    # Geometric panels centered on each unperturbed peak location.
    nodes,gw = np.polynomial.legendre.leggauss(order)
    edges = [-110.,0.,110.]
    for zc,shift,w in zip(z0,b*np.sign(q),widths0):
        x0 = zc+w*shift
        xh = w*2.**np.arange(-3,50)
        edges.extend([zc,x0,*list(x0+xh),*list(x0-xh)])
    edges = np.unique(np.clip(edges,-110.,110.))
    half = np.diff(edges)/2
    z = ((edges[:-1]+half)[:,None]+half[:,None]*nodes).ravel()
    weights = (half[:,None]*gw).ravel()
    logits = v+z[:,None]*(1+s)+r
    affinity = (z[:,None]-z0)*d
    cosh = np.cosh(logits/2)
    density = np.sinh(affinity/2)/(2*cosh[:,LEFT]*cosh[:,RIGHT])
    density *= weights[:,None]/t**2

    def run(factors,test=False):
        widths = widths0*np.r_[1.,factors,1.]
        xs = (z[:,None]-z0)/widths-np.sign(q)*b
        S = additive(xs,n) if n else reciprocal(xs,z0,widths,correct)
        flow = abs(S[:,LEFT,RIGHT])**2*density
        net = np.column_stack([flow.sum(axis=0)@INCIDENCE,(z@flow)@INCIDENCE])
        errors = (net[1:3]/np.array([1,e])).ravel()
        if not test:
            return errors
        assert np.max(abs(S-S.transpose(0,2,1))) < 1e-9
        assert np.max(abs(S@S.conj().transpose(0,2,1)-EYE)) < 1e-9
        assert max(abs(errors))<1e-8
        J,L = net[0]
        entropy = (affinity*flow).sum()
        assert abs(L/entropy-1)<1e-4, (L/entropy,errors)
        power = 2*v*t*t*J
        heat = 2*power+4*t*t*L
        gap = L/(v*J+L)
        assert min(power,heat,gap)>0
        return power,heat,gap,power/(KSTAR*gap**2),predicted,max(abs(errors))
    return run


def main():
    print("model, t, power, hot heat, relative deficit, ratio, limit, balance residual")
    for n in (0,6):
        for correct in ((False,True) if n == 0 else (True,)):
            label = f"reactance-{n}" if n else ("aligned" if correct else "unaligned")
            for t in (1e-6,1e-7,1e-8,1e-9):
                opt = root(case(n,t,64 if n else 20,correct=correct),np.ones(4),tol=1e-11)
                assert max(abs(opt.fun)) < 1e-10 and min(opt.x)>0
                row = case(n,t,96 if n else 36,correct=correct)(opt.x,test=True)
                print(label,t,*[f"{x:.9g}" for x in row])
            if correct:
                assert abs(row[3]-row[4])<6e-4
            else:
                assert row[3]<.95*row[4]
    print("PASS")


if __name__ == '__main__':
    main()
