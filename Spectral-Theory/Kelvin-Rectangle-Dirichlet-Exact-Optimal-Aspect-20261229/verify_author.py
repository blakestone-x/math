# Exact certificate for thick-regime profile and compact count
from math import isqrt
R=10**7;mesh=1000;mn=None;bad=0
for l in range(4*mesh,100*mesh):
 u=l+1
 S=sum(isqrt(((16*l-7*mesh*j*j)*R*R)//(7*mesh)) for j in range(1,isqrt(16*l//(7*mesh))+1))
 T=sum(isqrt(((u-mesh*j*j)*R*R)//mesh)+1 for j in range(1,isqrt(u//mesh)+1))
 J=isqrt(16*u//(7*mesh));B=isqrt((u*R*R)//mesh)+1
 gap=24*(S-2*T)-J*B
 if gap<=0:bad+=1
 mn=gap if mn is None else min(mn,gap)
print(96000,bad,mn)


from math import isqrt
from fractions import Fraction as F
D=dict(source=0,breakpoints=0,midpoints=0,checks=0,strict_events=0,raw_events=0)
minimum=10**9;exceptions=[]
def count(a,b,E):
 if E<a+b:return 0
 return sum(isqrt((E-b*j*j)//a) for j in range(1,isqrt((E-a)//b)+1))
for u in range(1,24):
 for v in range(1,24):
  if u*u+v*v>=24*24:continue
  lo=max(F(v*v,576-u*u),F(4-v*v,u*u));
  if lo>1:continue
  events={lo,F(1)};D['source']+=1
  for i in range(1,24):
   for j in range(1,24):
    a=i*i-u*u;b=j*j-v*v
    if a:
     x=F(-b,a)
     if lo<=x<=1:events.add(x);D['raw_events']+=1
  for i in range(1,38):
   for j in range(1,38):
    a=7*i*i-16*u*u;b=7*j*j-16*v*v
    if a:
     x=F(-b,a)
     if lo<=x<=1:events.add(x);D['raw_events']+=1
    else:assert b # target equality all r impossible
  ev=sorted(events);D['breakpoints']+=len(ev)
  for k,x in enumerate(ev):
   test=[x]
   if k+1<len(ev):
    y=ev[k+1];test.append(F(x.numerator+y.numerator,x.denominator+y.denominator));D['midpoints']+=1
   for z in test:
    a,b=z.numerator,z.denominator;E=a*u*u+b*v*v
    N=count(a,b,E);M=count(7*a,7*b,16*E);Ms=count(7*a,7*b,16*E-1)
    minimum=min(minimum,M-2*N);D['checks']+=1
    if M<2*N:exceptions.append((u,v,z,N,M,Ms))
    if M!=Ms:D['strict_events']+=1
assert not exceptions
print(D,minimum,len(exceptions),exceptions[:30])


# Supplemental thin exact comparisons
from fractions import Fraction as F
from random import Random
R=Random(2912);checks=0;eq=0
for m in range(1,151):
 r0=F(3,4*m*m-1);x0=1+r0*m*m
 xs=[x0,F(7,4),F(4),F(2),F(1)+F(1,m*m*100)]
 xs += [F(R.randint(10001,40000),10000) for _ in range(60)]
 for x in xs:
  r=(x-1)/(m*m)
  if not 0<r<=1:continue
  vals=sorted(r*i*i+j*j for i in range(1,2*m+1) for j in range(1,4))
  assert vals[m-1]==x
  C=F(16*m*m-1,7*m*m-1)
  assert vals[2*m-1]<=C*x
  assert (vals[2*m-1]==C*x)==(r==r0)
  eq+=r==r0;checks+=1
print(checks,eq)
