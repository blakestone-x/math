"""Exact coefficient checks and numerical illustrations, not asymptotic proofs."""
from math import comb,isqrt
import sys
from fractions import Fraction
from pathlib import Path
import mpmath as mp
sys.set_int_max_str_digits(0)
mp.mp.dps=55
N=8000
p=[1]+[0]*N
for n in range(1,N+1):
 k=1
 while True:
  a=k*(3*k-1)//2
  if a>n:break
  s=1 if k%2 else -1
  p[n]+=s*p[n-a]
  b=k*(3*k+1)//2
  if b<=n:p[n]+=s*p[n-b]
  k+=1
q=[1]+[p[n]-p[n-1] for n in range(1,N+1)]
r=[1]+[0]*160
for d in range(2,161):
 for n in range(d,161):r[n]+=r[n-d]
assert r==q[:161]
def count(n,k,moments=False):
 low=max(0,n-k);c=comb(k,n-low);z=s1=s2=0
 for m in range(low,n+1):
  v=c*q[m];z+=v;s1+=m*v;s2+=m*m*v
  if m<n:
   numerator=c*(n-m);denominator=k-n+m+1
   assert numerator%denominator==0
   c=numerator//denominator
 return (z,mp.mpf(s1)/z,mp.mpf(s2)/z-(mp.mpf(s1)/z)**2) if moments else z
canonical=[1,1,2,5,13,33,82,201,488,1176,2817,6714,15931,37647,88628,207914,486158,1133304,2634339,6106953,14121157,32573842,74968044,172164086,394561089,902471184,2060338222,4695324425,10681885697,24261437446,55017434305,124573678280]
assert [count(n,n) for n in range(len(canonical))]==canonical
# Independent multiplication by k individual factors (1+x).
checks=0
for n in range(51):
 a=r[:n+1]
 for k in range(51):
  assert a[n]==count(n,k);checks+=1
  a=[a[j]+(a[j-1] if j else 0) for j in range(n+1)]
assert count(3,4)==9 and count(4,3)==8 and count(4,4)==13
B=mp.pi*mp.sqrt(mp.mpf(2)/3);C=B/(8*mp.sqrt(3));t=mp.pi/(2*mp.sqrt(3))
h=-3/B-13*B/48;K=-3/(2*t)-17*t/6-t**3/4
assert abs(K-(mp.sqrt(2)*h-3*t/2-t*(1+t*t)/4))<mp.mpf('1e-50')
assert abs(3*(B/4)**(mp.mpf(4)/3)-(3*mp.pi**4/64)**(mp.mpf(1)/3))<mp.mpf('1e-50')
print('PASS: 161 restricted-partition counts, 32 canonical diagonal terms,',checks,'independent product coefficients')
print('PASS: diagonal correction identity and critical constants')
print('NUMERICAL ILLUSTRATIONS ONLY: ratios do not certify the limits')
for n in [500,2000,8000]:
 a,mean,var=count(n,n,True)
 leading=mp.pi/6*mp.exp(mp.pi**2/24)*mp.power(2,n)*mp.power(n,-mp.mpf(3)/2)*mp.exp(mp.pi*mp.sqrt(mp.mpf(n)/3))
 ratio=a/leading
 print('diagonal',n,'ratio',mp.nstr(ratio,16),'sqrt(n)*(ratio-1)',mp.nstr(mp.sqrt(n)*(ratio-1),16),'target K',mp.nstr(K,16),'Zmean',mp.nstr((mean-mp.mpf(n)/2)/(mp.sqrt(n)/2),13),'target t',mp.nstr(t,13),'variance/(n/4)',mp.nstr(4*var/n,13))
 for beta in [-1,0,1]:
  k=2*n+beta*round(n**(2/3));a,mean,var=count(n,k,True)
  b=(mp.mpf(k)/2-n)/mp.power(n,mp.mpf(2)/3);al=mp.mpf(2)*n/k
  # Let y=sqrt(s), solving 4al*y*(y^2+b)=B.
  lo=mp.sqrt(max(0,-b));hi=max(mp.mpf(1),lo+1)
  while 4*al*hi*(hi*hi+b)<B:hi*=2
  for _ in range(200):
   mid=(lo+hi)/2
   if 4*al*mid*(mid*mid+b)<B:lo=mid
   else:hi=mid
  s=((lo+hi)/2)**2;J=2*al+B/(4*s**mp.mpf('1.5'))
  F=B*mp.sqrt(s)-al*(s+b)**2
  leading=mp.power(2,k)/n*(2*C*s**(-mp.mpf('1.5'))/mp.sqrt(mp.mpf(k)/n*J))*mp.exp(mp.power(n,mp.mpf(1)/3)*F)
  print('critical-window',n,beta,'ratio',mp.nstr(a/leading,16),'standardized mean',mp.nstr((mean-s*mp.power(n,mp.mpf(2)/3))/mp.sqrt(n/J),13),'variance/(n/J)',mp.nstr(var/(n/J),13))
 a=count(n,3*n);Q=mp.fprod(1/(1-mp.power(2,-j)) for j in range(2,300))
 print('supercritical',n,'ratio',mp.nstr(mp.mpf(a)/comb(3*n,n)/Q,16))
