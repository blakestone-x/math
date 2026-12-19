"""Floating-point exploration only. See search.md and compile gate.cpp first."""
import numpy as np
from scipy.special import expit
from numpy.polynomial.legendre import leggauss
from scipy.optimize import minimize
v, a, b, d, e, A, B, C, D, l = np.array([1.53381584761283829294686381363365635,1.22823677310348465123702364573425108,0.874634850826520872361275805471056562,1.68316109271504054910735676823830402,0.52897523684861594553487667642643302,0.189255588911337245900500826989452137,0.0729598258851200569235068210591487588,1.14533094199933850555881273480434166,-0.102047576452659021420910502034952513,0.0671276746049112917279944453434318526])
state=np.array([v,a,b,d,e])
r, k = np.array([v, a, d, v]), np.array([.5, b, e, 1.])
p, s = np.array([v*(1-2*l), A, C, 0]), np.array([-l, B, D, 0.])
order = 'BCHA HCBA BCHA BAHC BCHA BHCA CHBA CABH CBAH CABH ACBH ACHB BCHA'.split()
mut = np.array([['HABC'.index(j) for j in word] for word in order])
pairs = [np.flatnonzero(i != j) for i, j in zip(mut[:-1], mut[1:])]
from itertools import combinations
cuts = np.sort([(x[j]-x[i])/(y[i]-y[j]) for x, y in [(r, k), (p, s)] for i, j in combinations(range(4), 2)])
target = 1.520925068455434282
Pstar = .374284244561180441
precip=.3703807740615309427
def grid(n=12,edges=None):
    if edges is None:
        edges=np.array([-90,-48,-28,-16,-9,-5,-3,-1,-.45,-.2,0,.2,.45,.8,1.4,2.2,3.5,6,9,14,24,40,60,85])
    edges=np.unique(edges)
    x,w=leggauss(n)
    return (edges[:-1,None]+.5*np.diff(edges)[:,None]*(x+1)).ravel(),(.5*w*np.diff(edges)[:,None]).ravel()

import os,ctypes,sys
from pathlib import Path
lib=ctypes.CDLL(os.environ.get('DIRECTIONAL_GATE',str(Path(__file__).resolve().parent/'gate.so')))
for fn,n in [(lib.forward,10),(lib.backward,13)]:
    fn.argtypes=[ctypes.c_int,ctypes.c_int]+[ctypes.c_void_p]*(n-2)
    fn.restype=None
def ptr(*arr):
    assert all(z.flags.c_contiguous and z.dtype in [np.float64,np.complex128] for z in arr)
    return [z.ctypes.data for z in arr]
def anti(h):
    return (h-h.conj().T)*.5
def raw(z):
    return np.ascontiguousarray(z).view(float).ravel()
def initgates(config,mixing='A',base_order=0):
    # Each entry is a row pair then a signed real-rational pair (X,Y).
    bg=np.eye(4,dtype=complex)[mut[base_order]]
    centers=[];widths=[];U=[]
    for i,j,X,Y in config:
        t=np.atleast_1d(np.poly1d(X)+1j*np.poly1d(Y))
        z=np.roots(t)
        angle=np.angle(t[0])
        C=np.eye(4,dtype=complex)
        C[np.ix_([i,j],[i,j])]=np.array([[np.cos(angle),np.sin(angle)],[-np.sin(angle),np.cos(angle)]])
        bg=C@bg
        U=[C@u for u in U]
        for q in z:
           u=np.zeros(4,dtype=complex);u[i]=2**-.5;u[j]=2**-.5*(1j if q.imag>0 else -1j)
           U.append(u);centers.append(q.real);widths.append(abs(q.imag))
    return np.asarray(centers),np.asarray(widths),np.array(U),bg

def switch(i,j,cut,n,z=.2,Z=8):
    al=np.geomspace(z,Z,n)
    return i,j,np.poly(cut+al),np.poly(cut-al)
def bump(i,j,center,n,half):
    return i,j,np.poly(center+half*.83*np.cos((np.arange(n)+.5)*np.pi/n)),np.array([half**n*.6**(n-1)])
def seed(ns=(6,5,5,4)):
    return initgates([switch(1,2,0.,ns[0],.1,9),switch(0,2,.29,ns[1],.3,8),switch(1,3,.8,ns[2],.28,8),bump(1,2,3.35,ns[3],2.08)])
def matrix(U):
    return np.eye(4,dtype=complex)[mut[0]]
