"""Independent exact power-law full-CDF tests, stdlib only, Python 3.10+.

Costs have F(y)=p y^d on [0,1], b=1.  Literal integration for the n
least costs uses the maximum on a simplex.  Mixture CDF instead integrates
negative powers of a sum of bounded iid variables by a Laplace transform.
"""
from fractions import Fraction as F
from math import factorial as f, comb
from functools import cache

if not __debug__:
    raise RuntimeError("assertions must be enabled")

@cache
def power(a, j):
    if not j: return (1,)
    b=power(a,j-1)
    c=[0]*(len(a)+len(b)-1)
    for t,x in enumerate(a):
        for r,y in enumerate(b): c[r+t]+=x*y
    return tuple(c)

@cache
def simplex_max(n,d,q):
    # Unnormalized integral of max_i(y_i)^q * prod_i(y_i^(d-1))
    # over the unit n-simplex. For q>0 integrate P(max>h);
    # inclusion-exclusion, shift j coordinates down by h, then
    # integrate the remaining powers over sum <=1-jh.
    if not q:return F(f(d-1)**n,f(n*d))
    a=tuple(comb(d-1,t)*f(d-1-t) for t in range(d))
    s=0
    for j in range(1,n+1):
        coeff=(-1)**(j+1)*comb(n,j)*f(d-1)**(n-j)
        s+=coeff*sum(F(x*f(q+t-1),j**(q+t)) for t,x in enumerate(power(a,j)))
    return s*q/f(q+n*d)

@cache
def inverse_H(n,d,L):
    # E[H^{-L}] via Mellin integral t^(L-1)e^(-t)
    # times (d! t^(-d) (1-e^(-t) sum_{i<d} t^i/i!))^(n-1)
    a=tuple(F(1,f(t)) for t in range(d))
    u=L-d*(n-1)
    assert u>0
    s=0
    for j in range(n):
        s+=(-1)**j*comb(n-1,j)*sum(x*F(f(u+t-1),(j+1)**(u+t))
                              for t,x in enumerate(power(a,j)))
    return s*F(f(d)**(n-1),f(L-1))

def exacts(n,d,k,p):
    # Literal sorted prefix vs beta-binomial integral
    s=t=0
    for j in range(k-n+1):
        coeff=(-1)**j*comb(k-n,j)*comb(k,n)*p**(n+j)
        s+=coeff*d**n*simplex_max(n,d,d*j)
        t+=coeff*n*inverse_H(n,d,d*(n+j))/(n+j)
    assert s==t and 0<=s<=1
    return s

count=0
for d in range(1,8):
    for n in range(1,10):
        for p in (F(1),F(5,7),F(1,4),F(2,31)):
            prev=0
            stages=[F(1)]+[F(0)]*n
            for k in range(1,n+11):
                if d==1:
                    nxt=[F(0)]*(n+1)
                    for j,v in enumerate(stages):
                        r=p/(j+1) if j<n else 0
                        nxt[j]+=v*(1-r)
                        if j<n:nxt[j+1]+=v*r
                    stages=nxt
                if k<n:continue
                s=exacts(n,d,k,p)
                assert s>=prev
                if d==1:assert s==stages[n]
                prev=s
                count+=1
print('exact prefix CDFs',count,'of which uniform third-law checks',count//7)
print('sample (n=3,d=2,k=7,p=5/7)',exacts(3,2,7,F(5,7)))
print('PASS')
