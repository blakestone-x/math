from functools import lru_cache
from math import gcd

exceptions = (3, 7, 13, 15, 27, 29, 31, 53, 57, 59, 61, 63, 107, 123, 127)

evaluated=0

@lru_cache(maxsize=20000)
def find(num, den, k, lo):
    global evaluated
    evaluated+=1
    if k == 0:
        return () if num == den else None
    if num <= den*(1<<k):
        return None
    if k >= 2:
        lo=max(lo,den*(1<<(k-1))//(num-den*(1<<k))+1)
    if k == 1:
        t, rem = divmod(den, num-2*den)
        return (t,) if rem == 0 and t >= lo else None
    def enough(t):
        return den*pow(2*t+1,k) >= num*pow(t,k)
    if not enough(lo):
        return None
    left,right=lo,2*lo
    while enough(right):
        left,right=right,2*right
    while left+1<right:
        m=(left+right)//2
        if enough(m):
            left=m
        else:
            right=m
    for t in range(lo,left+1):
        a,b=num*t,den*(2*t+1)
        g=gcd(a,b)
        sub=find(a//g,b//g,k-1,t)
        if sub is not None:
            return (t,)+sub
    return None

def count(n):
    for k in range(n.bit_length()):
        p=find(n,1,k,2)
        if p is not None:
            return p
    return None

computed=tuple(n for n in exceptions if count(n) is None)
assert computed == exceptions, computed
print('Exact nonrepresentability for all 15 proposed exceptions:',computed)
print('Exact rational state evaluations:',evaluated)