def states(x,w,T,y,grad=False):
    v,a,b,d,e=y
    R=np.array([v,a,d,v]); K=np.array([.5,b,e,1.])
    z=R+x[:,None]*K
    f=expit(-z)
    f0=np.where(x[:,None]>=-2*v,f,-expit(z))
    T0=np.eye(4)-T
    J=np.einsum('nij,nj->ni',T0,f0)
    W=np.column_stack([w,w*x])
    j=J.T@W
    mom=np.array([*j[1],*j[2],j[0,1]+2*v*j[0,0]-target,v*j[0,0]])
    if grad:
        Z=np.zeros((len(x),4,5))
        Z[:,0,0]=Z[:,3,0]=Z[:,1,1]=Z[:,2,3]=1
        Z[:,1,2]=Z[:,2,4]=x
        df=Z*(-f*expit(z))[:,:,None]
        J0=np.einsum('nij,njk->nik',T0,df)
        jj=np.einsum('nik,nl->ilk',J0,W)
        d=np.vstack([jj[1],jj[2],jj[0,1]+2*v*jj[0,0],v*jj[0,0]])
        d[4,0]+=2*j[0,0];d[5,0]+=j[0,0]
        return mom,d,f0
    return mom

class Engine:
    def __init__(self,initial,gridn=10,edges=None,metric=.22):
        self.X,self.W=grid(gridn,edges)
        self.aa0,self.bb0,self.U0,self.bg=initial
        n,d=self.n,self.d=len(self.X),len(self.aa0)
        self.M=np.empty((n,d+1,4,4),complex)
        self.yy=np.empty((n,d,4),complex)
        self.T=np.empty((n,4,4))
        self.z0=np.zeros(10*d+32)
        self.metric=metric
        self.rel=np.maximum(.05,self.bb0)
        self.best=-1.;self.y=state.copy();self.it=0
    def unpack(self,z):
        d=self.d
        aa=self.aa0+self.rel*z[:d]
        bb=self.bb0*np.exp(z[d:2*d])
        u=self.U0+self.metric*z[2*d:10*d].view(complex).reshape(d,4)
        self.norm=np.linalg.norm(u,axis=1)[:,None]
        U=u/self.norm
        K=anti(self.metric*z[10*d:].view(complex).reshape(4,4))
        self.iK=np.linalg.inv(np.eye(4)-K)
        bg=(2*self.iK-np.eye(4))@self.bg
        return aa,bb,U,bg
    def forward(self,z):
        self.aa,self.bb,self.U,self.BG=self.unpack(z)
        lib.forward(self.n,self.d,*ptr(self.X,self.aa,self.bb,self.U,self.BG,self.M,self.yy,self.T))
        return self.T
    def backward(self,dT):
        d=self.d
        da=np.zeros(d);db=da.copy();du=np.zeros((d,4),complex);dm=np.zeros((4,4),complex)
        lib.backward(self.n,d,*ptr(self.X,self.aa,self.bb,self.U,self.M,self.yy,np.ascontiguousarray(dT),da,db,du,dm))
        u=self.U
        du=self.metric*(du-u*np.sum(du.conj()*u,axis=1).real[:,None])/self.norm
        dm=2*self.metric*anti(self.iK.conj().T@dm@self.bg.conj().T@self.iK.conj().T)
        return np.r_[da*self.rel,db*self.bb,raw(du),raw(dm)]
    def priced(self,z,y=state,price=np.array([A,B,C,D,-l])):
        v=y[0];X=self.X;W=self.W
        self.forward(z)
        mom,gy,f=states(X,W,self.T,y,True)
        return mom,gy,f,self.adjoint(y,price,f)
    def adjoint(self,y,price,f):
        v=y[0];X=self.X;W=self.W
        A,B,C,D,eta=price
        p=np.column_stack([v+eta*(2*v+X),A+B*X,C+D*X,np.zeros(len(X))])
        return self.backward(-W[:,None,None]*p[:,:,None]*f[:,None,:])
    def solved(self,z,start=state):
        T=self.forward(z)
        y=start.copy()
        for k in range(10):
            mom,J,f=states(self.X,self.W,T,y,True)
            if np.linalg.norm(mom[:5],ord=np.inf)<2e-12:break
            y-=np.linalg.solve(J[:5],mom[:5])
        return mom,J,f,y
    def dual(self,z):
        price=np.array([A,B,C,D,-l])
        mom,gy,f,g=self.priced(z,price=price)
        val=mom[5]+mom[:5]@price
        self.it+=1
        return -val,-g
    def obj(self,z):
        try:
            mom,J,f,y=self.solved(z)
            price=-np.linalg.solve(J[:5].T,J[5])
        except np.linalg.LinAlgError:
            return 10.+z@z,2*z
        g=self.adjoint(y,price,f)
        self.it+=1
        if not np.isfinite(y).all() or max(abs(mom[:5]))>1e-8 or min(y[2],y[4])<.1:
            return 10.+z@z,2*z
        if mom[5]>self.best:
            self.best=mom[5];self.y=y.copy();self.zbest=z.copy()
        return -mom[5],-g

