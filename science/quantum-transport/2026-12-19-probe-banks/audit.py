"""Independent analytical scattering and numerical transport check."""
import numpy as np
from scipy.special import roots_legendre,expit
from scipy.optimize import root
from pathlib import Path
from sys import argv
import json

def nominal(d,x):
    def block(k):
        p,z,g=d[k]
        c,w=np.array(d['roots']['swu'.index(k)],float).T
        delta=np.sqrt(1+g*g)*np.prod(x[:,None]-c+1j*abs(w),axis=1)
        return (g*np.prod(x[:,None]-z,axis=1)/delta,np.prod(x[:,None]-p,axis=1)/delta)
    s,t=block('s')
    a,b=block('w')
    u,w=block('u')
    m=d['m']
    A=slice(1,m+1)
    B=slice(m+1,2*m+1)
    T=np.zeros((len(x),2*m+2,2*m+2),complex)
    T[:,0,-1]=T[:,-1,0]=t
    T[:,0,B]=T[:,B,0]=s[:,None]/np.sqrt(m)
    T[:,-1,A]=T[:,A,-1]=(-s*a)[:,None]/np.sqrt(m)
    T[:,-1,B]=T[:,B,-1]=(s*t*b)[:,None]/np.sqrt(m)
    T[:,-1,-1]=-s*s*b
    def bright(q,r):
        return r[:,None,None]*np.eye(m)+(q-r)[:,None,None]/m
    T[:,A,A]=bright(b,w)
    T[:,B,B]=bright(-t*t*b,-w)
    T[:,A,B]=T[:,B,A]=bright(t*a,u)
    assert abs(np.einsum('ijk,ilk->ijl',T,T.conj())-np.eye(T.shape[-1])).max()<1e-10
    return T

def touch(d,path):
    n=2*d['m']+2
    f=path/(d['name']+f'.s{n}p')
    head,meta,body=f.read_text().split('\n',2)
    assert head[0]=='!' and meta=='# Hz S RI R 50'
    numbers=np.fromstring(body,sep=' ').reshape(-1,1+2*n*n)
    freq=numbers[:,0]
    assert np.all(np.diff(freq)>0)
    tab=(numbers[:,1::2]+1j*numbers[:,2::2]).reshape(-1,n,n)
    target=nominal(d,(freq-5e9)/1e8).conj()
    err=abs(target-tab).max()
    assert err<1e-10
    print('Touchstone',len(freq),'frequencies, max amplitude error',err)

def full(d):
    m=d['m']
    n=2*m+2
    v=d['v']
    bs=[-96,-72,-48,-36,-24,*range(-16,17),24,36,48,72,96]
    for group in d['roots']:
        for c,w in np.asarray(group,float):
            bs.extend(c+abs(w)*np.arange(-6,7))
    bs=np.unique(bs)
    h=np.diff(bs)*.5
    x,w=roots_legendre(36)
    x=(bs[:-1,None]+h[:,None]*(x[None,:]+1)).ravel()
    w=(w[None,:]*h[:,None]).ravel()
    T=np.abs(nominal(d,x))**2
    for i in range(n):
        T[:,i,i]=0
    L=-T
    for i in range(n):
        L[:,i,i]=T[:,i,:].sum(axis=1)
    K=np.zeros((n,n))
    k=d['K']/(2*m*(1-d['suppression']/2))
    for a in range(1,m+1):
        for i,j in [(a,a+m),(a,n-1),(0,a+m)]:
            K[i,i]+=k
            K[j,j]+=k
            K[i,j]-=k
            K[j,i]-=k
    B=np.stack((np.ones_like(x),x),axis=-1)
    center=-np.repeat(np.array(d['center']).reshape(2,2),m,axis=0).ravel()
    weights=np.repeat(np.array(d['radius']).reshape(2,2),m,axis=0).ravel()
    def evalf(y,allout=False):
        z=np.vstack([[-v,-.5],y.reshape(-1,2),[-v,-1]])
        f=expit(B@z.T)
        I=(w[:,None]*np.einsum('tij,tj->ti',L,f)).T@B
        I[:,1]+=K@(-1/z[:,1])
        return I if allout else I[1:-1].ravel()
    Y=np.zeros((4*m,4*m))
    for i in range(m):
        ii=[i*2,i*2+1,(i+m)*2,(i+m)*2+1]
        for j in range(m):
            jj=[j*2,j*2+1,(j+m)*2,(j+m)*2+1]
            Y[np.ix_(ii,jj)]=np.array(d['yc'])+(m*(i==j)-1)*np.array(d['yd'])
    probes=evalf(center)
    I=evalf(center,True)
    direct=np.array([v*I[0,0],2*v*I[0,0]+I[0,1]])
    pred=direct+np.array(d['yo'])@probes.reshape(2,m,2).sum(axis=1).ravel()
    step=1e-5
    J=np.array([(evalf(center+e)-evalf(center-e))/(2*step) for e in np.eye(len(center))*step]).T
    eig=np.linalg.eigvalsh((J+J.T)/2)[0]
    lip=np.max(abs(np.eye(4*m)-Y@J)@weights/weights)
    raw=root(evalf,center,tol=1e-10)
    assert max(abs(raw.fun))<1e-10 and max(abs(raw.x-center)/weights)<1
    G=evalf(raw.x,True)
    assert abs(G.sum(axis=0)).max()<2e-12
    c=1-d['suppression']/2
    p=.999*c*v*G[0,0]-.0001
    q=c*(2*v*G[0,0]+G[0,1])+.0004
    print('unscaled P Q',*pred,'center residual',abs(Y@probes).max())
    print('symmetric min eig',eig,'local lip',lip,'net P total Q',p,q)
    assert lip<.5 and eig>.01
    assert p>{'P':.39250,'W':.38159,'M':.36501}[d['name']] and q<1.52092505

if __name__=='__main__':
    for d in json.loads((Path(argv[1])/'inputs.json').read_text()):
        print(d['name'])
        touch(d,Path(argv[2]))
        full(d)
