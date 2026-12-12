from fractions import Fraction as F
from math import isqrt
from itertools import product
from collections import Counter
def hist(j,m):
 h=[1]+[0]*(m-1); sq=Counter(x*x%m for x in range(m))
 for _ in range(j):
  h=[sum(v*h[(t-x)%m] for x,v in sq.items()) for t in range(m)]
 return h
def p(j):
 r=[F(z,8**j) for z in hist(j,8)];u=F(1,2**j)
 return (r[7]+r[4]/4+r[0]/12-u/6)/(1-u)
def four(n):
 while n and n%4==0:n//=4
 return n%8==7
for j in range(3,11):
 a=p(j);h=hist(j,512);lo=0;unknown=0
 for t,count in enumerate(h):
  if t%128==0:unknown+=count
  elif four(t):lo+=count
 assert F(lo,512**j)<=a<=F(lo+unknown,512**j)
 print('length',j,'four-square frequency',a,'bracket width',F(unknown,512**j))
assert p(3)==0 and p(4)==F(3,20)
# Independent direct ordered tuple enumeration for low modulus.
for j in (3,4,5):
 h=Counter(sum(x*x for x in v)%8 for v in product(range(8),repeat=j))
 assert [h[t] for t in range(8)]==hist(j,8)
N=10**5
g=[0]*(N+1)
for i in range(1,N+1):g[i]=1+g[i-isqrt(i)**2]
two={x*x+y*y for x in range(isqrt(N)+1) for y in range(isqrt(N-x*x)+1)}
pairs=Counter()
for i in range(1,N+1):
 l=1 if isqrt(i)**2==i else 2 if i in two else 4 if four(i) else 3
 pairs[g[i],l]+=1
ex=Counter()
for (j,l),cnt in pairs.items():ex[j-l]+=cnt
assert ex[0]==26394 and sum(ex.values())==N
print('exact excess counts through',N,dict(sorted(ex.items())))
