"""Exact local moment and stationarity equations; derivative obtained by envelope theorem."""
import numpy as np
from scipy.optimize import root, least_squares
from scipy.special import expit, spence
from math import pi, log1p,exp
Q0=1.520925068455
P0=.316346711370
# v,a,b,d,e, A,B,C,D,lambda, z,t
initial=np.array([1.51406771,1.19472883,.87075601,1.65638981,.52779851,.23701319,.08795121,1.16290594,-.09217188,.05937004,.18118577,16.835])

def primitive(s,t):
    y=s+t
    r=exp(-abs(y))
    V=-log1p(r)
    W=abs(y)*V+spence(1+r)
    if y<0: V,W=V+y,y*y/2-pi*pi/6-W
    return V,W

def moms(s,b,l,h):
    # moments on [l,h] minus common step x<0. Centered cancellation free, +/-infinity sentinels.
    def at(x):
        if np.isposinf(x):return np.array([0.,0.,0.,0.,0.])
        if np.isneginf(x):return np.array([s/b,(-s*s/2-pi*pi/6)/b**2,-1/b,s/b**2,-(s*s+pi*pi/3)/b**3])
        V,W=primitive(s,b*x)
        F=expit(-s-b*x)
        I=V/b
        J=(W-s*V)/b**2
        return np.array([I-min(0,x),J-min(0,x)**2/2,-F/b,(I-x*F)/b,(2*J-x*x*F)/b])
    return at(h)-at(l)

pairs=[(0,2),(1,3),(0,3),(2,1),(0,1),(2,3)]
def assess(theta,equality=True,details=False):
    v,a,b,d,e,A,B,C,D,L,z,t=theta
    s=np.array([v,a,d,v])
    u=np.array([.5,b,e,1.])
    p=np.array([v*(1-2*L),A,C,0])
    q=np.array([-L,B,D,0])
    val=L*Q0
    j=np.zeros((4,2))
    grad=np.zeros((4,2))
    intervals=[]
    for k,(i,l) in enumerate(pairs[:4]):
        if k==2:ranges=[(z,t)]
        else:
            lo,hi=sorted([-(s[i]-s[l])/(u[i]-u[l]),-(p[i]-p[l])/(q[i]-q[l])])
            if k==3: ranges=[(lo,hi)]
            else: ranges=[(-np.inf,lo),(hi,z),(t,np.inf)]
        intervals.append(ranges)
        for left,right in ranges:
            first=moms(s[i],u[i],left,right)
            second=moms(s[l],u[l],left,right)
            curr=first[:2]-second[:2]
            j[i]+=curr
            j[l]-=curr
            diff=np.array([p[i]-p[l],q[i]-q[l]])
            grad[i]-=np.array([first[2:4]@diff,first[3:]@diff])
            grad[l]+=np.array([second[2:4]@diff,second[3:]@diff])
            val+=diff@curr
    def score(x):
        F=expit(-s-u*x)
        G=p+q*x
        T=np.array([(F[i]-F[l])*(G[i]-G[l]) for i,l in pairs])
        return T
    rows=[]
    for x in [z,t]:
        T=score(x)
        rows.append((T[0]+T[1]-T[2])/max(abs(T[2]),1e-5))
    stategrad=np.r_[grad[0,0]+grad[3,0]+j[0,0]*(1-2*L),grad[1:3].ravel()]
    Q=j[0,0]*2*v+j[0,1]
    P=v*j[0,0]
    if details:
        print('vars',theta)
        print('intervals',intervals)
        print('P Q dual gain',P,Q,val,P/P0-1)
        print('grad',stategrad,'constraints',j[1:3],Q-Q0,'switch',rows)
    return np.r_[stategrad, j[1:3].ravel(), Q-Q0 if equality else L,rows]

if __name__=='__main__':
    np.set_printoptions(precision=12)
    assess(initial,details=True)
    r=root(assess,initial,tol=1e-11)
    print(r.success,r.message)
    assess(r.x,details=True)
    np.savetxt('stationary.txt',r.x)
