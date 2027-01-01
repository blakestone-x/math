from fractions import Fraction as Q
from itertools import product
from math import factorial,floor,ceil
# Exact rational Machin bounds, atan alternating series
def atanpartial(a,n):return sum((-1)**j*Q(1,(2*j+1)*a**(2*j+1)) for j in range(n))
piL=Q(314159,100000);piU=Q(314160,100000)
mlo=16*atanpartial(5,12)-4*atanpartial(239,11)
mhi=16*atanpartial(5,11)-4*atanpartial(239,12)
assert piL<mlo<mhi<piU
def cos_partial(x,n):return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(n+1))
def gamma_bounds(lo,hi):
 assert 0<=lo<=hi<=Q(1,2)
 upper=2+2*cos_partial(2*piL*lo,10)
 lower=0 if hi==Q(1,2) else 2+2*cos_partial(2*piU*hi,9)
 return max(0,floor(10000*lower)),min(40000,ceil(10000*upper))
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c
def bern(box):
 k=len(box);D=20000;grid={}
 for z in product(range(3),repeat=k):
  p=[1]
  for i,e in enumerate(z):
   lo,hi=box[i];gamma=(2*lo,lo+hi,2*hi)[e]
   p=mul(p,[D,2*D,3*D-gamma,2*D,D])
  grid[z]=p+[p[j]**2-p[j-1]*p[j+1] for j in range(1,len(p)-1)]
 for i in range(k):
  for rest in product(range(3),repeat=k-1):
   a=rest[:i]+(0,)+rest[i:];b=rest[:i]+(1,)+rest[i:];c=rest[:i]+(2,)+rest[i:]
   l,m,h=grid[a],grid[b],grid[c]
   grid[a]=[2*x for x in l];grid[c]=[2*x for x in h];grid[b]=[4*x-y-z for x,y,z in zip(m,l,h)]
 return min(min(v)for v in grid.values())
for p in range(16):
 box=[gamma_bounds(Q(p,128)+h*(Q(1,8)-Q(1,800)),Q(p+1,128)+Q(h,8)) for h in range(4)]
 mn=bern(box)
 print(p,box,mn)
 assert mn>=0
print('PASS all 16 angle-boxes')
def add(*ps):
 out=[0]*max(len(p)+s for p,s in ps)
 for p,s in ps:
  for i,x in enumerate(p):out[i+s]+=x
 while len(out)>1 and not out[-1]:out.pop()
 return out
def lc(a):return min(a)>0 and all(a[i]**2>=a[i-1]*a[i+1] for i in range(1,len(a)-1))
a,b=[1],[0]
for d in range(1,801):
 a,b=add((a,1),(a,2),(b,1)),add((a,0),(b,0))
 assert lc(b)
print('PASS all E powers 1..800')
