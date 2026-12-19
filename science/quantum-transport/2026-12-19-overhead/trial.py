"""Numerical illustrations for the reflected taper, omitted from the proof."""
import math
import numpy as np
from scipy.optimize import brentq


def cumulative(v,cap):
    w=np.minimum(v,np.expm1(cap/2))
    return (v*v+2*((1+w)*np.log1p(w)-w)+cap*(v-w))/np.pi**2


def profile(m,B):
    M=brentq(lambda t:cumulative(t,math.log(t)-B)-m,max(1,math.exp(B)),10*math.sqrt(m))
    cap=math.log(M)-B
    target=np.arange(1,m+1)
    v=np.sqrt(target*np.pi**2)
    for _ in range(12):
        v-=(cumulative(v,cap)-target)*np.pi**2/(2*v+np.minimum(2*np.log1p(v),cap))
    assert np.max(abs(cumulative(v,cap)-target))<1e-9
    v[-1]=M
    return M,v


def moments(M,v,q=24):
    # Integrate the two scaled defects, avoiding cancellation near loss zero.
    nodes,weights=np.polynomial.legendre.leggauss(q)
    breaks=np.unique(np.r_[np.arange(-28,0),0,v])
    mass=[]
    both=[]
    lv=np.concatenate([v,2*M-v[::-1]])
    for x,y in zip(breaks,breaks[1:]):
        u=(x+y)/2+nodes*(y-x)/2
        w=np.exp(u-M)
        L=-np.log(np.tanh(np.abs((u[:,None]-lv)/2))).sum(1)
        ix=(1-w)/(1+w)
        kernel=np.exp(2*u-2*L)/((1+w)**4*(1+ix**4*np.exp(-2*L)))
        mass.append(8*(y-x)*np.dot(weights,kernel*ix**2))
        both.append(6*(y-x)*np.dot(weights,kernel*(1+ix**4)))
    scale=math.exp(-2*M)
    a=scale*math.fsum(mass)
    b=a+scale*(4/3)*math.fsum(both)
    loss=-math.expm1(1.5*math.log1p(.5*a)-.5*math.log1p(1.5*b))
    normal=math.sqrt((1+1.5*b)/(1+.5*a))
    return loss,normal


def delay_bracket(M,v):
    # On the nonnegative line evaluate at one and bound every kernel
    # separately by its peak, at its center or at zero, whichever is feasible.
    aa=np.exp(-v)*(1+np.exp(2*(v-M)))
    target=np.pi*(np.arange(len(v)+1)+.5)
    lo=np.full_like(target,-12.)
    hi=np.full_like(target,M+math.log(100*len(v)))
    for _ in range(68):
        s=(lo+hi)/2
        y=np.exp(s)
        phase=2*(np.arctan(2*y*np.exp(-M))+np.arctan(y[:,None]*aa).sum(1))
        lo,hi=np.where(phase<target,s,lo),np.where(phase<target,hi,s)
    tan=2*np.exp((lo+hi)/2-M)
    c=1/np.hypot(1,tan)
    h=c*tan
    lower=max(sum((1+c[j::2])/h[j::2])+sum(h[1-j::2]/(1+c[1-j::2])) for j in (0,1))
    upper=max(sum(2/h[j::2])+sum(2*h[1-j::2]) for j in (0,1))
    return lower,upper


if __name__=='__main__':
    print('Floating diagnostics. I and A columns are finite-order proxies, not bounds.')
    print('  B   m       M     loss         I proxy    A proxy range          D^2 loss range')
    for B in (-2,0,2):
        for m in (12,48,192,768):
            M,v=profile(m,B)
            loss,normal=moments(M,v)
            J=(loss*np.exp(2*M)-48*np.exp(B))/24
            lo,hi=normal*np.array(delay_bracket(M,v))
            print(f'{B:3d} {m:3d} {M:7.3f} {loss:10.4e} {J:10.6f}    '
                  f'{lo*np.exp(-M):.7f} {hi*np.exp(-M):.7f}     '
                  f'{lo*lo*loss:10.6f} {hi*hi*loss:10.6f}')
