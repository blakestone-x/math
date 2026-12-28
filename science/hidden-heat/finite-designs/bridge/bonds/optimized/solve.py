"""Floating point candidates for a rectangular conductor with jump conditions."""
import numpy as np
import scipy.sparse as sp
from scipy.sparse.linalg import spsolve
from math import comb

def mat(x,y,after):
    if x<3:return 1 if y>=14 else 200
    if x<4:return 200 if after and 10<=y<13 else 1
    return 6 if y<1 else 200

def knots(N,after,h,base):
    x={0,1,2,3,3.5,4,5,6,8,12,20,32}
    y={0,1,2,4,7,9,10,11,12,13,13.5,14,15,16}
    for n in range(1,N+1):
        r=float(base)**-n
        if h:y.add(r)
        for a in (4,3):
            x.update([a-r,a+r])
        for a in ([1,14,10,13] if after else [1,14]):
            y.update([a-r,a+r])
    return np.array(sorted(x)),np.array(sorted(y))

def M(p):
    return np.array([[comb(p,i)*comb(p,j)/((2*p+1)*comb(2*p,i+j)) for j in range(p+1)] for i in range(p+1)])

def generate(N,p,after,h,r,base=4):
    x,y=knots(N,after,h,base)
    nx,ny=len(x)-1,len(y)-1
    q=np.arange((p*ny+1)*(p*nx+1)).reshape(p*ny+1,p*nx+1)
    tags=np.array([q[j*p:j*p+p+1,i*p:i*p+p+1].ravel() for j in range(ny)for i in range(nx)])
    dx=np.tile(np.diff(x),ny)
    dy=np.repeat(np.diff(y),nx)
    k=np.array([mat(X,Y,after) for Y in y[:-1] for X in x[:-1]])
    D=p*np.diff(np.eye(p+1),axis=0)
    B=M(p)
    L=D.T@M(p-1)@D
    F=np.kron(B,L)
    G=np.kron(L,B)
    R1=np.kron(np.ones(p+1),np.eye(p+1)[-1]-np.eye(p+1)[0])
    R2=np.kron((np.repeat(y[:-1],nx)-16)[:,None]+dy[:,None]*(np.arange(p+1)+1)/(p+2),np.eye(p+1)[-1]-np.eye(p+1)[0])
    out=[]
    for mode in (0,1):
        if (not mode) and r:
            key=k[:,None]*q.size+tags
            _,hats=np.unique(key.ravel(),return_inverse=True)
            hats=hats.reshape(tags.shape)
        else:
            hats=tags
        n=hats.max()+1
        dof=hats.reshape(ny,nx,p+1,p+1)
        a=np.repeat(hats,hats.shape[1],axis=1).ravel()
        b=np.tile(hats,(1,hats.shape[1])).ravel()
        c=k if not mode else 1./k
        A=sp.coo_matrix((((c*dy/dx)[:,None]*F.ravel()+(c*dx/dy)[:,None]*G.ravel()).ravel(),(a,b))).tocsc()
        rhs=((dy*dx)[:,None]*np.ones(len(R1))/(p+1)**2 if not mode else (dy*c)[:,None]*R2/(p+1))
        v=np.bincount(hats.ravel(),weights=rhs.ravel())
        rows=[];cols=[];vals=[]
        def add(idx,Z):
            rows.extend(np.repeat(idx,len(idx)))
            cols.extend(np.tile(idx,len(idx)))
            vals.extend(Z.ravel())
        def edge(e,f,d,t):
            if not r:return
            if mode:
                add(e,L*r/d)
                v[e[-1]]+=t*r
                v[e[0]]-=t*r
            else:
                add(np.r_[e,f],(d/r)*np.block([[B,-B],[-B,B]]))
        for j in range(ny):
            for i in range(nx):
                m=dof[j,i]
                w=j*nx+i
                if i and k[w]!=k[w-1]:
                    edge(m[:,0],dof[j,i-1][:,-1],dy[w],0.)
                if j and k[w]!=k[w-nx]:
                    edge(m[0],dof[j-1,i][-1],dx[w],y[j]-16.)
                if not j and h:
                    add(m[0],(B*h*dx[w] if not mode else L/(h*dx[w])))
        A=A+sp.coo_matrix((vals,(rows,cols)),shape=A.shape).tocsc()
        ind=np.arange(n)
        if mode:
            ind=q[:-1,1:-1].ravel()
        elif not h:
            ind=np.setdiff1d(ind,dof[0,:,0,:])
        u=np.zeros(n)
        u[ind]=spsolve(A[ind,:][:,ind],v[ind])
        out.append(u[dof])
        del A
    return x,y,*out

