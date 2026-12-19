"""Exploratory arbitrary-temperature free-contact optimizer."""
import numpy as np
from scipy.special import expit,roots_legendre,lambertw
from scipy.optimize import root,brentq
nodes,weights=roots_legendre(48)
def gauss(l,r):
    return (l+r+(r-l)*nodes)/2, (r-l)*weights/2

def rule(k):
    return [np.concatenate(q) for q in zip(*(gauss(l,r) for l,r in zip(k,k[1:])))]

def F(x):return expit(-x)
def cold(x,u):
    z=lambertw(np.exp(-1-u)).real
    return z,-z/(1+z),1+u+z

def probe(x,u):
    x,u=np.broadcast_arrays(x,u)
    w=u-x
    a=F(x)
    l=np.where(w>=0,np.log1p(abs(w)),np.maximum(w,w+1-np.exp(np.minimum(w,0))))
    l=np.where(u<-0.2*x-5,-.8*x,l)
    l=np.where(u<-x+1,-x+1,l)
    for _ in range(35):
        e=np.exp(l)
        v=((l-w)+(1-a)*np.expm1(l)-a*np.expm1(-l))/(1+(1-a)*e+a/e)
        l=l-v
        if np.max(abs(v))<2e-13:
            break
    else:
        print("Failed",max(abs(v)),np.min(x),np.max(x),np.min(w),np.max(w))
        raise RuntimeError
    j=a-F(x+l)
    return (w-l)*j,j,x+l

def contact(X,T,a,d):
    sign=np.where(X>=0,1,-1)
    x=X*sign
    u=a*x+sign*d
    if T==0:
        H,j,z=cold(x,u)
    else:
        if np.max(x)<=300*T:
            H,j,z=probe(x/T,u)
        else:
            k=x<=300*T
            H,j,z=cold(x,u)
            if np.any(k):H[k],j[k],z[k]=probe(x[k]/T,u[k])
    j=j*sign
    return np.array([H,j,X*j,sign*z*j])

def full(T,a,d):
    rules=[0,1,2,4,8,16,32,64,120]
    X,W=rule(np.unique(np.r_[rules,np.array(rules)*T]))
    return (contact(X,T,a,d)+contact(-X,T,a,d))@W

def evalv(r,params,info=False):
    # physical normalized T_H=1, T_C=r, a=1+A*Delta. d,e scaled Delta. Voltage V=v*Delta.
    delta=1-r
    v,A,D,E=params
    V=delta*v
    a=1+A*delta
    d,e=D*delta,E*delta
    b=a*V+d-e
    H=full(1,a,d)
    C=full(r,a,e)
    def red(u):
        x=v+u
        Y=x-V
        z=Y/r if r else np.inf
        h=contact(x,1,a,d)
        c=contact(Y,r,a,e)
        return b*(F(x)-F(z))-h[0]-c[0]
    q=np.unique(np.r_[0,np.geomspace(1e-9,12,81),np.arange(0,20,.05),np.arange(20,100,1),np.geomspace(1e-8,15,50)*r])
    R=red(q)
    trans=np.flatnonzero(np.signbit(R[:-1])!=np.signbit(R[1:]))
    bds=[0]+[brentq(red,q[i],q[i+1]) for i in trans]+[100]
    jp=dh=pv=0
    bands=[]
    for l,h in zip(bds,bds[1:]):
        if red((l+h)/2)<0:continue
        bands.append((l,h))
        cuts=np.unique(np.r_[np.linspace(l,h,max(2,1+int((h-l)/5))),np.clip(np.r_[r,2*r,5*r,10*r,20*r,50*r],l,h)])
        u,w=rule(cuts)
        x=v+u
        Y=x-V
        z=Y/r if r else np.inf
        j=F(x)-F(z)
        jp+=j@w
        dh+=(x*j)@w
        H-=contact(x,1,a,d)@w
        C-=contact(Y,r,a,e)@w
        def rate(u):
            x=v+u
            y=x-V
            if y==0 and r==0:return b*F(x)-contact(x,1,a,d)[0]
            return b*F(y/r if r else np.inf)+contact(y,r,a,e)[0]
        pv+=rate(h)-rate(l)
    p=(H[0]+C[0]+b*jp)*V/b
    ih=H[1]+jp
    ic=C[1]-jp
    qh=H[2]+dh
    qc=C[2]-dh+V*jp
    grad=np.array([pv+a*jp+(d-e)*p/V**2,qh+qc-p,ih-p/V,ic+p/V])/delta
    if info:return dict(p=p/delta**2,q=qh/delta,v=v,A=A,D=D,E=E,a=a,d=d,e=e,b=b,jp=jp/delta,grad=grad,bands=bands,Rmax=max(R)/delta**2)
    return grad

def stationarity(data):
    r,a=data[:2]
    q=full(1,a,0)+full(r,a,0)
    if not 0<r<1:
        raise ValueError("temperatures")
    fixed=evalv(r,data[2:],True)
    return np.r_[q[-1],fixed['p']-q[0]/a/(1-r)**2,fixed['grad']]

def solve():
    sol=root(stationarity,[.105,1.6,1.57480531,.37043697,.38022179,-1.2579221],tol=1e-11)
    assert sol.success and max(abs(stationarity(sol.x)))<1.e-10
    r,a=sol.x[:2]
    data=evalv(r,sol.x[2:],True)
    print('Exploratory stationary crossing (uncertified)')
    print('r %.12f  v %.12f  normalized power %.12f'%(r,data['v'],data['p']))
    print('r, normalized finite stationary power, escaping power, v, direct endpoints minus v')
    for ratios in [[.1,.05,.025,.01,.001],[.11,.15,.2,.25,.3,.4,.5,.6,.7,.8,.9,.95,.99]]:
        seed=sol.x[2:]
        for r in ratios:
            x=root(lambda s:evalv(r,s),seed,tol=1e-10)
            assert max(abs(evalv(r,x.x)))<1.e-8
            seed=x.x
            data=evalv(r,x.x,True)
            def full_profile(a):
                return full(1,a,0)+full(r,a,0)
            a=brentq(lambda a:full_profile(a)[-1],1,min(2,1/r))
            pinf=full_profile(a)[0]/a/(1-r)**2
            print('%.3f  %.9f  %.9f  %.7f  '%(r,data['p'],pinf,data['v']),data['bands'])

if __name__=='__main__':solve()