def run(initial,maxit=500,n=10,verbose=True,dualit=150):
    E=Engine(initial,n)
    if verbose:print('init',E.d,E.priced(E.z0)[0],-E.dual(E.z0)[0],flush=True)
    z=E.z0
    if dualit>0:
        s=minimize(E.dual,z,method='L-BFGS-B',jac=True,options={'maxiter':dualit,'ftol':1e-14,'gtol':1e-9,'maxcor':30})
        z=s.x
        if verbose:print('dual',-s.fun,E.solved(z)[0::3],flush=True)
        initial=E.unpack(z)
    E=Engine(initial,n)
    s=minimize(E.obj,E.z0,method='L-BFGS-B',jac=True,options={'maxiter':maxit,'ftol':1e-15,'gtol':1e-9,'maxcor':40})
    best=E.unpack(E.zbest)
    if verbose:print('best',E.d,E.best,E.y,s.message,E.it,flush=True)
    return best
def check(best,n=36,printout=True):
    E=Engine(best,n)
    mom,J,f,y=E.solved(E.z0)
    if printout:print('checked',len(best[0]),mom,y,'cond',np.linalg.cond(J[:5]),'width',min(best[1]),'maxDelay',sum(2/best[1]),flush=True)
    return mom[-1]
import json

def quantized(q,dec,z):
    a,b,u,B=z
    P=np.eye(4)[mut[0]]
    K=(B@P.T-np.eye(4))@np.linalg.inv(B@P.T+np.eye(4))
    K=anti(K)
    angle=np.angle(u[np.arange(len(a)),np.argmax(abs(u),axis=1)])
    u=np.exp(-1j*angle[:,None])*u
    u=u/np.max(abs(u),axis=1)[:,None]
    G=10**dec
    R=lambda z:np.rint(z*G).astype(int).tolist()
    C=lambda z:R(raw(z).reshape(z.shape[0],8))
    data=dict(scale=G,center=R(a),width=R(b),vector=C(u),cayley=C(K),source=q)
    initial=unpack(data)
    E=Engine(initial,36)
    m,J,f,y=E.solved(E.z0)
    print(q,len(a),dec,m[5],y,max(abs(m[:5])),flush=True)
    data.update(state=np.rint(y*1e15).astype(int).tolist(),inverse=np.rint(np.linalg.inv(J[:5])*1e8).astype(int).tolist())
    return data

def unpack(data):
    G=data['scale']
    a,b=np.array(data['center'])/G,np.array(data['width'])/G
    u=np.array(data['vector'],float).view(complex)
    K=np.array(data['cayley'],float).view(complex)/G
    u=u/np.linalg.norm(u,axis=1)[:,None]
    bg=np.linalg.solve(np.eye(4)-K,np.eye(4)+K)@np.eye(4)[mut[0]]
    return a,b,u,bg


def rederive(data):
    z=unpack(data)
    E=Engine(z,40);m,J,f,y=E.solved(E.z0)
    V=data['state'][0]/1e15
    df=expit(-V-E.X)*expit(V+E.X)
    dr=(np.eye(4)[:,3]-E.T[:,:,3])*df[:,None]
    W=np.column_stack([E.W,E.W*E.X])
    jj=dr.T@W
    J[:5,0]=np.r_[jj[1],jj[2],jj[0,1]+2*V*jj[0,0]]
    J[5,0]=V*jj[0,0]+m[5]/V
    Y=np.linalg.inv(J[:5])
    data['fixed_inverse']=np.rint(Y*1e8).astype(int).tolist()
    print('fixed',V,'Y',np.sum(abs(Y),axis=1),'dQ',Y[:,4],'powerH',J[5]@Y,'delay',sum(2/z[1]))
    return data

def trial(code,refine=False,it=650):
    ns=tuple(map(int,code))
    t=run(seed(ns),it,9,False,130)
    if refine:
        t=run(t,2200,10,False,0)
    print('seed',code,'degree',sum(ns),'power',format(check(t,36,False),'.12f'),flush=True)
    if code in ['3222','3332','4333']:
        name='seed'+code+('r0' if refine else '')
        q=rederive(quantized(name,3,t))
        cfg=json.loads((Path(__file__).resolve().parent/f'degree{sum(ns)}.json').read_text())
        print('same rounded scattering parameters',all(cfg[k]==q[k] for k in
              ['scale','center','width','vector','cayley']),flush=True)

if __name__=='__main__':
    for code in ('3222','3332','4333','3221','2221','3322'):
        trial(code,code not in ('4333','2221'))
    if '--more' in sys.argv:
        for code in ('2322','2232','2223','3321','3231','2222','3122','3212',
                     '2321','2231','2331','2323','2233','3311','3213','2213'):
            trial(code,False,1100)
