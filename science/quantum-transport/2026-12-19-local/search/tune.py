from sensitivity import h,np
from scipy.optimize import minimize
G=h[:5,:5];C=h[5:,:5];H=h[5:,5:]
for eps in [.02,.05,.08,.1,.13]:
 k=np.zeros((5,5))
 def obj(k):
  k=k.reshape((5,5))
  M=G+C.T@k+k.T@C+k.T@H@k
  spec,v=np.linalg.eigh(M)
  s=(spec+eps).clip(min=0)
  val=np.linalg.norm(s)**2+mu*np.linalg.norm(k)**2
  grad=4*(C+H@k)@(v*s)@v.T+2*mu*k
  return val,grad.ravel()
 for mu in [1e-3,1e-5,1e-7]:
  res=minimize(obj,k.ravel(),jac=True,method='L-BFGS-B',options={'ftol':1e-18,'maxiter':1000,'maxcor':20})
  k=res.x.reshape((5,5))
 k=np.round(k,4)
 print(eps,np.linalg.eigvalsh(G+C.T@k+k.T@C+k.T@H@k),np.linalg.norm(k,np.inf))
 if eps==.08:
  print(k)
  np.savetxt('price-matrix.generated.txt',k,fmt='%.4f')
