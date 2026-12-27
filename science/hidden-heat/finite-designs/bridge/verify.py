import numpy as np, scipy.sparse as sp
from scipy.sparse.linalg import spsolve
from math import comb
from certificate import P, S, F as fraction, check, conclusion

def mat(x,y,after):
    if x<3:return 1 if y>=14 else 200
    if x<4:return 200 if after and 10<=y<13 else 1
    return 6 if y<1 else 200
def knots(N,after,base=8,hc=None):
    x=set([0,1,2,3,3.5,4,5,6,8,12,20,32])
    y=set([0,1,2,4,7,9,10,11,12,13,13.5,14,15,16])
    for n in range(1,N+1):
       h=base**-n
       if hc:y.add(h)
       for a in (4,3):
          x.update([a-h,a+h])
       for a in ([1,14,10,13] if after else [1,14]):
          y.update([a-h,a+h])
    return np.array(sorted(x)),np.array(sorted(y))
def M(p):
 return np.array([[comb(p,i)*comb(p,j)/((2*p+1)*comb(2*p,i+j)) for j in range(p+1)] for i in range(p+1)])
def run(N,p,after,base=4,h=None):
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
 R2=np.kron((np.repeat(y[:-1],nx)-16)[:,None]+dy[:,None]*(np.arange(p+1)+1)/(p+2),np.eye(p+1)[-1]-np.eye(p+1)[0])
 out=[]; vals=[]
 for mode in range(2):
    c=k if not mode else 1./k
    A=sp.coo_matrix((((c*dy/dx)[:,None]*F.ravel()+(c*dx/dy)[:,None]*G.ravel()).ravel(),(a,b))).tocsc()
    rhs=((dy*dx)[:,None]*np.ones(len(R1))/(p+1)**2 if not mode else (dy*c)[:,None]*R2/(p+1))
    v=np.bincount(hats.ravel(),weights=rhs.ravel())
    if h:
        for i in range(nx):
            m=q[0,i*p:i*p+p+1]
            s=np.repeat(m,p+1)
            t=np.tile(m,p+1)
            width=x[i+1]-x[i]
            local=(B*h*width if not mode else L/(h*width))
            A=A+sp.coo_matrix((local.ravel(),(s,t)),shape=A.shape).tocsc()
    ind=q[int(not h):,:].ravel() if not mode else q[:-1,1:-1].ravel()
    u=np.zeros(q.size)
    As=A[ind,:][:,ind]
    u[ind]=spsolve(As,v[ind])
    out.append(u.reshape(q.shape))
    vals.append(u@v)
    del As,A
 return x,y,out

def generate(after,h=None):
    x,y,(u,w)=run(5,P,after,h=h)
    return [list(map(fraction,v)) for v in (x,y)]+[np.rint(z*S).astype(np.int64).tolist() for z in (u,w)]

if __name__=="__main__":
    for h in (None,10):
        for after in (False,True):
            data=generate(after,h)
            gap,lo,hi=check(*data,after,h)
            lb=lo*10**5
            ub=hi*10**5
            bot=lb.__floor__()
            top=ub.__ceil__()
            print(f"Mean enclosure ({bot}/100000, {top}/100000)")
    conclusion()
