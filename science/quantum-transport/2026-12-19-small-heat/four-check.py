"""Balanced four-probe construction with finite bands on internal links.

Take V=2/q, full affine lead contacts, and power q^4 below the root for the
two zero-charge affine returns. No analytic gate approximation is made.
Every coefficient is calculated in centered particle and energy moments.
The resulting parallel mode budgets are intentionally conservative.
"""
from math import ceil, sqrt
import numpy as np
from scipy.optimize import brentq
from scipy.special import roots_legendre, expit

H, C = 2., 1.
eta = 1-C/H
L = np.pi**2/3
z,w = roots_legendre(40)
z,w = (z+3)/2,w/2


def affine_entropy(u, n):
    theta = sqrt(1-(2*u+n*n)/L)
    shift = (2*u+n*n)/(L*theta*(1+theta))
    return u*shift + n*n/theta


def make_edge(first, second, c, r, scale=1):
    # Logits a+b*x, in local x for contact probes, x=E/V for shared link.
    a,b = first
    d,e = second
    x = (a-d)/(e-b)
    logit = a+b*x
    rel = r/(e-b)
    assert abs(c[1]-x*c[0]-rel) < 1e-5*abs(rel)
    h = .45*abs(rel/c[0])
    def column(s):
        u = s*h*z
        # F(logit + b*u) - F(logit + e*u)
        j = expit(-logit-b*u)*expit(logit+e*u)*(-np.expm1(-(e-b)*u))
        return h*np.array([w@j,w@(u*j)])
    mat = np.column_stack((column(1),column(-1)))
    pair = np.array([c[0],rel])
    coeff = np.linalg.solve(mat,pair)/scale
    assert min(coeff) > 0
    k = ceil(1.0001*max(coeff))+1
    assert max(coeff/k) < 1
    particles,relative = mat@(coeff*scale)
    returned = np.array([particles,x*particles+relative])
    return k,returned


def trial(q):
    V = 2/q
    def cost(a):
        p = eta*q-a*q*q
        return a - C*(H*affine_entropy(q/H**2,0)+C*affine_entropy((p-q)/C**2,0))/q**2
    a0 = brentq(cost, .01,.5,xtol=1e-15)
    alpha = a0 + q*q
    p = eta*q-alpha*q*q
    I = p/V
    states, entropy = [], 0.
    for temperature,Q,n in ((H,q,I),(C,p-q,-I)):
        u = Q/temperature**2
        theta = temperature*sqrt(1-(2*u+(n/temperature)**2)/L)
        entropy += temperature*affine_entropy(u,n/temperature)
        states.append(np.array([n/theta,1/theta]))
    R = alpha*q*q/C-entropy
    assert R > 0
    r = R/5
    S = np.array([1.2,1.])
    T = np.array([2.2,2.])
    shared = np.zeros((2,2))
    modes = 2
    err = 0.
    for i,(mu,demand) in enumerate(((0.,[I,q]),(V,[-I,p-q]))):
        s = np.array([S[0]+S[1]*mu/V,S[1]/V])
        t = np.array([T[0]+T[1]*mu/V,T[1]/V])
        d0,d1 = s-states[i],t-states[i]
        c0 = np.linalg.solve(np.vstack((d0,d1)),[r,d1@demand-r])
        actual = np.zeros(2)
        for j,(partner,c) in enumerate(((s,c0),(t,demand-c0))):
            k,give = make_edge(states[i],partner,c,r)
            actual += give
            modes += 2*k
            shared[j] += [give[0],mu/V*give[0]+give[1]/V]
        err = max(err, np.max(abs(actual-demand)))
    k,give = make_edge(S,T,shared[0],r,V)
    err = max(err,np.max(abs(give-shared[0])),np.max(abs(give+shared[1])))
    modes += 2*k
    return modes*q**5,R/q**4,err/q


if __name__ == '__main__':
    print('H=2 C=1  V=2/q  power=affine root - q^4')
    print('     q       total modes * q^5    reserve/q^4     max scaled residual/q')
    last = None
    for q in [.04,.02,.01,.005,.0025,.00125,.000625]:
        budget,r,err = trial(q)
        print(f'{q:9.5g}       {budget:12.5f}       {r:10.7f}             {err:7.1g}')
        assert err < 1e-12
        if last is not None:
            assert abs(budget/last - 1)<.5
        last = budget
