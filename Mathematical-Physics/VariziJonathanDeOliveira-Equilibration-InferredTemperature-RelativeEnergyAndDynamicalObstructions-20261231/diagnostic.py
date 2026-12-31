"""Finite arithmetic checks only; analytic proof in proof.md and reduced-state-addendum.md."""
import math
import numpy as np
from scipy.optimize import brentq
from scipy.special import expit
A0=3/8
A1=math.sqrt(2)/4
phases=np.linspace(0,2*np.pi,257)
shape=A0-A1*np.cos(phases)
target=-np.log(shape/A0)
print('N, d_eff/D, local_beta_limit_err, bounded_beta_limit_err, actual_nonlocal_trace_bound*D')
for N in [4,8,16,24,32,48]:
 D=2.0**N; M=D-2; r=3/(4*D)
 deff=1/((1-r)**2/M+5/(16*D**2))
 eps=np.r_[1.,1.5+2.**(-np.arange(2,N+1))]
 def El(beta):return np.sum(eps*expit(-beta*eps))
 def Eg(beta):
  q=math.exp(-beta); qN=math.exp(-N*beta)
  return (q+N*qN)/(D-2+q+qN)
 def invert(fn,aa):return brentq(lambda b:fn(b)-aa/D,0.,N*math.log(2)+10.,xtol=1e-13)
 b0=invert(El,A0); b1=invert(Eg,A0)
 errlocal=max(abs(invert(El,aa)-b0-ref) for aa,ref in zip(shape,target))
 errglobal=max(abs(invert(Eg,aa)-b1-ref) for aa,ref in zip(shape,target))
 trbound=2*r+2*math.sqrt((1-r)*max(shape)/D/M)
 assert math.isfinite(errlocal+errglobal+trbound) and trbound*D<5
 print(N,format(deff/D,'.8f'),format(errlocal,'.5g'),format(errglobal,'.5g'),format(D*trbound,'.5f'))
print('minimum limiting deviation on cos>=1/2:',-math.log(1-(2*math.sqrt(2)/3)/2))
