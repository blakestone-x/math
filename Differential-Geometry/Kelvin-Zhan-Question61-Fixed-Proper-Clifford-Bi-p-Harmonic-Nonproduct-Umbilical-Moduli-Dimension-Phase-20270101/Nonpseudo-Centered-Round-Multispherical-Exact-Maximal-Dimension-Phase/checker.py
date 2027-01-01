from fractions import Fraction as F
from itertools import product
def comp(n,k):
 if k==1: yield (n,); return
 for i in range(n+1):
  for t in comp(n-i,k-1):yield (i,)+t
def fixture(k,l,p):
 N=k+l
 actual=0
 for m in range(3,max(l-1,N-3)+1):
  for e,f,t,E,G,T in comp(m,6):
   d=e+f+t; D=E+G+T
   if not (d and D and d!=D and t+T):continue
   if e+(e>0)+t+(t>0)+E+(E>0)+T+(T>0)>k+1:continue
   if f+(f>0)+t+(t>0)+G+(G>0)+T+(T>0)>l+1:continue
   a=1+(p-2)*F(k,N)
   low=(p-2)*F(e+E,m)+F(e,d)+F(E,D)
   high=(p-2)*F(e+E+t+T,m)+F(e+t,d)+F(E+T,D)
   if low<a<high:actual=m; break
 if k==1:pred=l-1 if l>=4 and p>2 else 0
 elif k==2:
  if p>2:pred=0 if l==3 else 3 if l==5 else l-1
  else:pred=l-1 if l>=5 else 0
 elif p<2:pred=N-3
 else:pred=max([l-1]+[m for m in range(l,N-2) if (p-2)*(F(k,N)-F(k-1,m))*(m-1)<k-2])
 return actual,pred
P=[F(11,10),F(3,2),F(19,10),F(21,10),F(3),F(10),F(100),F(1000)]
n=0
for k in range(1,7):
 for l in range(k+1,13):
  pset=P.copy()
  if k>=3 and l>2*k:
   N=k+l
   threshold=2+F((k-2)*N*(N-3),(N-4)*(l-2*k))
   pset.extend([threshold-F(1,100),threshold,threshold+F(1,100)])
  for p in pset:
   a,b=fixture(k,l,p)
   assert a==b,(k,l,p,a,b)
   n+=1
print(n,'exact rational fixtures passed')
