"""Floating-point reconstruction of the 171-pole reciprocal five-port.

Requires Python 3.11+, NumPy and SciPy. This check is diagnostic only.
It reconstructs lower-half-plane poles by following simple roots from
the symmetric phase choice. The proof is in compact.py.
"""
from math import atan,pi,sqrt,log,hypot
from pathlib import Path
import numpy as np
from scipy.optimize import brentq,root
from scipy.special import expit
from compact import PARAMS,STATE,cuts,edges,benchmark

cuts=np.asarray(cuts)/100
params=[(m,float(q),float(c),float(k)) for m,q,c,k in PARAMS]
target=float(benchmark()[1].lo)
center=np.asarray(STATE,float)

def solve_poles(L,R,m,q,c,k):
    a=q**np.arange(-m,m+1,dtype=float)
    residual=0.
    poles=[]
    for s in (1,-1):
        for j in range(m+int(s>0)):
            phase=pi*((1-.25*s if s>0 else 1.25)+2*j)
            fn=lambda y: 2*np.arctan(a/np.exp(y)).sum()-phase
            t=-1j*np.exp(brentq(fn,-60.,60.))
            # Keep the root near the continuation from c=sqrt(2).
            for w in np.linspace(sqrt(2),c,33):
                goal=-(1+s*1j)/w
                for _ in range(12):
                    value=np.prod((t-a)/(t+a))
                    deriv=value*(2*a/(t*t-a*a)).sum()
                    dt=(value-goal)/deriv
                    t-=dt
                    if abs(dt)<1e-14*abs(t):break
            err=abs(np.prod((t-a)/(t+a))-goal)
            residual=max(residual,err)
            poles.append((R*t+L*k)/(t+k))
    z=np.array(poles)
    assert residual<1e-10 and np.all(z.imag<0)
    return z,residual

def orthogonal_projector(band):
    A=np.eye(5)
    return sum(np.outer(A[i]-A[j],A[i]-A[j])/2 for i,j in band)

def gates():
    result=[]
    for l,r,p,band in zip(cuts,cuts[1:],params,edges):
        poles,err=solve_poles(l,r,*p)
        result.append((l,r,p,poles,orthogonal_projector(band)))
        print('Pole count',len(poles),'minimum damping',-poles.imag.max(),'root residual',err)
    z=np.concatenate([row[3] for row in result])
    assert z.size==171
    nearest=min(np.min(abs(z[:j]-x)) for j,x in enumerate(z) if j)
    print('Nearest pole separation',nearest)
    assert nearest>1e-10
    return result

def scatter(x,rows):
    V=np.eye(5)
    for l,r,(m,q,c,k),poles,P in rows:
        A=k*(x-l);B=r-x
        n=d=a=b=1
        for j in range(-m,m+1):
            w=q**j
            n=n*(A-w*B)
            d=d*(A+w*B)
            a*=k+w
            b*=k-w
        den=hypot(b+c*a,b)*np.prod(x[:,None]-poles,axis=1)
        p=(d+c*n+1j*d)/den
        h=(d+c*n-1j*d)/den
        U=p[:,None,None]*(np.eye(5)-P)+h[:,None,None]*P
        V=V@U
    S=V@V.transpose(0,2,1)
    return S

def sample(rows,order):
    a,w=np.polynomial.legendre.leggauss(order)
    nodes=set([-112.,112.,*cuts])
    for i,x in enumerate(cuts):
        for k in (-1,1):
            z=(cuts[i+k]-x)/2 if 0<=i+k<len(cuts) else 112*k-x
            for j in range(40):nodes.add(x+z*2.**-j)
    nodes=np.array(sorted(nodes))
    c=(nodes[1:]+nodes[:-1])/2
    h=np.diff(nodes)/2
    x=(c[:,None]+h[:,None]*a).ravel()
    wt=(h[:,None]*w).ravel()
    M=scatter(x,rows)
    defect=np.max(abs(M@M.conj().transpose(0,2,1)-np.eye(5)))
    sym=np.max(abs(M-M.transpose(0,2,1)))
    T=abs(M)**2
    print('Order',order,'unitarity residual',defect,'symmetry residual',sym)
    assert defect<1e-7 and sym<1e-12
    def evaluate(y):
        v=y[0]
        f=expit(-np.array([v+x/2,*[a+b*x for a,b in zip(y[1::2],y[2::2])],v+x])).T
        fgap=f[:,:,None]-f[:,None,:]
        j=(T*fgap).sum(axis=2)
        N=wt@j;W=(wt*x)@j
        return np.r_[2*v*N[0]+W[0]-target,np.c_[N[1:4],W[1:4]].ravel()],v*N[0]
    sol=root(lambda y:evaluate(y)[0],center,options={'xtol':1e-11})
    e,power=evaluate(sol.x)
    shift=max(abs(sol.x-center))
    print('Adjustment',shift,'residual',max(abs(e)),'power',power)
    assert power>.3753016 and shift<2e-9 and max(abs(e))<1e-10
    return power

if __name__=='__main__':
    rows=gates()
    p=sample(rows,16)
    u=sample(rows,28)
    assert abs(p-u)<1e-10
