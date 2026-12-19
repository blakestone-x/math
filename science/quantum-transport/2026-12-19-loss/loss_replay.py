"""Independent floating-point replay of both stages. Requires NumPy and SciPy."""
import json
from itertools import product
from pathlib import Path
import numpy as np
from scipy.optimize import root
from scipy.special import expit, roots_legendre


def read(name):
    return json.loads(Path(__file__).with_name(name).read_text())


def grid(n):
    knots=np.unique(np.r_[np.arange(-96,97,6),np.arange(-36,37,2),np.arange(-12,12.01,.4)])
    x,w=roots_legendre(n)
    h=np.diff(knots)[:,None]/2
    return (knots[:-1,None]+h*(1+x)).ravel(), (h*w).ravel(),np.repeat(knots[:-1]+h.ravel(),n)


def rot(theta):
    a,b=np.cos(theta),np.sin(theta)
    return np.array([[a,-b],[b,a]])


def response(row,x,errors,noise):
    p,z,g=row["s"]
    roots=np.roots(np.poly(p)+1j*g*np.poly(z))
    a=roots.real+row["rho"]*abs(roots.imag)*errors[:3]
    b=abs(roots.imag)*(1+row["rho"]*errors[3:6])
    f=np.zeros((len(x),2,2),dtype=complex)
    for k,sign in enumerate((1,-1)):
        pick=sign*roots.imag>0
        d=x[:,None]-a[pick]
        phi=sign*(np.arctan(g)+row["phase"]*errors[6]+noise)
        f[:,k,k]=np.exp(1j*phi)*np.prod((d-1j*b[pick])/(d+1j*b[pick]),axis=1)
    left,right=np.pi/4+row["mix"]*errors[7:]
    f=rot(right)[::-1]@f@rot(left).T
    S=np.zeros((len(x),4,4),dtype=complex)
    S[:,2:,:2],S[:,:2,2:]=f,f.transpose(0,2,1)
    assert np.max(abs(S@S.conj().transpose(0,2,1)-np.eye(4)))<2e-13
    return abs(S)**2


first,second=np.array([(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]).T
inc=np.eye(4)[first]-np.eye(4)[second]
leak=np.eye(4)[[1,0,3,2]]
direct=np.eye(4)[[3,2,1,0]]


def solve(row,x,w,T,K):
    E=x+2*row["v"]
    def flows(y,full=False):
        f=expit(np.array([-E/2,y[0]+x*y[1],y[2]+x*y[3],row["v"]-E]))
        currents=T[:,first,second].T*w*(f[first]-f[second])
        n=inc.T@np.sum(currents,axis=1)
        q=inc.T@(currents@E)
        temps=np.array([2,-1/y[1],-1/y[3],1])
        q+=inc.T@(K*(inc@temps))
        return np.r_[row["v"]*n[0],q[0]] if full else np.r_[n[1:3],q[1:3]]
    y=root(flows,row["center"],tol=1e-11).x
    assert max(abs(flows(y)))<1e-10
    assert np.max(abs(y-row["center"])/row["radius"])<1
    return flows(y,True)


def replay(row,trials,n):
    x,w,m=grid(n)
    result=[]
    r0=2*row["norm"]-1
    eps=row["extra"]
    for ix,signs in enumerate(trials):
        # Centered, skewed two-point noise with the allowed RMS per branch.
        P=sum(prob*response(row,x,signs,noise*row["sigma"])
              for prob,noise in ((.1,3.),(.9,-1/3)))
        if ix%2 and row["chi"]==1 and r0<=1-2*eps:
            # Fill two transmission pairs out of the reflected fraction.
            T=r0*P+eps*(direct+leak)
        else:
            # Randomly reflect individual pairs with calibrated transmission.
            # At each energy this is a mixture of partial permutation matchings.
            c=np.arange(4)
            r=r0+(1-r0)*(.5+.5*np.cos(m[:,None,None]+c[:,None]+c))
            T=r*((1-eps)*P+eps*leak)
        # Only off-diagonal entries enter the integrals. Complete by reflection.
        c=np.arange(4)
        T[:,c,c]=0.
        assert np.max(T.sum(axis=1))<1+1e-12 and T.min()>=0.
        T[:,c,c]=1-T.sum(axis=1)
        for a,b,d in product((0,.05),repeat=3):
            gross,heat=solve(row,x,w,T,np.array([0.,a,0.,b,d,0.]))
            out=np.array([.999*gross-.0001,heat+.0004])
            assert out[0]>row["net"] and 0<out[1]<row["heat"]
            result.append(out)
    return np.array(result)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    rows=read("loss.json")
    rng=np.random.default_rng(91173)
    count=0
    for ix,row in enumerate(rows):
        trials=np.vstack((np.zeros(9),rng.choice((-1.,1.),size=(16,9))))
        a,b=(replay(row,trials,n) for n in (12,22))
        dev=np.max(abs(a-b)); count+=len(a)
        print(ix,len(a),'min net',b[:,0].min(),'max heat',b[:,1].max(),'difference',dev,flush=True)
        assert dev<1e-8
    print(count,"equilibria per grid")
    bad=read("adverse.json")
    # Use the perturbed polynomial as the new exact nominal scattering law.
    bad.update(rho=0,phase=0,mix=np.arctan(.005))
    x,w,m=grid(32)
    T=sum(.49*response(bad,x,np.ones(9),sgn*np.arctan(.01))
          for sgn in (1,-1))+.001*(leak+direct)+.018*np.eye(4)
    power,heat=solve(bad,x,w,T,np.array([0.,0.,0.,.05,0.,0.]))
    assert .3161<power<.3163 and 1.473<heat<1.474
    print('adverse gross',power,'heat',heat)
