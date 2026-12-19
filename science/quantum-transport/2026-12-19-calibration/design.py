"""Nine-frequency calibration of a degree-two through amplitude."""
from itertools import combinations
import numpy as np

# Frozen in PLAN.md.
GRID=(.25,.5,.75,1,1.25,1.5,2,3,5,8,12,20,35,60,100)
ABS,REL=5e-10,1e-3
LIMIT=np.array([5e-8,4e-4])
SEED=20261219
TRIALS=10000

def freq(positive):
    return np.array([-x for x in reversed(positive)]+[0,*positive],float)

def through(x,shift=0,scale=1,e=0,p=0):
    a,b=np.sqrt(2/3),np.sqrt(1/3)
    z=(x-shift)/scale
    D=((z-a)**2+(b+e)**2)*((z+a)**2+(b-e)**2)
    W=4*(e*z+a*b)**2/D
    return p+(1-2*p)*W

def screen(x,observed,full=False,absolute_bound=ABS):
    """Return nominal [p,q] and componentwise enclosing radii.
    The proof uses exact linear algebra. This implementation uses binary64.
    """
    observed=np.atleast_2d(observed)
    n=observed.shape[0]
    X=x[:,None]**np.arange(5)
    X/=((1+x*x)**2)[:,None]
    # Normalize all equations by (1+x^2)^2.
    M=np.empty((n,9,9))
    M[:,:,:5]=X
    M[:,:,5:]=-observed[:,:,None]*X[:,:4]
    inv=np.linalg.inv(M)
    fit=(inv@(observed*X[:,4])[:,:,None])[:,:,0]
    E=(absolute_bound+REL*np.abs(observed))/(1-REL)
    A=np.abs(inv)*E[:,None,:]
    B=A@np.abs(X[:,:4])
    F0=np.abs(fit[:,5:]@X[:,:4].T+X[:,4])
    s=(A@F0[:,:,None])[:,:,0]
    # A positive supersolution witnesses the enclosure and gives strict contraction.
    r=np.linalg.solve(np.eye(4)-B[:,5:,:],s[:,5:,None])[:,:,0]
    r*=1.00001
    out=s+(B@r[:,:,None])[:,:,0]
    good=np.all((r>0)&(out[:,5:]<r),axis=1)
    out[~good]=np.inf
    if full:
        return fit,out*1.0005,inv/((1+x*x)**2)[None,None,:]
    return fit[:,[4,2]],out[:,[4,2]]

def optimize():
    opts=[]
    for positive in combinations(GRID,4):
        x=freq(positive)
        z,r=screen(x,through(x))
        opts.append((float((r/LIMIT).max()),positive,*r[0]))
    return sorted(opts)

if __name__=='__main__':
    opts=optimize()
    for row in opts[:10]:
        print(row)
    for p in ((1,2,3,4),(25,50,75,100)):
        x=freq(p)
        print(p,screen(x,through(x)))
