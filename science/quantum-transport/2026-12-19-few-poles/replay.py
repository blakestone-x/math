"""Independent floating point replay with complex amplitudes and 8 leak corners."""
import json
from itertools import product
from pathlib import Path
import numpy as np
from scipy.optimize import root
from scipy.special import expit

def components(x,given):
    p,z,g=given
    A=g*np.prod(x[:,None]-z,axis=1)
    B=np.prod(x[:,None]-p,axis=1)
    poles=np.roots(np.poly(p)+1j*g*np.poly(z))
    lower=poles.real-1j*abs(poles.imag)
    D=np.hypot(1,g)*np.prod(x[:,None]-lower,axis=1)
    assert max(abs(np.hypot(A,B)/abs(D)-1))<2e-7
    return A/D,B/D


def branches(x,given,sigma,noise,drift):
    # Assign every spectral-factor pole to its noncanceling branch.
    p,z,g=given
    poles=np.roots(np.poly(p)+1j*g*np.poly(z))
    responses=[]
    for sign in (1,-1):
        a=poles.real[sign*poles.imag>0]
        b=abs(poles.imag[sign*poles.imag>0])
        a=a+sign*drift*b
        b=b*(1-sign*drift)
        dx=x[:,None]-a
        phase=sign*(np.arctan(g)+drift+noise*sigma)
        responses.append(np.exp(1j*phase)*np.prod((dx-1j*b)/(dx+1j*b),axis=1))
    u,v=responses
    A=(u-v)/(2j)
    B=(u+v)/2
    return A,B


def build(x,row,noise=None):
    # H,A,B,C
    shape=(len(x),4,4)
    if noise is None:
        a,b=components(x,row["w"])
        c,d=components(x,row["s"])
        for key,t,u in [("w",a,b),("s",c,d)]:
            t0,u0=branches(x,row[key],0,0,0)
            assert max(abs(t0-t))<2e-7 and max(abs(u0-u))<2e-7
    else:
        sigma=.001 if row["v"]<1.53 else .0025
        a,b=branches(x,row["w"],sigma,noise,.0001)
        c,d=branches(x,row["s"],sigma,noise,.0001)
    center=np.zeros(shape,complex)
    center[:,0,3]=center[:,3,0]=1.
    center[:,1,1]=b
    center[:,2,2]=-b
    center[:,1,2]=center[:,2,1]=a
    rotation=np.tile(np.eye(4,dtype=complex),(len(x),1,1))
    rotation[:,2,2]=rotation[:,3,3]=d
    rotation[:,2,3]=c
    rotation[:,3,2]=-c
    S=rotation@center@rotation.transpose(0,2,1)
    assert np.max(abs(S-S.transpose(0,2,1)))<1e-12
    assert np.max(abs(S@S.conj().transpose(0,2,1)-np.eye(4)))<1e-6
    s=abs(c)**2
    w=abs(a)**2
    T=abs(S)**2
    assert np.max(abs(T[:,[0,0,1,1,2],[2,3,2,3,3]].T-
             np.array([s,1-s,(1-s)*w,s*w,s*(1-s)*(1-w)])))<1e-6
    return T


def attenuate(x,row):
    # Real rotation and two separately unitary terminations at each energy.
    A,_=components(x,row["w"])
    B,_=components(x,row["s"])
    s,w=abs(B)**2,abs(A)**2
    r=.99+.01*np.sin(8*x)
    m=np.zeros((len(x),4,4),complex)
    for i,j,u in ((0,3,np.ones_like(s)),(1,2,w)):
        y=np.sqrt(1-r)+1j*np.sqrt(r*np.maximum(0,1-u))
        m[:,i,j]=m[:,j,i]=np.sqrt(r*u)
        m[:,j,j]=y
        m[:,i,i]=-y.conj()
    R=np.tile(np.eye(4),(len(x),1,1))
    R[:,2,2]=R[:,3,3]=np.sqrt(np.maximum(0,1-s))
    R[:,2,3]=np.sqrt(s)
    R[:,3,2]=-np.sqrt(s)
    S=R@m@R.transpose(0,2,1)
    assert np.max(abs(S-S.transpose(0,2,1)))<1e-12
    assert np.max(abs(S@S.conj().transpose(0,2,1)-np.eye(4)))<1e-6
    T=abs(S)**2
    assert np.max(abs(T[:,[0,0,1,1,2],[2,3,2,3,3]].T-
             r*np.array([s,1-s,(1-s)*w,s*w,s*(1-s)*(1-w)])))<1e-6
    return T


def simulate(row,n,model):
    knots=[-110.,110.,0.,2.,-2.,-4.,-8.,-20.,-40.,4.,8.,20.,40.]
    for group in row["root_centers"]:
        for x,y in group:
            knots.extend(x+y*np.array([-4,-2,-1,0,1,2,4]))
    if model=="attenuated":
        knots.extend(np.arange(-70.,70.,1.))
    cuts=np.unique(np.clip(knots,-110,110))
    nodes,weights=np.polynomial.legendre.leggauss(n)
    half=np.diff(cuts)[:,None]/2
    x=(cuts[:-1,None]+half*(nodes+1)).ravel()
    wt=(half*weights).ravel()
    if model=="nominal":
        T=build(x,row)
    elif model=="attenuated":
        T=attenuate(x,row)
    elif model=="phases":
        # Center errors, linewidth errors, static offsets, anticorrelated noise.
        T=(build(x,row,1)+build(x,row,-1))/2
        # An extra 1e-5 fraction of reciprocal, elastic identity reflection.
        T=.99999*T+.00001*np.eye(4)
    else:
        raise ValueError(model)
    v=row["v"]
    y=np.array(row["center"])
    def flow(z,K):
        u,b,c,d=z
        f=expit(np.array([-v,u,c,-v])+x[:,None]*[-.5,b,d,-1.])
        temp=np.array([2.,-1/b,-1/d,1.])
        current=np.sum(T*(f[:,:,None]-f[:,None,:]),axis=2)
        charge=wt@current
        heat=(wt*(x+2*v))@current
        for k,(i,j) in zip(K,[(0,2),(2,1),(1,3)]):
            q=k*(temp[i]-temp[j])
            heat[i]+=q
            heat[j]-=q
        assert max(abs(charge.sum()),abs(heat.sum()))<1e-11
        return np.r_[charge[1:3],heat[1:3],v*charge[0],heat[0]]
    out=[]
    for K in product((0,.05),repeat=3):
        z=root(lambda z:flow(z,K)[:4],y,tol=1e-11).x
        sol=flow(z,K)
        assert np.max(abs(sol[:4]))<1e-11
        assert np.all(abs(z-y)<row["radius"])
        gain=row["gain"]+(.02 if model=="phases" else 0.)
        assert .999*sol[4]-.0001>(1+gain)*.31634672
        assert sol[5]+.0004<1.52092505
        out.append(sol[4:])
    return np.array(out)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Use assertions")
    for row in json.loads(Path(__file__).with_name('inputs.json').read_text()):
        for model in ("nominal","attenuated","phases"):
            lo=simulate(row,20,model)
            hi=simulate(row,36,model)
            change=np.max(abs(lo-hi))
            print(model,"v",row["v"],"power and heat with zero leakage",*hi[0])
            print("corner minima",*hi.min(axis=0),"maxima",*hi.max(axis=0),"grid change",change)
            assert change<1e-8
