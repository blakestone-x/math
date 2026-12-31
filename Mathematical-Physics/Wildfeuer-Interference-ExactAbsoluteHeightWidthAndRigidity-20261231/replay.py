"""Independent numerical diagnostics for the exact absolute-height construction.
Not a substitute for the analytic proofs. NumPy required."""
import numpy as np
from math import acos, cos, sqrt, pi
rng=np.random.default_rng(20261231)
# weighted chord disk: broad domain, boundaries tested separately
u=rng.uniform(-pi,pi,50_000); v=rng.uniform(-1,1,50_000)
K=np.exp(1j*u*v)*(np.cos(u)-1j*v*np.sin(u))
assert np.max(np.abs(K-(1+np.cos(u))/2)-(1-np.cos(u))/2)<=2e-14
print('disk random checks:',len(u))
# finite absolute-height construction and exact fractional width
checks=0
for P in (1.,.9,.25,.01,1e-6,1e-10):
 a=sqrt(P)
 psi=np.array([sqrt((1+a)/4),sqrt((1-a)/2),sqrt((1+a)/4)])
 chi=psi*np.array([1.,-1.,1.])
 g=np.array([-.5,0,.5])
 amp=lambda h:np.vdot(chi,psi*np.exp(-1j*h*g))
 assert abs(abs(amp(0))**2-P)<1e-12
 assert abs(abs(amp(2*pi))**2-1)<1e-12
 for b in (.001,.1,.5,.9,.999):
  h=2*acos(1-2*a*(1-sqrt(b))/(1+a))
  assert abs(abs(amp(h))**2-b*P)<1e-12
  assert abs(abs(amp(-h))**2-b*P)<1e-12
  checks+=1
print('absolute-height crossings:',checks)
