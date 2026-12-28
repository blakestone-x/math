"""Sparse proposal generator only. Every field is rounded and rechecked in integrate.cpp."""
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import splu
from math import comb
def mesh(mx,my,p,after,h,R=0.):
    x=np.array(mx);y=np.array(my)
    nx=len(x)-1;ny=len(y)-1
    ix=np.tile(x[:-1],ny); iy=np.repeat(y[:-1],nx)
    X=np.tile(np.diff(x),ny);Y=np.repeat(np.diff(y),nx)
    k=np.where(ix<3,np.where(iy>=14,1,200),np.where(ix<4,np.where(after&(iy>=10)&(iy<13),200,1),np.where(iy<1,6,200)))
    q=np.arange((nx*p+1)*(ny*p+1)).reshape(-1,nx*p+1)
    z=(q[::p,::p][:-1,:-1].reshape(-1,1)+q[:p+1,:p+1].ravel()[None,:])
    gram=lambda t:np.array([[comb(t,i)*comb(t,j)/((2*t+1)*comb(2*t,i+j)) for j in range(t+1)] for i in range(t+1)])
    g=gram(p)
    D=p*np.diff(np.eye(p+1),axis=0)
    l=D.T@gram(p-1)@D
    f=np.kron(g,l);b0=np.kron(l,g)
    e=np.eye(p+1)[-1]-np.eye(p+1)[0]
    ind=np.arange(nx)
    top=z[ind,:p+1]
    def entries(a,t):
        r=np.repeat(a,a.shape[1],axis=1)
        c=np.tile(a,(1,a.shape[1]))
        return coo_matrix((t.ravel(),(r.ravel(),c.ravel())),shape=(q.size,q.size)).tocsc()
    def rect(a,val):
        return coo_matrix((val.ravel(),(a.ravel(),np.repeat(np.arange(len(a)),a.shape[1]))),shape=(q.size,len(a))).tocsc()
    vert=np.where((ix>0)&(k!=np.roll(k,1)))[0]
    horiz=np.where((iy>0)&(k!=np.roll(k,nx)))[0]
    sol=[]
    for m in range(2):
        coeff=1/k if m else k
        E=entries(z,(Y/X*coeff)[:,None]*f.ravel()+(X/Y*coeff)[:,None]*b0.ravel())
        if h:E+=entries(top,(l.ravel()[None,:]/(h*X[ind,None]) if m else g.ravel()[None,:]*(h*X[ind,None])))
        if m:
            E+=entries(z[vert,::p+1],R*l.ravel()[None,:]/Y[vert,None])
            E+=entries(z[horiz,:p+1],R*l.ravel()[None,:]/X[horiz,None])
            joins=rect(z[horiz,:p+1],np.tile(R*e,len(horiz)))
        free=q[:-1,1:-1].ravel() if m else q[int(not h):,:].ravel()
        sol.append((free,splu(E[free,:][:,free])))
    M=rect(z,np.repeat(X*Y/z.shape[1],z.shape[1]))
    L0,L1=[rect(z,(Y/k/(p+1))[:,None]*np.kron(Yk,e)[None,:])for Yk in [np.ones(p+1),(np.arange(p+1)+1)/(p+2)]]
    if h:J=rect(top,np.tile(e/h,nx))
    def calc(patches,full=False):
        a,c,b,d=[np.asarray(t)[None,:] for t in np.array(patches).T]
        alpha=1/((c-a)*(d-b)) if not full else 1
        xinside=(ix[:,None]>=a)&(ix[:,None]<c)
        source=xinside*((iy[:,None]>=b)&(iy[:,None]<d))*alpha
        v=-xinside.astype(float)*np.maximum(0,d-np.maximum(iy[:,None],b))*alpha
        change=source*Y[:,None]
        rhs=[M@source,L0@v+L1@change]
        rhs[1]+=joins@v[horiz]
        if h:rhs[1]+=J@v[ind]
        U=[]
        for (free,lu),r in zip(sol,rhs):
            u=np.zeros_like(r);u[free]=lu.solve(r[free])
            U.append(u)
        return U
    return calc,calc([[0,32,0,16]],True)
