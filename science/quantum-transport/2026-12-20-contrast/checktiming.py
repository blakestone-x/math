"""Midpoint-refined numerical check of the M=11 pulse timing law."""
from math import pi
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq
from strong import driver, section, C, s
from linewidth import signal


def wedge(a,b):
    return a[...,0]*b[...,1]-a[...,1]*b[...,0]


def reference():
    sol=solve_ivp(driver,(0,30),[1.0017,C[1],.77,0.],method='DOP853',dense_output=True,
                  rtol=3e-14,atol=2e-16,events=section)
    assert sol.success
    lo,hi=sol.t_events[0][-2:]
    assert np.linalg.norm((sol.sol(hi)-sol.sol(lo))[:2])<1e-9
    def threshold(t):
        return signal(sol.sol(t)[:2][None,:],12,11)[-1][0]+.0004
    mid=lo+(hi-lo)/3
    up=brentq(threshold,lo,mid)
    down=brentq(threshold,mid,hi)
    P=sol.sol(hi)[3]-sol.sol(lo)[3]
    print('scaled period %.9f  original %.5f' % (P,P/(s*.2)))
    print('duty above 0.0004 %.9f' % ((sol.sol(down)[3]-sol.sol(up)[3])/P))
    return P,hi-lo,lambda x: sol.sol(lo+((x+up-lo)%(hi-lo)))[:2].T


def estimates(P,length,orbit,n):
    # Split-period integrals in the arc coordinate with origin on the rising edge.
    start=orbit(np.array([0.]))
    x=orbit(length*(np.arange(n)+.5)/n)
    d=x-C
    f,J,Q,_,_=signal(x,10,11)
    dt=(length/n)/np.sqrt((f*f).sum(axis=1)+.025**2)
    assert abs(dt.sum()-P)<1e-7
    D=wedge(d,f)
    Jd=np.einsum('ijk,ik->ij',J,d)
    a=1-wedge(d,Jd)/D
    b=wedge(Jd,f)/D
    r=np.stack((f[:,1],-f[:,0]),1)/D[:,None]
    p=np.stack((-d[:,1],d[:,0]),1)/D[:,None]
    gain=np.exp(.5*b*dt)
    def force(rate):
        return np.expm1(.5*rate*dt)/rate
    def advance(halfstep,source):
        # Cycle through twice. One lap attenuates the initial error by about exp(-155) or less.
        y=0.
        out=np.empty(n)
        for i in range(2*n):
            j=i%n
            temp=halfstep[j]*y+source[j]
            out[j]=temp
            y=halfstep[j]*temp+source[j]
        return out,y
    def variance(u,v):
        return ((Q[:,0]+Q[:,3])*u[:,0]*v[:,0]+Q[:,1]*(u[:,0]*v[:,1]+v[:,0]*u[:,1])
                +Q[:,2]*u[:,1]*v[:,1])
    qrev,q0=advance(gain[::-1],(-a*force(b))[::-1])
    z=p+qrev[::-1,None]*r
    V=variance(z,z)@dt/P**2
    internal=Q[:,3]@(z[:,0]**2*dt)/P**2
    R,R0=advance(gain**2,variance(r,r)*force(2*b))
    _,cross=advance(gain,variance(z,r)*force(b))
    f0,_,_,U,_=signal(start,10,11)
    correction=U[0,0]@(start[0]-C)/(U[0,0]@f0[0])-q0
    attenuation=np.exp(b@dt)
    rise=V+2*(1-attenuation)*correction*(correction*R0+cross)/P**2
    print('steps',n)
    print('phase exterior %.9f  interior %.9f  total %.9f' % (V-internal,internal,V))
    print('maximum radial %.7f' % R.max())
    print('rise correction %.9f  rise-to-rise variance factor %.9f' % (correction,rise))
    return np.array([V,R.max(),rise])


if __name__=='__main__':
    base=reference()
    first=estimates(*base,2**14)
    final=estimates(*base,2**16)
    assert np.max(abs(first/final-1))<1.e-5
    P0=base[0]/(s*.2)
    flux=1.380649e-23/6.62607015e-34
    V,R,jitter=final
    print('phase quality times frequency per channel at 1 K, Hz %.5f' % (flux/(2*pi*P0*V)))
    print('minimum channels at 1 kHz, 1 K, 0.01 cycle timing and 10% radial RMS',
          int(np.ceil(1000*P0*max(1.e4*V,100*R,1.e4*jitter)/flux)))
