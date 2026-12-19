"""Numerical cross-check of return balances. Ideal step main profiles only.

The discontinuous main network is an intentional limiting surrogate. This
script addresses the physical balance equations. It cannot establish the
analytic approximation, winding estimates or the sharp result.
"""
from itertools import combinations
from functools import cache
import numpy as np
from scipy.optimize import root, brentq
from scipy.special import expit

P=1.04
V=brentq(lambda v:v*np.tanh(v/2)-3,2,4)
G=1/(4*np.cosh(V/2)**2)
M0=3*np.pi/(4*np.sqrt(2))
I4=np.eye(4,dtype=complex)
RET=[(0,1),(0,2),(1,2)]
WINDOWS=[(0.,0),(P,1),(-P,2)]
K=np.array([1.,2.,1.])
U=2*V
C=.5
Kstar=9/4*V**3*G


@cache
def leg(n):
    return np.polynomial.legendre.leggauss(n)


def mesh(n,eta,z,b,sgn):
    c=z+b*sgn/np.sqrt(eta)
    knots=[e for p,_ in WINDOWS for e in (p,p+1)]
    # The final outer boundaries are at scaled distance >=1e4/eta.
    knots.extend([-1e4/eta,1e4/eta])
    for a,d in zip(c,b):
        radii=d*2.**np.arange(-1,32)/np.sqrt(eta)
        radii=radii[radii<2e4/eta]
        knots.extend(np.r_[a,a-radii,a+radii])
    knots=np.unique(knots)
    t,w=leg(n)
    h=np.diff(knots)[:,None]/2
    return (knots[:-1,None]+(1+t)*h).ravel(),(w*h).ravel()


def solve(theta,eta,n,report=False):
    r=theta[0]
    q=theta[1:]
    z=np.array([-P,-r/2,P-r])/eta
    b=np.sqrt(abs(q)/(K*M0))
    y,wt=mesh(n,eta,z,b,np.sign(q))
    count=len(y)
    product=np.tile(I4,(count,1,1))
    for (i,j),Z,B,Q in zip(RET,z,b,q):
        x=np.sqrt(eta)*(y-Z)/B-np.sign(Q)
        d=x*x+1j*np.sqrt(2)*x-1
        F=np.tile(I4,(count,1,1))
        F[:,i,i]=(x*x+1j/np.sqrt(2))/d
        F[:,j,j]=(x*x-1j/np.sqrt(2))/d
        F[:,i,j]=1/(np.sqrt(2)*d)
        F[:,j,i]=-F[:,i,j]
        product=product@F
    main=np.tile(I4,(count,1,1))
    for p,i in WINDOWS:
        main[(p<y)&(y<p+1)]=I4[np.array([3 if k==i else i if k==3 else k for k in range(4)])]
    S=product@main@product.transpose(0,2,1)
    if report:
        assert np.max(abs(S-S.transpose(0,2,1)))<1e-13
        assert np.max(abs(S@S.conj().transpose(0,2,1)-I4))<1e-13
    T=abs(S)**2
    t=eta**2
    logits=V+.5*t*y+C*t*np.array([np.zeros_like(y),eta*y+P,2*eta*y+r,y])
    slopes=np.array([0.,eta,2*eta,1.])
    offsets=np.array([0.,P,r,0.])
    charge,first=np.zeros((2,4))
    for i,j in combinations(range(4),2):
        dif=(slopes[j]-slopes[i])*y+offsets[j]-offsets[i]
        a,b=logits[i],logits[j]
        approx=(expit(-a)-expit(-b))/(C*G*t)
        near=(abs(a)<20)&(abs(b)<20)
        approx[near]=np.sinh(C*t*dif[near]/2)/(2*C*G*t*np.cosh(a[near]/2)*np.cosh(b[near]/2))
        current=T[:,i,j]*approx
        charge[i]+=wt@current
        charge[j]-=wt@current
        first[i]+=wt@(y*current)
        first[j]-=wt@(y*current)
    residual=np.r_[charge[1:3],eta*first[1:3]]
    if not report:
        return residual
    assert np.max(abs(residual))<1.e-9
    J,D=-charge[3],-first[3]
    assert abs(J-charge[0])<1.e-9 and abs(D-first[0])<1.e-8
    delta=t*D/(U*J+t*D)
    coefficient=V*C*G*t*t*J/(Kstar*delta**2)
    return np.r_[theta,J,D,coefficient]


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    target=np.array([-P,1/3,2/3,-1/6,1.5,1.,3.])
    for eta in (1e-3,1e-4,1e-5,1e-6):
        values=[]
        for n in (16,28):
            roots=root(lambda x:solve(x,eta,n),target[:4],tol=1e-11)
            values.append(solve(roots.x,eta,n,True))
        change=np.max(abs(values[0]-values[1]))
        assert change<1e-7
        print("eta",eta,"r q1 q2 q3 J D coefficient",values[1],"grid change",change)
    assert np.max(abs(values[1]-target))<.01
