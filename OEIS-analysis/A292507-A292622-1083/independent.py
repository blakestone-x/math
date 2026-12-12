"""Independent finite checks for A292507/A292622. Float expansions are diagnostics."""
from math import comb, log, sqrt, exp, pi
from functools import lru_cache
N=8192
Q=[1]+[0]*N
for part in range(2,N+1):
 for m in range(part,N+1):Q[m]+=Q[m-part]
@lru_cache(None)
def direct(n,k):
 # Add the k distinct ones by 0/1 knapsack, not binomial convolution.
 t=Q[:n+1]
 for _ in range(k):
  for j in range(n,0,-1):t[j]+=t[j-1]
 return t[n]
def weights(n,k):
 m0=max(0,n-k); b=comb(k,n-m0)
 for m in range(m0,n+1):
  yield m,b*Q[m]
  if m<n:b=b*(n-m)//(k-n+m+1)
listed=[1,1,2,5,13,33,82,201,488,1176,2817,6714,15931,37647,88628,207914,486158,1133304,2634339,6106953,14121157,32573842,74968044,172164086,394561089,902471184,2060338222,4695324425,10681885697,24261437446,55017434305,124573678280]
assert [sum(w for m,w in weights(n,n)) for n in range(len(listed))]==listed
for n in range(32):
 for k in range(40):
  assert sum(w for m,w in weights(n,k))==direct(n,k)
print('PASS: 32 canonical A292507 terms and 1,280 full-array integer checks.')
B=pi*sqrt(2/3); A=B/(8*sqrt(3)); t=pi/(2*sqrt(3)); c=-3/(2*t)-17*t/6-t**3/4
print('first correction',c)
for n in (512,2048,8192):
 W=sum(w for m,w in weights(n,n))
 pre=n*log(2)+pi*sqrt(n/3)-1.5*log(n)+log(pi/6)+pi*pi/24
 print('diag',n,'sqrt(n)*(scaled-1)',round(sqrt(n)*(exp(log(W)-pre)-1),7))
for beta0 in (-1,0,1):
 for n in (512,2048,8192):
  k=2*n+2*round(beta0*n**(2/3)); beta=(k/2-n)/n**(2/3); g=2*n/k
  lo,hi=0.,max(4., 2.-beta)
  for _ in range(90):
   s=(lo+hi)/2
   if B/(2*sqrt(s))>2*g*(s+beta):lo=s
   else:hi=s
  s=(lo+hi)/2; J=2*g+B/(4*s**1.5); center=s*n**(2/3); scale=sqrt(n/J)
  D=list(weights(n,k)); W=sum(w for m,w in D)
  lg=k*log(2)-log(n)+log(2*A*s**(-1.5)/sqrt((k/n)*J))+n**(1/3)*(B*sqrt(s)-g*(s+beta)**2)
  cdf=sum(w for m,w in D if m<=center)/W
  print('window',beta0,n,'ratio',round(exp(log(W)-lg),7),'cdf(center)',round(cdf,7))
