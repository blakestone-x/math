"""Finite window via Fourier quadrature and vectorized inward Jost solutions."""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq
from math import log,exp,sqrt,pi
import test_intercept as model
import test_power as base

def solve(l,ref,P,bw,tol):
    K=l*(l+1)
    k=sqrt(K)
    m=log(k)
    D=10.
    defects=[]
    def deficit(z):
        w=sqrt(K/27+z)
        sig=w/k/m**2
        L=m/sig
        dt=P*L/4096
        t=dt*np.arange(-2048,2048)
        W=np.fft.fftfreq(len(t),dt)*2*pi
        idx=abs(W)<=bw*sig
        nu=w+W[idx]
        assert min(nu)>0
        y=np.clip(2*abs(t)/L-1,1e-6,1-1e-6)
        cutoff=1/(1+np.exp(np.clip(1/(1-y)-1/y,-700,700)))
        g=cutoff*np.exp(-.5*(sig*t)**2)
        g[abs(t)>=L]=0
        g/=np.linalg.norm(g)
        coeff=np.fft.ifft(g,norm="ortho")
        keep=base.MU
        try:
            base.MU=0 if ref else model.C*model.MU
            init=np.array([base.horizon(K,f,1,.012,84) for f in nu]).T
        finally: base.MU=keep
        def ode(s,Y):
            u,v=Y.reshape(2,-1)
            r=2*(1+exp(s))
            f=1-2/r
            V=2*f/r**3 if ref else model.extra(r,f,4,8)
            return np.concatenate((r*v,r*(K*f/r**2+V-nu**2)*u))
        sol=solve_ivp(ode,(log(.012),log(D/2-1)),init.ravel(),rtol=tol,atol=.02*tol,method='DOP853')
        assert sol.success
        u,v=sol.y[:,-1].reshape(2,-1)
        flux=max(abs((v*np.conj(u)).imag/nu+1))
        assert flux<2e-6
        f=1-2/D
        Q=(nu if ref else w)**2-K*f/D**2
        if ref: Q=Q-f*2/D**3
        qx=K*2*f*(D-3)/D**4
        if ref: qx+=f*(6*f/D**4-4/D**5)
        bnu=np.sqrt(Q)*(1 if ref else nu/w)
        c=1j*(v+qx*u/(4*Q))/bnu
        R=(u-c)/(u+c)
        if ref:
            return .5-np.average(abs(R)**2,weights=np.exp(-((nu-w)/sig)**2))
        out=np.zeros_like(coeff)
        out[idx]=coeff[idx]*R
        power=abs(np.fft.fft(out,norm="ortho"))**2
        defects.append((sum(abs(coeff[~idx])**2),sum(power[abs(t)>L]),flux))
        return .5-np.sum(power[abs(t)<=L])
    z=brentq(deficit,-.24,.31,xtol=1e-9)
    if not ref: print("ell %d omitted input %.3g outside gate %.3g flux defect %.3g"%(l,*np.max(defects,axis=0)),flush=True)
    return (K/27+z)*(27 if ref else 1)

if __name__=="__main__":
    print("Finite record, known ratio",model.C**2)
    estimates=[]
    for cfg in [(4,9,8e-10),(8,16,9e-11)]:
        A,B=[[solve(l,ref,*cfg) for l in (48,96)] for ref in (True,False)]
        U,ratio=model.fit(A,B)
        print("period/L %d   fitted U %.10f   ratio %.7f"%(cfg[0],U,ratio),flush=True)
        estimates.append(ratio)
    assert abs(estimates[-1]-estimates[0])<.01
    assert abs(estimates[-1]-model.C**2)<.05
    print("Finite-record synthetic checks passed")
