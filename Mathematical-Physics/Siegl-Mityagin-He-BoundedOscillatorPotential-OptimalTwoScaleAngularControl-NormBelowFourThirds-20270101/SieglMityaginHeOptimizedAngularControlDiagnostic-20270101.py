import numpy as np
from scipy.integrate import quad,solve_ivp
from scipy.optimize import brentq
from fractions import Fraction as Q

# Exact rational verification of the 6-point upper Riemann bound
pi=Q(314,100); a=Q(2588,10000);b=Q(9659,10000);c=Q(8660,10000);d=Q(7071,10000)
D=[a+5*pi*b/12,Q(1,2)+pi*c/3,d*(1+pi/4),c+pi/12,b+pi*a/12]
U=[Q(66,100),Q(72,100),Q(80,100),Q(89,100),Q(97,100)]
assert all(x*y>1 for x,y in zip(D,U))
upper=Q(22,84)*(sum(U)+1)
assert upper<Q(4,3)
print('EXACT rational Riemann upper',upper)

# Independent numerical checks only; not used as proof.
G=lambda x:2/np.pi*(np.sin(2*x)+(np.pi/2-2*x)*np.cos(2*x))
M=2/np.pi*quad(lambda x:1/G(x),0,np.pi/2,epsabs=1e-12)[0]
sol=solve_ivp(lambda t,x:[M/2*G(x[0])],(0,np.pi),[0],rtol=2e-11,atol=1e-12,dense_output=True)
def shoot(z,m):
 def ode(t,v):
  chi=sol.sol(t)[0];a0=1-4*chi/np.pi;a1=2*np.sin(2*chi)/np.pi
  return [.5*(1j*z+m*(a0-a1))*v[1],.5*(1j*z+m*(a0+a1))*v[0]]
 r=solve_ivp(ode,(0,np.pi),np.array([1.+0j,0.+0j]),rtol=2e-10,atol=1e-12)
 return r.y[0,-1]
print('Mstar descriptive',f'{M:.12f}','terminal angle',f'{sol.y[0,-1]:.12f}')
for delta in [1e-2,1e-3,1e-4,1e-5]:
 m=M-delta; z=brentq(lambda z:shoot(z,m).real,0,.5,xtol=1e-10);w=shoot(z,m)
 print('delta',delta,'real split +/-',f'{z:.9f}','shooting residual',f'{abs(w):.2e}')
