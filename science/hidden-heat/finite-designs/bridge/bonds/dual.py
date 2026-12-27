"""Auxiliary unit-square source for the bond estimates. Run through verify_bonds.py."""
from fractions import Fraction
from verify import np, sp, spsolve, knots, mat, M, P, S

def generate(after,h=None):
 N,p,base=4,P,4
 x,y=knots(N,after,base,h)
 nx,ny=len(x)-1,len(y)-1
 q=np.arange((p*ny+1)*(p*nx+1)).reshape(p*ny+1,p*nx+1)
 hats=np.array([q[j*p:j*p+p+1,i*p:i*p+p+1].ravel() for j in range(ny)for i in range(nx)])
 dx=np.tile(np.diff(x),ny);dy=np.repeat(np.diff(y),nx)
 k=np.array([mat(X,Y,after) for Y in y[:-1] for X in x[:-1]])
 D=p*np.diff(np.eye(p+1),axis=0)
 B=M(p);L=D.T@M(p-1)@D
 F=np.kron(B,L);G=np.kron(L,B)
 a=np.repeat(hats,hats.shape[1],axis=1).ravel()
 b=np.tile(hats,(1,hats.shape[1])).ravel()
 R1=np.kron(np.ones(p+1),np.eye(p+1)[-1]-np.eye(p+1)[0])
 # sensor source and vertical flux, affine in y on each cell
 source=np.tile(x[:-1]<1,ny)*np.repeat(y[:-1]>=15,nx)
 f0=np.tile(x[:-1]<1,ny)*np.repeat(np.maximum(-1,y[:-1]-16),nx)
 R2=np.kron(f0[:,None]+(dy*source)[:,None]*(np.arange(p+1)+1)/(p+2),np.eye(p+1)[-1]-np.eye(p+1)[0])
 out=[]; vals=[]
 for mode in range(2):
    c=k if not mode else 1./k
    A=sp.coo_matrix((((c*dy/dx)[:,None]*F.ravel()+(c*dx/dy)[:,None]*G.ravel()).ravel(),(a,b))).tocsc()
    rhs=((dy*dx*source)[:,None]*np.ones(len(R1))/(p+1)**2 if not mode else (dy*c)[:,None]*R2/(p+1))
    v=np.bincount(hats.ravel(),weights=rhs.ravel())
    if h:
        for i in range(nx):
            m=q[0,i*p:i*p+p+1]
            s=np.repeat(m,p+1)
            t=np.tile(m,p+1)
            width=x[i+1]-x[i]
            local=(B*h*width if not mode else L/(h*width))
            A=A+sp.coo_matrix((local.ravel(),(s,t)),shape=A.shape).tocsc()
        if mode:v[q[0,p]]-=1/h
    ind=q[int(not h):,:].ravel() if not mode else q[:-1,1:-1].ravel()
    u=np.zeros(q.size)
    As=A[ind,:][:,ind]
    u[ind]=spsolve(As,v[ind])
    out.append(u.reshape(q.shape))
    vals.append(u@v)
    del As,A
 return [list(map(Fraction,v)) for v in (x,y)]+[np.rint(z*S).astype(np.int64).tolist() for z in out]

