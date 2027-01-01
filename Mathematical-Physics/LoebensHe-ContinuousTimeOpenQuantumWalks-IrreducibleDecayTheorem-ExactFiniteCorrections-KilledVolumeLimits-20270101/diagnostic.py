import numpy as np
from scipy.linalg import expm
from scipy.special import logsumexp, gammaln
from math import exp, log
def generator(n, edges):
    Q=np.zeros((n,n))
    for i,j,r in edges:
        Q[j,i]+=r
        Q[i,i]-=r
    return Q
# finite source corrections: compare exact formulas with matrix exponentials.
Q=generator(3,[(0,1,1),(1,2,1)])
for t in [.01,.1,1.,3.,8.]:
    rho=np.array([.6,.4,0])
    p=(expm(t*Q)@rho)[:2].sum()
    assert abs(p-exp(-t)*(1+.6*t))<1e-12
Q=generator(4,[(0,2,2),(2,1,1),(1,3,2)])
for t in [.1,.7,2.,6.]:
    Y=expm(t*Q)[:,0]
    p=Y[:2].sum()
    assert abs(p-(2*exp(-t)-(1+2*t)*exp(-2*t)))<1e-12
    for n in [1,2,3]:
        Y0=expm(n*t*Q)[:,0]
        state=np.array([Y0[0],Y0[1],0.,0.])/Y0[:2].sum()
        cond=(expm(t*Q)@state)[:2].sum()
        a=Y0[0]/Y0[:2].sum()
        assert abs(cond-(a*p+(1-a)*exp(-2*t)))<1e-12
Q=generator(5,[(1,3,1),(3,1,1),(1,4,1),(3,4,1),(2,4,1)])
for t in [.1,1.,5.]:
    E=expm(t*Q)
    assert abs((E[:2,0].sum()+E[:2,1].sum())/2-(.5+.5*np.exp(-2*t)*np.cosh(t)))<1e-13
    assert abs((E[2:4,2].sum()+E[2:4,3].sum())/2-(.5*np.exp(-t)+.5*np.exp(-2*t)*np.cosh(t)))<1e-13
    assert abs((E[2:4,0].sum()+E[2:4,1].sum())/2-.5*np.exp(-2*t)*np.sinh(t))<1e-13
Q=generator(5,[(0,2,1),(2,1,1),(1,3,1),(3,4,1)])
for t in [.1,1.,5.]:
    E=expm(t*Q)
    assert abs((E[2:4,0].sum()+E[2:4,1].sum())/2-np.exp(-t)*(t+t**3/12))<1e-13
print("PASS finite exact counterexamples: matrix-exponential comparisons")
# Rate interpolation in He's credited routing: numerical log-Poisson calculations.
ells=np.array([16.,256.,65536.,2.**32,2.**64],dtype=float)
a=.4; U=2.
lw=-a*ells-logsumexp(-a*ells)
def logp(s):
    terms=lw-s+ells*np.log(s)-gammaln(ells+1)
    return logsumexp(np.concatenate((np.array([-s]),np.log(.5)+terms)))
for k in range(3):
    slow=np.exp(a)*ells[k]
    gap=np.sqrt(ells[k]*ells[k+1])
    print("pair",k+1,"lower",round(-U*logp(slow)/slow,9),"upper",round(-U*logp(gap)/gap,9))
print("target prescribed pair",round(U*(1-np.exp(-a)),9),U)
# Known classical killed-volume exact rates, used as a sanity check only.
p,q=3.,1.
for n in [2,10,100]:
    lam=p+q-2*np.sqrt(p*q)*np.cos(np.pi/(2*n+2))
    print("classical killed interval radius",n,"lambda",round(lam,9))
print("classical infinite rate",round((np.sqrt(p)-np.sqrt(q))**2,9))
print("PASS all diagnostics")
