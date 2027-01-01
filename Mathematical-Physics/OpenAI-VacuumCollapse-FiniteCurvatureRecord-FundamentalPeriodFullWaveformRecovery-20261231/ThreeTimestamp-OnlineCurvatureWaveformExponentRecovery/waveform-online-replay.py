import numpy as np
from scipy.optimize import brentq
from scipy.signal import fftconvolve
import math
# All-time coordinates are translated by the synthetic endpoint, only to avoid
# cancellation. The algorithm below receives just threshold differences and
# grid data. Fetch at integer indices equals replay of a fully stored grid.
def trial(n, nu, P, A, B, signchanging, long=False):
    L=2*n+2; m=n//2; H=np.sqrt(L); W=np.log(L) if long else np.log(np.log(L)); eps=np.exp(-H); J=np.log(L)
    def F(s):
        if signchanging: return np.sin(4*np.pi*s/P)+.13*np.cos(2*np.pi*s/P)
        return 1+.045*np.sin(4*np.pi*s/P)+.008*np.cos(2*np.pi*s/P)
    def cur(s):
        return A*np.exp(nu*s)*(F(B-s)+.05*np.exp(-.9*s)*np.abs(np.sin(s*s)))
    def hit(j):
        y=2*j+2; low=(y-np.log(2*A))/nu-1.
        a=low; target=np.exp(y); step=P/1000
        for _ in range(30000):
            b=a+step
            if abs(cur(b))>=target:
                return np.exp(-brentq(lambda x: abs(cur(x))-target,a,b))
            a=b
        raise RuntimeError('first threshold not found')
    dm1,dm,dn=map(hit,[m-1,m,n])
    D=dm1-dm; S=-np.log(D); nu0=(2*m+2)/S
    hh=eps*np.exp(-3*W)/J # dimensionless physical mesh
    count=int(np.floor((dm-dn)/D/hh))+1
    N=int(np.ceil(W*J/eps)); step=W/N
    s=S+W+np.arange(2*N+1)*step
    # Latest on t_m-origin grid: target t_n-exp(-s)
    rel=(dm-dn)/D-np.exp(-(s-S))
    assert np.min(rel)>=0
    i=np.floor(rel/hh).astype(np.int64)
    assert i.max()<count
    rho=dm-D*i*hh
    q=np.exp(-nu0*s)*cur(-np.log(rho))
    q=q/np.sqrt(np.mean(q[:N]**2)); base=q[:N] # rectangle RMS; independent exact continuous proof uses PL RMS
    cs=np.r_[0,np.cumsum(q*q)]
    ns=(cs[N:N+N+1]-cs[:N+1])/N; n0=ns[0]
    cross=fftconvolve(q,base[::-1],mode='valid')[:N+1]/N
    # Norm-normalized discrepancy; robust to roundoff near zero.
    ratios=np.sqrt(ns/n0)
    e=np.sqrt(np.maximum(0,2*n0-2*cross/ratios))
    eligible=np.flatnonzero((np.arange(N+1)*step>=np.exp(-H/2)) & (e<=eps))
    if not len(eligible):
        k=int(round(P/step)); print('nearP',e[k],eps,'enderr',dn/D*np.exp(3*W),'remainder',np.exp(-.9*(S+W)),'S',S,'nu0',nu0)
        print('no candidate',n,L,P,W); return
    j=int(eligible[0]); phat=j*step; lamhat=np.log(ratios[j])/phat
    x=np.linspace(0,1,2001)
    rr=phat*(1-x)
    raw=np.interp(S+W+rr,s,q)*np.exp(-lamhat*rr)
    raw/=np.sqrt(np.trapezoid(raw**2,x))
    truth=F(B-(S+W)-P*(1-x));truth/=np.sqrt(np.trapezoid(truth**2,x))
    err=np.max(np.abs(raw-truth))
    print(f'n={n:3d} L={L:5.1f} P={P:.2f} signed={signchanging} samples={count} log_nodes={2*N+1} per_err/eps={abs(phat-P)/eps:.4g} wave_err/eps={err/eps:.4g} nu_err/eps={abs(nu0+lamhat-nu)/eps:.4g}')
for n in (30,40,50):
    trial(n,1.8,.82,1.7,.33,False)
    trial(n,1.8,1.08,.9,-.51,True)
trial(40,1.3,3.9,1.3,.44,True,True)
