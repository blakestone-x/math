from pathlib import Path
from math import gcd
exec(Path(__file__).with_name('bell.py').read_text().split('for d in range')[0])
def primes(n):
 ans=[];p=2
 while p*p<=n:
  if n%p==0:
   ans.append(p)
   while n%p==0:n//=p
  p+=1
 if n>1:ans.append(n)
 return ans
for d in list(range(1,11))+[12,18,24,25,27,32,36,49,54,64,75,81]:
 ps=[p for p in primes(d)if p>=5];R=1
 for p in ps:R*=p
 expected=(d if d%2==0 else 2*d)//R
 N=max([7]+[p*(p-1)+3 for p in ps]);a=coefficients(d,N,2*d)
 actual=2*d
 for n in range(1,N+1):actual=gcd(actual,a[n]-n)
 assert actual==expected
 print('PASS finite exact gcd certificate','d',d,'N',N,'G',actual)
print('PASS all gcd certificates; infinite theorem is in proof.md and ternary-proof.md')
