"""Exact identities and fixed-size numerical diagnostics for leading coefficients."""
import numpy as np
import sympy as S
from scipy.optimize import minimize
from math import factorial
z,xi=S.symbols('z xi')
P=z**3-xi*z**2-3*z+xi
assert S.factor(S.diff(P,z).subs(xi,(3*z-z**3)/(1-z**2))+(3+z**4)/(1-z**2))==0
print('Exact cubic middle-root derivative identity passed.')
def heat(p,t):return S.expand(sum((-t/2)**k/factorial(k)*S.diff(p,z,2*k) for k in range(S.degree(p,z)//2+1)))
def coeff(p,d):return np.array([float(S.Poly(p,z).nth(k)) for k in range(d)])
def optK(p,scale):
    # compute roots with high precision then construct scaled inverse rows directly
    # from polynomial products to avoid cancellation in a nearly singular inversion
    rr=sorted(S.re(r).evalf(40) for r in S.nroots(p,n=40,maxsteps=3000))
    d=len(rr)
    V=np.array([[float(r**k) for r in rr] for k in range(d)])
    L=[]
    for i,r in enumerate(rr):
        num=S.prod(z-rr[j] for j in range(d) if j!=i)
        den=S.prod(r-rr[j] for j in range(d) if j!=i)
        L.append(coeff(num*scale/den,d))
    L=np.array(L)
    def fun(t):
        w=np.exp(np.r_[t,0.])
        F=V@np.diag(w)@V.T
        G=L.T@np.diag(1/w)@L
        return np.log(np.linalg.eigvalsh(F)[-1])+np.log(np.linalg.eigvalsh(G)[-1])
    sol=minimize(fun,np.zeros(d-1),method='BFGS',options={'gtol':1e-8,'maxiter':1000})
    return float(np.exp(sol.fun))
# N=3, nodes {-1,0,1}, u=0.  B_u=||coeff[z²(z²−1)²]||² = 6.
N=3;Q=(z+1)*z*(z-1)
for theta in [0,S.Rational(1,2),2]:
    rr=sorted(float(S.re(r)) for r in S.nroots(P.subs(xi,theta)))
    q=rr[1]; expected=6*(2*(1-q*q)/(3+q**4))**2
    vals=[]
    for sig in [S.Rational(1,16),S.Rational(1,64),S.Rational(1,256)]:
        c=sig*theta
        vals.append(optK(heat((z-c)*Q*Q,sig**2),sig**2))
    print('cubic ξ=',theta, 'predicted', expected,'observed',vals)
# d=5, nodes collapse to R=1. Hermite derivative constants.
d=5; H=heat(z**d,S.Integer(1)); hh=S.nroots(H,n=40,maxsteps=200)
A=float(sum(1/abs(S.diff(H,z).subs(z,r)) for r in hh))
expected=(sum(1 for k in range(d)))*(sum(float(S.binomial(d-1,k)**2) for k in range(d)))*A*A
vals=[]
for sig in [S.Rational(1,8),S.Rational(1,32),S.Rational(1,128)]:
    u=[1-sig**2,1-2*sig**2];c=sum(u)/2
    p=heat((z-c)*S.prod((z-a)**2 for a in u),sig**2)
    vals.append(optK(p,sig**(d-1)))
print('global d=5 R=1 predicted',expected,'observed',vals)
print('Numerical optimizations are diagnostics, not proof certificates.')
