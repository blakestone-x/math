from fractions import Fraction as F
from math import lcm,isqrt
from itertools import combinations
x=F(333009,10**6);y=F(748666,10**6)
v=(1-x*x)/(1+x*x);s=2*x/(1+x*x);u=(1-y*y)/(1+y*y);r=2*y/(1+y*y)
P=[(r,0,-u),(s,0,v),(-s,0,v),(-r,0,-u),(0,-r,u),(0,-s,-v),(0,s,-v),(0,r,u)]
D=lcm(*[F(t).denominator for p in P for t in p]);pts=[tuple(int(F(t)*D) for t in p) for p in P]
assert all(sum(t*t for t in p)==D*D for p in pts)
sub=lambda a,b:tuple(x-y for x,y in zip(a,b))
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
cross=lambda a,b:(a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
faces=[];N=[]
for f in combinations(range(8),3):
 a,b,c=[pts[i] for i in f];n=cross(sub(b,a),sub(c,a));q=[dot(n,sub(pts[j],a)) for j in range(8) if j not in f]
 if all(t>0 for t in q) or all(t<0 for t in q):
  faces.append(f);N.append(dot(n,n))
 elif all(t>=0 for t in q) or all(t<=0 for t in q):
  raise AssertionError('non-strict facet')
assert len(faces)==12
T=10**12;lo=sum(isqrt(n*T*T) for n in N);den=2*D*D*T
assert lo*100000>812223*den
print('D',D,'faces',faces)
print('lower',lo,den,'approx',float(F(lo,den)))
print('margin numerator',lo*100000-812223*den)
print('area squared norms multiplicities',[(str(n),N.count(n)) for n in sorted(set(N))])
