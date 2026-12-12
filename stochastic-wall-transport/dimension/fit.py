import numpy as np
from scipy.optimize import minimize
from scipy.linalg import cholesky,solve_triangular,eigh
def setup(B):
 global z,W,A,E,b
 b=B*B//2
 z=np.rint(np.geomspace(1/b,.5,160)*10**12).astype(np.int64)
 z=np.r_[0,z]
 dx=np.diff(z)*1e-12
 n=len(dx)
 x,y=np.polynomial.legendre.leggauss(8)
 x=x/2+.5
 W=np.outer(dx,y).ravel()
 p=np.array([[1,0,-3,2],[0,1,-2,1],[0,0,3,-2],[0,0,-1,1]]).T
 mats=[]
 for i in range(3):
  a=np.zeros((n,len(x),2*n+2))
  for j,d in enumerate(dx):
   a[j,:,2*j:2*j+4]=np.polynomial.polynomial.polyval(x,p).T*[1,d,1,d]/d**i
  mats.append(a.reshape(len(W),-1)[:,2:-1])
  p=np.arange(1,len(p))[:,None]*p[1:]
 A=mats[0]
 E=[a.T@(W[:,None]*a) for a in mats]
def L(k):
 return solve_triangular(cholesky(E[0]*k*k+2*E[1]+E[2]/k**2),np.eye(len(E[0])))
def fit(B):
 setup(B)
 ks=[6,22,49,50,51] if B==100 else [6,22,23,65,70,145,175,278,380,640,760,2010,2100]
 U=np.array([L(k) for k in ks])
 C=A@U
 v=np.array([eigh(c.T@(W[:,None]*c),subset_by_index=[len(E[0])-1]*2)[1][:,-1] for c in C])
 for i in range(7):
  def obj(r):
   r=r.reshape(len(U),-1)
   t=(r*r).sum()
   a=np.einsum('ijk,ik->ij',C,r)
   h=1/(1/b+(a*a).sum(axis=0)/t)
   g=np.einsum('ijk,ij->ik',C,W*h*h*a)
   return np.log(W@h),(-2*(g-r*(g*r).sum()/t)/(t*(W@h))).ravel()
  res=minimize(obj,(v/np.linalg.norm(v)).ravel(),method='L-BFGS-B',jac=True,options=dict(ftol=3e-15,gtol=1e-10,maxiter=1000,maxcor=30))
  v=res.x.reshape(len(U),-1)/np.linalg.norm(res.x)
  w=np.einsum('ijk,ik->ij',U,v)
  h=1/(1/b+((A@w.T)**2).sum(axis=1))
  g=h/np.sqrt(W@(h-h*h/b))
  H=A.T@((W*g*g)[:,None]*A)
  def test(k):
   u=L(k)
   return eigh(u.T@H@u,subset_by_index=[len(u)-1]*2)[0][0]
  grid=np.unique(np.rint(np.geomspace(1,g.max(),450)).astype(int))
  vals=np.array([test(k) for k in grid])
  k=grid[vals.argmax()]
  print(B,b/(W@h),ks,(v*v).sum(axis=1).round(5),k,vals.max(),flush=True)
  np.savez(str(B),z=z,w=w,ks=ks)
  if vals.max()<1.000003:break
  u=L(k)
  r=eigh(u.T@H@u,subset_by_index=[len(u)-1]*2)[1][:,-1]
  keep=(v*v).sum(axis=1)>1e-7
  ks=list(np.array(ks)[keep].astype(int).tolist())+[int(k)]
  U=np.concatenate((U[keep],u[None]))
  C=A@U
  v=np.vstack((v[keep],r*.1))
if __name__=='__main__':
 pass
def export(B):
 import json
 setup(B)
 f=np.load(str(B)+'.npz')
 w=f['w']
 h=1/(1/b+((A@w.T)**2).sum(axis=1))
 scale=b/np.sqrt(W@(h-h*h/b))
 with open(str(B)+'.json','w') as out:
  json.dump([z.tolist(),f['ks'].tolist(),round(scale*10**8),[[round(float(a)*10**20) for a in np.r_[0,0,row,0]] for row in w]],out)
if __name__=='__main__':
 fit(100);export(100)
