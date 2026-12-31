"""Check active-set threshold objective and KKT with exact rational-friendly random cases."""
import numpy as np
from scipy.optimize import minimize
rng=np.random.default_rng(1730)
err=0
for z in range(100):
 a=.02+.96*rng.random();b=rng.random(3);b=(1-a)*b/b.sum();d=rng.random(3);d[rng.random(3)<.2]=0
 h=np.sqrt(b);best=None
 for mask in range(8):
  active=np.array([bool(mask&(1<<i)) for i in range(3)])
  T=2*np.sum(h[active]*d[active])/(a+np.sum(b[active]))
  x=np.maximum(2*d-h*T,0)/a
  if abs(T-h@x)<1e-10:best=x;break
 assert best is not None
 def f(x):return a*np.dot(x,x)+(h@x)**2-4*d@x
 out=minimize(f,np.zeros(3),method='L-BFGS-B',bounds=[(0,None)]*3,jac=lambda x:2*a*x+2*h*(h@x)-4*d)
 assert abs(f(best)+2*d@best)<1e-9
 err=max(err,abs(out.fun-f(best)))
 assert abs(out.fun-f(best))<1e-7
print('100 diagonal anisotropic threshold comparisons passed; max numerical optimizer objective difference',err)
