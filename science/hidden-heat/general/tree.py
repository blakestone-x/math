"""Arithmetic and construction checks for Appendix A. Standard library only."""
from fractions import Fraction as F
from math import isqrt, log, sqrt, ceil

def sizes(N):
    k=1
    while k**3<N: k+=1
    H=(N//k+1).bit_length()-1
    R=N-k*(2**H-1)
    d,r=divmod(R,2**(H-1))
    assert d<2*k
    m=[]
    for j in range(H):
        count=k+(d if j==H-1 else (r>>j)&1)
        m.extend([1<<j]*count)
    assert sum(m)==N and len(m)<=(H+2)*k+H
    S=0
    for i,x in enumerate(m):
        if i:
            assert x in (m[i-1],2*m[i-1])
        if x>1: assert k*x<=2*S
        S+=x
    return m

def root(x,upper):
    b=10**12
    return F(isqrt(x*b*b)+upper,b)

def edge(x,d,up):
    a,b,c=[root(t,up) for t in (x,x-1,x+d)]
    return a*(a+b)*(a+c)*(b+c)/(d*(d+1))

def constants():
    for d,lo,hi,cap in [(1,1,11,483),(2,6,12,200)]:
        assert edge(lo,d,0)>1 and edge(hi,d,1)<cap
    K=2**32
    assert (F(1,240)-F(1,256))**2 > F(162,K)
    assert (9-F(1932,240))*(1-F(2,K))/2>F(1,256)
    assert F(1932,240)<9
    # Bound log(2) by the atanh series at 1/3 with a geometric tail.
    L=sum(F(2,(2*j+1)*3**(2*j+1)) for j in range(20))
    U=L+F(9,4*41*3**41)
    low=sum((root(x,0)-root(x-1,1))**2 for x in range(7,13))
    high=sum((root(x,1)-root(x-1,0))**2 for x in range(7,13))
    assert F(249922097,10**9)<low/U<high/L<F(249922098,10**9)
    print('Fixed-range coefficient between 0.249922097 and 0.249922098. Edge bounds passed.')

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    for i in range(1,10001): sizes(i)
    for j in range(4,10):
        for off in (-1,0,1): sizes(10**j+off)
    print('Dyadic construction checked for 1 through 10000 and around powers of ten through a billion.')
    constants()

