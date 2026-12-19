"""Optional numerical discovery only. No part of the proof imports this file."""
import numpy as np
from scipy.special import expit
from scipy.optimize import root, minimize
from functools import lru_cache
import json
from pathlib import Path
# H,A,B,C
ii,jj=np.array([(0,2),(0,3),(1,2),(1,3),(2,3)]).T
inc=(np.eye(4)[ii]-np.eye(4)[jj]).T
therm=((0,2),(2,1),(1,3))
start=np.array([1.225,.87,1.695,.528])


def grid(n=20):
    pivots=np.unique(np.r_[-100,-60,-40,-30,-20,-16,-12,-9,-7,-5,-3,-2,-1,-.5,-.2, np.arange(-.1,.51,.025),np.arange(.6,1.21,.1),np.arange(1.24,1.81,.05),np.arange(2,4.2,.25),np.arange(4.25,6.51,.125),7,8,9,10,12,15,18,22,30,40,60,100])
    x,w=np.polynomial.legendre.leggauss(n)
    h=np.diff(pivots)[:,None]/2
    return (pivots[:-1,None]+h*(1+x)).ravel(),(h*w).ravel()

def evaluate(x,wt,v,T,leaks=np.full(3,.025), nstate=start):
    H=expit(-v-.5*x)
    C=expit(-v-x)
    def fun(u,final=False):
        A=expit(-u[0]-u[1]*x)
        B=expit(-u[2]-u[3]*x)
        f=np.array([H,A,B,C])
        df=f[ii]-f[jj]
        flow=inc@(T*df)
        n=flow@wt
        q=flow@(wt*x)
        temp=[2,1/u[1],1/u[3],1]
        for (i,j),k in zip(therm,leaks):
            q[i]+=k*(temp[i]-temp[j])
            q[j]-=k*(temp[i]-temp[j])
        probe=np.array([n[1],q[1],n[2],q[2]])
        return (v*n[0],q[0]+2*v*n[0],probe,f) if final else probe
    res=root(fun,nstate,tol=1e-10)
    return (*fun(res.x,True),res.x)

# Represent rational gate by real roots and their (signed) ratio
def vec(ns,nw):
    a=np.geomspace(.11,9.5,ns)
    b=np.geomspace(.1,10,int(nw*.65+.01))
    c=nw-len(b)
    return np.r_[1.56,.17-a,.17+a,0.,.17-b,np.linspace(1.7,4.8,c),
               np.linspace(.45,1.25,int(nw*.55+.01)),np.geomspace(5.8,15,nw-int(nw*.55+.01)),0.]

def decode(y):
    half=(len(y)-1)//2
    return (y[:half],y[half:-1],np.exp(y[-1]))

def data(y,ns):
    return (y[0],decode(y[1:2*ns+2]),decode(y[2*ns+2:]))

def rat(x,y):
    p,z,g=decode(y)
    dp=x[:,None]-p
    dz=x[:,None]-z
    a=np.prod(dz,axis=1)*g
    b=np.prod(dp,axis=1)
    w=a*a/(a*a+b*b)
    jac=np.c_[1/np.where(dp==0,1,dp),-1/np.where(dz==0,1,dz),np.ones(len(x))]*(2*w*(1-w))[:,None]
    return w,jac

def run(x,wt,y,ns,leak=.025,atten=.99,ks=None):
    v=y[0]
    s,js=rat(x,y[1:2*ns+2])
    w,jw=rat(x,y[2*ns+2:])
    T=atten*np.array([s,1-s,(1-s)*w,s*w,s*(1-s)*(1-w)])
    ts=atten*np.array([np.ones_like(s),-np.ones_like(s),-w,w,(1-2*s)*(1-w)])
    tw=atten*np.array([np.zeros_like(s),np.zeros_like(s),1-s,s,-s*(1-s)])
    if ks is None:ks=[leak]*3
    p,q,fg,f,u=evaluate(x,wt,v,T,ks)
    assert max(abs(fg))<1e-6
    # Current moments for each source h,a,b. derivatives w.r.t. probe logits (a,b,..) and v
    weights=np.array([wt,x*wt])
    U=f*(1-f)
    df=f[ii]-f[jj]
    deriv=np.zeros((6,5))
    for k,i in enumerate((1,2,0,3)):
        W=-inc@((inc[i]*T.T).T*U[i])
        ids=[2*k,2*k+1] if k<2 else [4]
        for h in range(3):
            D=(weights*W[h])@np.stack([np.ones(len(x)),x]).T
            deriv[2*h:2*h+2,ids]+=D[:,:len(ids)]
    for (i,j),k in zip(therm,ks):
        for a,sign in ((i,1),(j,-1)):
            if a in (1,2):
                dt=-1/u[2*a-1]**2
                if i<3: deriv[2*i+1,2*a-1]+=sign*k*dt
                if j<3: deriv[2*j+1,2*a-1]-=sign*k*dt
    M=np.array([[v,0],[2*v,1]])
    gx=-M@deriv[:2,:4]@np.linalg.inv(deriv[2:,:4])
    C=np.c_[M,gx]
    grad=np.zeros((2,len(y)))
    grad[:,0]=C@deriv[:,4]+np.array([p/v,2*p/v])
    for k,d in enumerate(C):
        coeff=d.reshape(3,2).T@inc[:3]
        D=(coeff[0,:,None]+coeff[1,:,None]*x)*df*wt
        grad[k,1:2*ns+2]=(D*ts).sum(axis=0)@js
        grad[k,2*ns+2:]=(D*tw).sum(axis=0)@jw
    return p,q,grad,u

def fit(ns,nw,startvec=None,maxiter=500,verbose=True,target=1.4895):
    x,wt=grid(8)
    if startvec is None:startvec=vec(ns,nw)
    def unpack(y):
        scale=np.maximum(abs(startvec),.5)
        return y*scale,scale
    @lru_cache(None)
    def obj(y):
        yt,scale=unpack(np.array(y))
        p,q,g,u = run(x,wt,yt,ns)
        return p,q,g*scale,u
    z=startvec/unpack(startvec)[1]
    limits=[(1.34/startvec[0],1.74/startvec[0])]+[(-2,2)]*(2*ns)+[(-7,7)]+[(-2,2)]*(2*nw)+[(-7,7)]
    if (ns,nw)==(4,6):
        limits=[(None,None)]*len(z)
    r=minimize(lambda y:-100*obj(tuple(y))[0],z,jac=lambda y:-100*obj(tuple(y))[2][0],
            bounds=limits,
            method='SLSQP',constraints=[dict(type='ineq',fun=lambda y:target-obj(tuple(y))[1],jac=lambda y:-obj(tuple(y))[2][1])],
            options={'ftol':1e-11,'maxiter':maxiter})
    o=unpack(r.x)[0]
    if verbose:
        print('degree',ns,nw,'nominal P,Q',obj(tuple(r.x))[:2],r.message,r.nit,flush=True)
    return o

def canonical(s,w):
    p,z,g=s
    a,b,h=w
    return np.r_[np.sort(p),np.sort(z),g,np.sort(a),np.sort(b),h]

if __name__=="__main__":
    rows=json.loads(Path(__file__).with_name("inputs.json").read_text())
    for row in rows:
        ns,nw=len(row["s"][0]),len(row["w"][0])
        y=fit(ns,nw)
        v,s,w=data(y,ns)
        selected=canonical(row["s"],row["w"])
        trial=canonical(s,w)
        print("max difference vs saved roots and gains",max(abs(selected-trial)))
        print("saved bias shift",row["v"]-v)
