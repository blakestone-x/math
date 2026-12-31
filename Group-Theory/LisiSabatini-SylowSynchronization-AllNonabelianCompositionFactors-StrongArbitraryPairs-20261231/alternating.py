from fractions import Fraction as F
from math import factorial
from functools import lru_cache

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

@lru_cache(None)
def power_poly(p,r):
    if r==0:return [1]
    if r==1:return [1,p-1]
    a=[1]
    for i in range(p):a=mul(a,power_poly(p,r-1))
    a[-1]+=(p-1)*p**(p**(r-1)-1)
    return a

def count(n,p):
    a=[1];r=0
    while n:
        for _ in range(n%p):a=mul(a,power_poly(p,r))
        n//=p;r+=1
    return a

def isprime(p):
    return p>=2 and all(p%i for i in range(2,p))

bad=[]
for n in range(5,41):
    result=F(0)
    for p in range(2,n+1):
        if not isprime(p):continue
        result+=sum((F(a*a*p**j*factorial(j)*factorial(n-p*j),factorial(n))
                     for j,a in enumerate(count(n,p)) if j and (p!=2 or j%2==0)),F(0))
    print(f"A{n}: {result}")
    if result>=1:bad.append(n)
assert bad==[5,6,8,9],bad
print("PASS only alternating exceptional degrees:",bad)
