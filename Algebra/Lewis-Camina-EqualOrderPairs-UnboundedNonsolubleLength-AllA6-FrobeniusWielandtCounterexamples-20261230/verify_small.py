from collections import deque,Counter
from math import lcm
from itertools import product
# F9 via a+bi, i^2=-1; elements indexed a+3*b.
def add(x,y):return (x%3+y%3)%3+3*((x//3+y//3)%3)
def mul(x,y):
 a,b=x%3,x//3;c,d=y%3,y//3
 return (a*c-b*d)%3+3*((a*d+b*c)%3)
def powf(x,k):
 r=1
 for i in range(k):r=mul(r,x)
 return r
def inv(x):
 assert x;return powf(x,7)
def comp(a,b):return tuple(a[i] for i in b)
def order(a):
 seen=set();n=1
 for x in range(len(a)):
  if x not in seen:
   y=x;k=0
   while y not in seen:
    seen.add(y);k+=1;y=a[y]
   n=lcm(n,k)
 return n
def powp(p,k):
 r=tuple(range(len(p)))
 for _ in range(k):r=comp(r,p)
 return r
# Generate PSL_2(9) from elementary translations and projective inversion.
gen=[tuple([add(x,y) for x in range(9)]+[9]) for y in [1,3]]
gen.append(tuple([9]+[mul(2,inv(x)) for x in range(1,9)]+[0]))
identity=tuple(range(10));seen={identity};q=deque([identity])
while q:
 a=q.popleft()
 for b in gen:
  c=comp(a,b)
  if c not in seen:seen.add(c);q.append(c)
assert len(seen)==360
s=next(x for x in range(1,9) if powf(x,4)==2 and powf(x,8)==1)
alpha=tuple([mul(s,powf(x,3)) for x in range(9)]+[9])
assert order(alpha)==4 and alpha not in seen and powp(alpha,2) in seen
coset=Counter(order(comp(a,alpha)) for a in seen)
assert set(coset)=={4,8}
beta=tuple([10+x for x in range(10)]+list(alpha))
assert order(beta)==8
assert powp(beta,4)==tuple(list(powp(alpha,2))+[10+x for x in powp(alpha,2)])
# Odd cosets of S^2 <beta> over S^2, direct permutation orders.
hist=Counter()
for a,b in product(seen,repeat=2):
 g=tuple(list(a)+[10+x for x in b])
 for j in (1,3):
  hist[order(comp(g,powp(beta,j)))]+=1
assert hist=={8:129600,16:129600}
print('PSL2(9) via projective generators:',len(seen))
print('outer coset orders:',dict(sorted(coset.items())))
print('radical-free H order:',4*len(seen)**2)
print('full odd cosets actual permutation order histogram:',dict(sorted(hist.items())))
print('PASS')
