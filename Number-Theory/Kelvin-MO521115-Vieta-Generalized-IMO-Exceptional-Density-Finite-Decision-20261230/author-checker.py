from math import isqrt
from functools import lru_cache
@lru_cache(None)
def parts(P,lo=2):
 if P==1:return ((),)
 if P<lo:return ()
 ans=[(P,)]
 for d in range(lo,isqrt(P)+1):
  if P%d==0:ans.extend((d,)+r for r in parts(P//d,d))
 return tuple(ans)
def test(n):
 M=2*n-3; reachable={0}
 for _ in range(n-1):
  reachable={a+b*b for a in reachable for b in range(1,isqrt(M-a)+1)}
 tested=0; pcount=0; examples=[]
 for k in range(1,M+1):
  if k in reachable:continue
  for P in range(1,M//k+1):
   if k*P<=2:continue # n>=5
   for z in parts(P):
    if len(z)>n-2:continue
    C=n-2-len(z)+sum(a*a for a in z); pcount+=1
    if C<k:continue
    for b in range(max(z,default=1),isqrt((C-k)//(k*P-2))+1):
     tested+=1; f=k*P*b; D=f*f-4*(b*b+C-k)
     if D<0:continue
     d=isqrt(D)
     if d*d==D and (f-d)%2==0 and (f-d)//2>=b:
      a=(f-d)//2;assert a*a+b*b+C==k*(a*b*P+1)
      examples.append((k,z,b,a))
 print(n, 'bad_k',sorted(set(range(1,M+1))-reachable),'Ppatterns',pcount,'bchecks',tested,'counterexamples',examples[:10])
for n in [5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]:test(n)

