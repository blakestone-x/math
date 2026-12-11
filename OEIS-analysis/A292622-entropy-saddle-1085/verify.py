"""Finite diagnostics only; the entropy saddle limit is analytic."""
from math import log,log1p,exp,sqrt,pi,comb
from math import isfinite
N=16384
p=[1]+[0]*N
for m in range(1,N+1):
 j=1
 while True:
  g=j*(3*j-1)//2
  if g>m:break
  sign=1 if j%2 else -1
  p[m]+=sign*p[m-g]
  g+=j
  if g<=m:p[m]+=sign*p[m-g]
  j+=1
q=[1]+[p[m]-p[m-1] for m in range(1,N+1)]
r=[1]+[0]*80
for d in range(2,81):
 for m in range(d,81):r[m]+=r[m-d]
assert q[:81]==r
B=pi*sqrt(2/3); C=B/(8*sqrt(3))
def direct(n,k):
 c=comb(k,n);s=s1=s2=0
 for m in range(n+1):
  w=c*q[m];s+=w;s1+=w*m;s2+=w*m*m
  if m<n:
   c,remainder=divmod(c*(n-m),k-n+m+1)
   assert remainder==0
 return s,s1,s2
assert [direct(n,max(n,1))[0] for n in range(1,9)]==[1,2,5,13,33,82,201,488]
print('PASS: 81 exact restricted-partition coefficients and 8 canonical diagonal counts.')
for direction in [-1,0,1]:
 for n in [1024,4096,16384]:
  k=2*n+direction*round(n**0.85)
  lo=0.;hi=float(n)
  for _ in range(75):
   x=(lo+hi)/2
   score=B/(2*sqrt(x))+log((n-x)/(k-n+x))
   if score>0:lo=x
   else:hi=x
  y=n-x;z=k-y;v=y/k
  F=B*sqrt(x)-y*log(v)-z*log1p(-v)
  sigma2=1/(B/(4*x**1.5)+1/y+1/z)
  approx=F+log(C)-1.5*log(x)+0.5*log(sigma2*k/(y*z))
  s,s1,s2=direct(n,k)
  mean=s1/s
  var=(s2*s-s1*s1)/(s*s)
  print('rate',direction,'n',n,'count ratio',round(exp(log(s)-approx),8),'standardized mean',round((mean-x)/sqrt(sigma2),7),'variance ratio',round(var/sigma2,7))
