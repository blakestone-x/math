import numpy as np
from scipy.optimize import brentq
from scipy.integrate import quad
for beta,lam in [(1,.084),(1,.1),(1,1),(2,1),(3,.1)]:
  def params(r):
    u=-1/(3*lam)-r/2
    v=np.sqrt((12*beta*lam+27*lam**2*r**2+12*lam*r-1))/(6*lam)
    k=r*(4*beta*lam+12*lam**2*r*r+8*lam*r+1)/4
    w=complex(u,v)
    return w,k
  def fun(r):
    w,k=params(r)
    return w.imag*(12*beta*lam-6*lam*r-1)/18-k*np.angle(w)
  r=brentq(fun,0,(12*beta*lam-1)/(6*lam),xtol=1e-14)
  w,k=params(r)
  P=lambda w:lam**2*w**3+lam*w*w+(1/4+beta*lam)*w
  J=(P(w)-k*np.log(w)).real/beta
  def rho(x):
    q=(P(-x*x)-k*np.log(x*x)-beta*J); v=np.pi*k
    # stable sqrt real
    a=np.sqrt((np.hypot(q,v)+q)/2) if q>=0 else v/np.sqrt(2*(np.hypot(q,v)-q))
    return 2*a/(beta*np.pi)
  mass=2*quad(rho,0,1,epsabs=1e-10)[0]+2*quad(rho,1,np.inf,epsabs=1e-10)[0]
  print(beta,lam,'r,k,J',r,k,J,'double residual',abs(P(w)-k*np.log(w)-beta*J),'mass',mass,'tail',rho(100)*100**3,'vs',k/(beta*lam))
