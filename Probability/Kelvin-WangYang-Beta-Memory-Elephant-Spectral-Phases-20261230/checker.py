from fractions import Fraction as F
import mpmath as mp
import itertools
mp.mp.dps=60
def m(q):return mp.mpf(q.numerator)/q.denominator
def poly_mul(p,c):
 a=[F(0)]*(len(p)+1)
 for i,x in enumerate(p): a[i]+=c*x;a[i+1]+=x
 return a
def routh(p):
 p=p[::-1];n=len(p)-1;w=(n+2)//2
 A=[[F(0)]*w for _ in range(n+1)]
 A[0][:len(p[0::2])]=p[0::2]
 A[1][:len(p[1::2])]=p[1::2]
 for i in range(2,n+1):
  if not A[i-1][0]:return None
  for j in range(w-1):
   A[i][j]=(A[i-1][0]*A[i-2][j+1]-A[i-2][0]*A[i-1][j+1])/A[i-1][0]
 if not all(row[0] for row in A):return None
 return sum((A[i][0]>0)!=(A[i+1][0]>0) for i in range(n))
def thresholds(cs,H1):
 cc=list(map(m,cs));norm=m(H1);n=len(cs);out={}
 for j in range(1,(n-1)//2+1):
  angle=j*mp.pi
  if 2*j>=n:continue
  lo=mp.mpf(0);hi=mp.mpf(1)
  while sum(mp.atan(hi/c) for c in cc)<=angle:hi*=2
  for k in range(200):
   mid=(lo+hi)/2
   if sum(mp.atan(mid/c) for c in cc)<angle:lo=mid
   else:hi=mid
  y=(lo+hi)/2;out[j]=mp.fprod(mp.sqrt(c*c+y*y) for c in cc)/norm
 return out
us=[F(3,4),F(1),F(3,2),F(2),F(3)]
cases=[((u,v),) for u in us for v in range(1,13)]
cases += [((us[i],v),(us[j],w)) for i in range(5) for j in range(i,5) for v in range(1,5) for w in range(1,5)]
cases += [tuple((F(1),1) for _ in range(n)) for n in range(3,25)]
cases += [tuple((F(3,4),2) for _ in range(n)) for n in range(2,13)]
tests=skip=high=0
for case in cases:
 cs=[u-F(1,2)+j for u,v in case for j in range(v)]
 H1=F(1)
 for u,v in case:
  for j in range(v):H1*=u+j
 p=[F(1)]
 for c in cs:p=poly_mul(p,c)
 b=thresholds(cs,H1)
 for a in [F(k,20) for k in range(-19,20) if k]:
  if a>0 and a==p[0]/H1:skip+=1;continue
  if any(abs(m(abs(a))-v)<mp.mpf('1e-40') for v in b.values()):skip+=1;continue
  pred=(int(a>0 and a>p[0]/H1)+2*sum(m(abs(a))>v for j,v in b.items() if (j%2==0)==(a>0)))
  pp=p[:];pp[0]-=a*H1
  actual=routh(pp)
  if actual is None:skip+=1;continue
  if actual!=pred:raise SystemExit(f'FAIL {case},a={a}: {actual} vs {pred}')
  tests+=1;high=max(high,pred)
print(f'cases={len(cases)}; exact rational Routh checks={tests}; boundary/zero-pivot skipped={skip}; max counted roots={high}; PASS')
