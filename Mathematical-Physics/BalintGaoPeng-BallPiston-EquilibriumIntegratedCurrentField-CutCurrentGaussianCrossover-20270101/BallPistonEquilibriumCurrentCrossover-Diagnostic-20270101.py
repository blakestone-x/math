import math
import numpy as np
from scipy.special import erfc
K=1.25
chi=1.5
D=K/chi
for N in (3,8,127):
  for z in range(N):
    j=np.arange(N)
    sigma=((j-z-1)%N)/N-(N-1)/(2*N)
    grad=np.roll(sigma,-1)-sigma
    exp=np.ones(N)/N;exp[z]-=1
    assert np.max(np.abs(grad-exp))<1e-15
    assert abs(sigma.mean())<1e-15
    U=np.sin(j*.9+z*.3)
    dE=np.roll(U,1)-U
    assert abs(np.dot(sigma,dE)-(U.mean()-U[z]))<1e-12
print("exact discrete telescoping checked numerically at N=3,8,127 and all cuts")
def heat_integral(t,x):
  # integral periodized heat kernel with stable short-time form
  if t==0:return 0.
  a=np.arange(-100,101)+x
  A=np.abs(a)/(2*math.sqrt(D))
  # integral of t^-1/2 exp(-A^2/t) equals 2 sqrt(t) exp(-A^2/t)-2 sqrt(pi) A erfc(A/sqrt(t))
  val=(2*math.sqrt(t)*np.exp(-A*A/t)-2*math.sqrt(math.pi)*A*erfc(A/math.sqrt(t)))/math.sqrt(4*math.pi*D)
  return val.sum()
ks=np.arange(1,500001)
lam=(2*np.pi*ks)**2
for t in (1e-4,0.01,0.1,1,5):
  v=2*K*t+4*chi*np.sum(-np.expm1(-D*lam*t)/lam)
  v2=2*K*heat_integral(t,0.)
  assert abs(v-v2)<4e-7
  print(f"t={t:g} variance={v2:.10f} short_ratio={v2/(2*chi*math.sqrt(D*t/math.pi)):.9f} long_offset={v2-2*K*t:.10f}")
