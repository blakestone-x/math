from math import comb,gcd
from itertools import combinations,product
def check(k,h):
 mx=k+h-1-int(k==7 and h%2==0)
 high=[]
 for j in range(k+1):
  t=k+h-j
  if not 0<=t<j:continue
  for f in range(t+1):
   for b in range(t-f+1):
    a=t-b-f
    if 2*j+a+2*b<=2*k+h:continue
    trial=max((2 if k==7 else 1)*a+2*f, -1 if (k==7 and a>0) else j-int(j<k)+a+2*f)
    assert trial<=mx
    if trial==mx:high.append((j,a,b,f))
 if k==7:
  f=(h-1)//2
  assert high==[(k,0,h-f,f)]
 else:assert high==[(k,h-2*f-1,f+1,f) for f in range((h+1)//2)]
 return high
cases=0
for k in range(7,60,2):
 for h in range(1,k):
  for j,a,b,f in check(k,h):
   T=comb(k,b)*comb(k,f)*comb(2*k,a)
   J=comb(k//2,b//2)*comb(k//2,f//2)*(0 if a%2 else comb(k,a//2))
   assert not T%k and not (T+k*J)%(2*k)
   if k>11: continue
   total=0
   for sig,step in product((-1,1),range(k)):
    fixed=1
    for r,c in [(b,1),(f,1),(a,2)]:
     n0=k*c
     if sig<0:
      v=sum((2*i-step*c+(1 if c==2 else 0))%n0==0 for i in range(n0))
      fixed*=sum(comb(v,d)*comb((n0-v)//2,(r-d)//2) for d in range(min(v,r)+1) if not (r-d)%2)
     else:
      g=gcd(k,step); order=k//g
      fixed*=0 if r%order else comb(c*g,r//order)
    total+=fixed
   assert total==T+k*J
   cases+=1
print('Sharp envelopes through k=59; Burnside checks through k=11:',cases)
