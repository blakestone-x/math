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
start=np.array([1.225,.87,1.695,.528])


def grid(n=20):
    pivots=np.unique(np.r_[-100,-60,-40,-30,-20,-16,-12,-9,-7,-5,-3,-2,-1,-.5,-.2, np.arange(-.1,.51,.025),np.arange(.6,1.21,.1),np.arange(1.24,1.81,.05),np.arange(2,4.2,.25),np.arange(4.25,6.51,.125),7,8,9,10,12,15,18,22,30,40,60,100])
    x,w=np.polynomial.legendre.leggauss(n)
    h=np.diff(pivots)[:,None]/2
    return (pivots[:-1,None]+h*(1+x)).ravel(),(h*w).ravel()

def evaluate(x,wt,v,T,nstate=start):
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
        probe=np.array([n[1],q[1],n[2],q[2]])
        return (v*n[0],q[0]+2*v*n[0],probe,f) if final else probe
    res=root(fun,nstate,tol=1e-10)
    return (*fun(res.x,True),res.x)

def decode(y):
    half=(len(y)-1)//2
    return (y[:half],y[half:-1],np.exp(y[-1]))

def rat(x,y):
    p,z,g=decode(y)
    dp=x[:,None]-p
    dz=x[:,None]-z
    a=np.prod(dz,axis=1)*g
    b=np.prod(dp,axis=1)
    w=a*a/(a*a+b*b)
    jac=np.c_[1/np.where(dp==0,1,dp),-1/np.where(dz==0,1,dz),np.ones(len(x))]*(2*w*(1-w))[:,None]
    return w,jac

Q0=1.5209250684554343
P0=.316346711370
def run(x,wt,y,ns,nw,m):
    v=y[0]; i1=2*ns+2; i2=i1+2*nw+1
    s,js=rat(x,y[1:i1])
    w,jw=rat(x,y[i1:i2])
    u,ju=rat(x,y[i2:])
    T=np.array([s,1-s,(1-s)*w+(m-1)*u,s*w,s*(1-s)*(1-w)])
    ts=np.array([np.ones_like(s),-np.ones_like(s),-w,w,(1-2*s)*(1-w)])
    tw=np.array([np.zeros_like(s),np.zeros_like(s),1-s,s,-s*(1-s)])
    p,q,fg,f,r=evaluate(x,wt,v,T)
    assert max(abs(fg))<1e-6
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
    M=np.array([[v,0],[2*v,1]])
    gx=-M@deriv[:2,:4]@np.linalg.inv(deriv[2:,:4])
    C=np.c_[M,gx]
    grad=np.zeros((2,len(y)))
    grad[:,0]=C@deriv[:,4]+np.array([p/v,2*p/v])
    for k,d in enumerate(C):
        coeff=d.reshape(3,2).T@inc[:3]
        D=(coeff[0,:,None]+coeff[1,:,None]*x)*df*wt
        grad[k,1:i1]=(D*ts).sum(axis=0)@js
        grad[k,i1:i2]=(D*tw).sum(axis=0)@jw
        grad[k,i2:]=(m-1)*D[2]@ju
    return p,q,grad,r

def fit(ns,nw,m,startvec,maxiter=200,gridpts=7):
    x,wt=grid(gridpts)
    def unpack(y):
        scale=np.minimum(np.maximum(abs(startvec-.24),.04),3)
        scale[0]=.4
        return startvec+y*scale,scale
    @lru_cache(None)
    def obj(y):
        yt,scale=unpack(np.array(y))
        p,q,g,u = run(x,wt,yt,ns,nw,m)
        return p,q,g*scale,u
    z=startvec*0
    r=minimize(lambda y:-100*obj(tuple(y))[0],z,jac=lambda y:-100*obj(tuple(y))[2][0],
            bounds=[(-4,4)]*len(z),
            method='SLSQP',constraints=[dict(type='eq',fun=lambda y:Q0-obj(tuple(y))[1],jac=lambda y:-obj(tuple(y))[2][1])],
            options={'ftol':1e-10,'maxiter':maxiter})
    o=unpack(r.x)[0]
    p,q,_,u=run(*grid(28),o,ns,nw,m)
    print('probes',2*m,'degrees',ns,nw,(len(o)-4)//2-ns-nw,'raw gain %',round(100*(p/P0-1),6),'heat residual',f'{q-Q0:.2e}','converged',r.success,'iterations',r.nit)
    return o

def vec(d):
    return np.r_[d[0],d[1],np.log(d[2])]

def base(d,m,nu):
    c=2.87; r=1.45*(2/m)**.25
    if nu==2:u=[[c-.55*r,c+.55*r],[-3.,12],.015*r**2]
    if nu==3:u=[[c-.72*r,c+.72*r,c],[-3.,12,-.1],.004*r**3]
    if nu==4:u=[[c-.88*r,c+.88*r,c-.28*r,c+.28*r],[-4.,.8,5.9,11],.002*r**4]
    ns,nw=len(d['s'][0]),len(d['w'][0])
    return ns,nw,m,np.r_[1.51+.05*(m-1),vec(d['s']),vec(d['w']),vec(u)]

SEEDS=[{'s': [[-0.417, -2.684, -7.249], [0.889, 2.381, 5.495], 4.231], 'w': [[-1.266, 2.661], [0.714, 7.448], 1.522]}, {'s': [[-0.048, -1.168, -3.655, -8.538], [0.457, 1.325, 3.003, 6.655], 4.288], 'w': [[-0.179, -4.32, 2.251, 3.745], [0.413, 0.856, 6.149, 9.687], 1.447]}, {'s': [[0.161, 0.074, -0.233, -1.057, -2.729, -5.64, -11.212], [0.198, 0.275, 0.523, 1.219, 2.407, 4.463, 9.12], 4.812], 'w': [[0.157, 0.06, -0.39, -2.635, -7.579, -19.66, 1.663, 2.607, 3.906, 4.776], [0.195, 0.263, 0.448, 0.783, 1.144, 5.566, 6.969, 11.551, 17.226, 21.058], 0.677]}, {'s': [[0.168, 0.129, -0.014, -0.427, -1.386, -3.165, -6.205, -11.982], [0.186, 0.223, 0.345, 0.674, 1.498, 2.765, 4.919, 9.685], 5.078], 'w': [[0.167, 0.124, -0.051, -0.697, -3.969, -7.805, -17.172, 1.557, 2.195, 3.318, 4.335, 4.917], [0.185, 0.22, 0.326, 0.557, 0.901, 1.207, 5.425, 6.365, 16.964, 17.388, 16.075, 11.745], 0.228]}]

if __name__=='__main__':
    rows=json.loads(Path(__file__).with_name("banks.json").read_text())
    for row in rows:
        ns,nw,nu=[len(row[k][0]) for k in 'swu']
        m=row['m']
        d=next(t for t in SEEDS if len(t['s'][0])==ns)
        if nw==3:
            d=dict(s=d['s'],w=[[-.12,-3.,2.8],[.5,1,5.4],.8])
        o=fit(*base(d,m,nu),maxiter=115 if nw==3 else 200)
        t=1
        test=[]
        for k,n in zip('swu',(ns,nw,nu)):
            p,z,g=decode(o[t:t+2*n+1])
            test.extend(np.r_[p,z,g]-np.r_[row[k][0],row[k][1],row[k][2]])
            t+=2*n+1
        print('  Maximum raw gate parameter difference from rounded input',f'{max(abs(np.array(test))):.2e}')
