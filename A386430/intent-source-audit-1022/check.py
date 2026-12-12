# Python >=3.8, standard library only. Exact replay of a previously published witness.
from math import isqrt, prod

def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def nextp(p):
 q=p+1
 while not prime(q):q+=1
 return q

def valuation(n,p):
 e=0
 while n%p==0:e+=1;n//=p
 return e
F={3:2,5:2,13:2,29:2,37:2,61:1}
SF={2:1,3:2,7:1,13:2,31:2,61:1,67:2}
assert all(prime(p) for p in set(F)|set(SF))
k=prod(p**e for p,e in F.items())
s=prod(sum(p**i for i in range(e+1)) for p,e in F.items())
assert k==2670536398725 and s==5603509051686
assert s==prod(p**e for p,e in SF.items())
allowed={nextp(p) for p in F}
assert allowed=={5,7,17,31,41,67}
for p in SF:
 if p!=2 and p not in allowed:
  assert valuation(k,p)==valuation(s,p)
  print('constrained odd prime',p,'matching valuation',valuation(k,p))
assert k%2==1 and s%4==2 and s!=2*k
print('k',k,'sigma(k)',s,'2k',2*k)
print('Intended PARI predicate PASS; sigma mod4=2; not perfect')
assert valuation(k,2)==0 and valuation(s,2)==1 and 2 not in allowed
print('Literal all-prime predicate FAILS at p=2, as also for listed term k=3')
print('Known A387160 witness transfers; no novelty claim')
