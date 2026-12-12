import fit
from fit import np,minimize
import json
def solve(B,integer):
 fit.setup(B)
 b,A,W,E=fit.b,fit.A,fit.W,fit.E
 ks=np.array([6,22,50] if B==100 else [6,23,65,150,340,740,1980],float)
 if not integer:ks[0]=5.6
 w=None
 for rep in range(4):
  U=np.array([fit.L(k) for k in ks])
  C=A@U
  V=[U.transpose(0,2,1)@e@U for e in E]
  if w is None:
   z=fit.z*1e-12
   def profile(k):
    def val(z):return (k*z)**2*np.exp(-k*z)*(1-z)**2/np.sqrt(k)
    a=val(z)+val(1-z)
    u=(val(z+1e-18j)+val(1-z-1e-18j)).imag*1e18
    return np.array([a,u]).T.ravel()[2:-1]
   v=np.array([np.linalg.solve(u,profile(k)) for u,k in zip(U,ks)])
  else:
   v=np.array([np.linalg.solve(u,row) for u,row in zip(U,w)])
  def obj(x):
   r=x[len(U):].reshape(len(U),-1)
   l=x[:len(U)].copy()
   if integer:l[0]=0
   if rep==3:l[:]=0
   t=(ks*np.exp(l))**2
   j,m,n=[np.einsum('ijk,ik->ij',M,r) for M in V]
   de=j*t[:,None]+2*m+n/t[:,None]
   energy=(r*de).sum()
   a=np.einsum('ijk,ik->ij',C,r)
   h=1/(1/b+(a*a).sum(axis=0)/energy)
   g=np.einsum('ijk,ij->ik',C,W*h*h*a)
   mu=(g*r).sum()/energy
   dl=mu*(r*(j*t[:,None]-n/t[:,None])).sum(axis=1)
   if integer:dl[0]=0
   if rep==3:dl[:]=0
   return np.log(W@h),2*np.r_[dl,(mu*de-g).ravel()]/(energy*(W@h))
  res=minimize(obj,np.r_[np.zeros(len(ks)),(v/np.linalg.norm(v)).ravel()],method='L-BFGS-B',jac=True,options=dict(ftol=1e-15,gtol=1e-11,maxiter=600,maxcor=30))
  ks=ks*np.exp(res.x[:len(ks)])
  w=np.einsum('ijk,ik->ij',U,res.x[len(U):].reshape(len(U),-1))
  en=sum(row@(E[0]*k**2+2*E[1]+E[2]/k**2)@row for row,k in zip(w,ks))
  w/=np.sqrt(en)
  print(B,integer,b/np.exp(res.fun),ks,res.nit,flush=True)
  if rep==2:
   if integer:
    w=np.repeat(w,2,axis=0)/np.sqrt(2)
    ks=np.array([np.floor(ks),np.ceil(ks)]).T.ravel()
   else:ks=np.sqrt(np.round(ks**2*10**6)/10**6)
 h=1/(1/b+((A@w.T)**2).sum(axis=1))
 scale=b/np.sqrt(W@(h-h*h/b))
 with open(('' if integer else 'all')+str(B)+'.json','w') as out:
  json.dump([fit.z.tolist(),np.rint(ks if integer else ks**2*10**6).astype(int).tolist(),round(scale*10**8),[[round(float(a)*10**20) for a in np.r_[0,0,row,0]] for row in w]],out)
if __name__=='__main__':
 solve(1000,True)
 solve(100,False)
 solve(1000,False)
