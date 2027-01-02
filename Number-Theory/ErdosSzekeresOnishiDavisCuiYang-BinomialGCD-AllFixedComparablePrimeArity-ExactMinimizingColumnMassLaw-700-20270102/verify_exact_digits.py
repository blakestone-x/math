from itertools import combinations
from math import prod, gcd
from fractions import Fraction
def no_div(n,k,p):
    while n or k:
        if k%p>n%p: return False
        n//=p;k//=p
    return True
def direct(ps):
    n=prod(ps)
    out=[]
    for k in range(2,n//2+1):
        g=prod(p for p in ps if not no_div(n,k,p))
        if g==ps[0]:out.append(k)
    return out
def exact_digit(ps):
    p1=ps[0];Q=prod(ps[1:]);r=len(ps)
    out=[]
    for l in range(1,p1//2+1):
        valid=True
        for p in ps[1:]:
            u=l*Q//p;v=p1*Q//p
            for h in range(1,r+1):
                # Digit from exact fractional-part formula in h-th phase.
                if (u%p**h)//p**(h-1)>(v%p**h)//p**(h-1):
                    valid=False;break
            if not valid:break
        if valid:out.append(Q*l)
    return out
primes=[3,5,7,11,13,17,19]
count=0;ncols=0;maxn=0
for r in (3,4,5):
    for ps in combinations(primes,r):
        n=prod(ps)
        if n>75000: continue
        a=direct(ps);b=exact_digit(ps);assert a==b,(ps,a,b)
        maxn=max(maxn,n);count+=1;ncols+=n//2-1
print(f"PASS {count} tuples, {ncols} nontrivial columns, largest n={maxn}")
exact=0;ecols=0
for r in (3,4,5):
    for ps in combinations(primes,r):
        n=prod(ps)
        if n>5000:continue
        c=1;out=[]
        for k in range(1,n//2+1):
            c=c*(n-k+1)//k
            if k>=2 and gcd(n,c)==ps[0]:out.append(k)
        assert out==exact_digit(ps),(ps,out,exact_digit(ps))
        exact+=1;ecols+=n//2-1
print(f"PASS exact integer binomial recurrence {exact} tuples, {ecols} columns")
