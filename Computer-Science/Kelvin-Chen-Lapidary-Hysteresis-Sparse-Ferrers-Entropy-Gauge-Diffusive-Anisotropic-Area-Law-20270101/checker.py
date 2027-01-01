from functools import lru_cache
from fractions import Fraction as F
from math import ceil,log2
def part(n,k=None):
 if n==0:yield ();return
 if k is None:k=n
 for a in range(min(k,n),1-1,-1):
  for p in part(n-a,a):yield (a,)+p
def tr(h):return tuple(sum(x>=j for x in h) for j in range(1,max(h,default=0)+1))
@lru_cache(None)
def Q(t,h):
 if not h or sum(h)<=1:return True
 if t<=0 or sum(h)>1<<t:return False
 for j in range(len(h)+1):
  if Q(t-1,h[:j]) and Q(t-1,tr(h[j:])):return True
 return False
@lru_cache(None)
def T(h):
 t=0
 while not Q(t,h):t+=1
 return t
count=slack=0;mx=0
for n in range(1,21):
 for h in part(n):
  a,b=len(h),h[0];r=max(T((v,)*i) for i,v in enumerate(h,1));t=T(h)
  groups=a.bit_length()
  assert r<=t<=r+2*(groups-1).bit_length()
  mx=max(mx,t-r);count+=1
  P=max(i*v for i,v in enumerate(h,1))
  sx=sum(v<b for v in h);sy=sum(v<a for v in tr(h))
  for lam in [F(1,7),F(1,2),F(1),F(3,2),F(5)]:
   z=sx/lam+lam*sy
   assert n<=P or F((n-P)**2)<=P*z*z
   slack+=1
print('PASS',count,'Ferrers diagrams area<=20;',slack,'exact anisotropic corner-charge checks; largest observed cost-minus-inscribed-rectangle',mx)
