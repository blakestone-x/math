import math
from scipy.integrate import quad
from scipy.special import erfc,gammaln
# Illustrative K only, not a computed physical conductivity.
K,chi=1.25,1.5
D=K/chi
def wedge_variance(R,t):
  # f_R autocorrelation for a in [0,R]:
  # <f_R,tau_a f_R> = R/3 - a/2 + a^3/(6R^2).
  # Difference from its value at zero is constant R/3 for a >= R.
  sigma=math.sqrt(4*D*t)
  # Integrate in the dimensionless variable a/sigma.
  x=R/sigma
  val,_=quad(lambda z: math.exp(-z*z)*(sigma*z/2-(sigma*z)**3/(6*R*R))/math.sqrt(math.pi),0,min(x,15),epsabs=1e-12)
  return 4*chi*(val+R/6*erfc(x))
for t in (.1,1,2):
  target=2*chi*math.sqrt(D*t/math.pi)
  print("t",t,"fBm variance",f"{target:.8f}")
  for R in (1,4,16,64):
    v=wedge_variance(R,t)
    print(" R",R,"ratio",f"{v/target:.7f}")
for N in (2,4,10,100):
  L=2**math.ceil(math.log2(N**6))
  d=L//2
  log10=(d*math.log(math.pi*N**3)-gammaln(d+1))/math.log(10)
  print(f"N={N:3d} L={L:13d} log10 ordered-clock upper term={log10:.3e}")
