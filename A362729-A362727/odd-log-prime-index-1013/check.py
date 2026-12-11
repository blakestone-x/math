#!/usr/bin/env python3
# Python 3.8+, standard library only. Exact, no network or external data.
from math import comb, factorial, isqrt
from fractions import Fraction as Q

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def apery(n):
    return sum(comb(n,k)**2*comb(n+k,k) for k in range(n+1))
def bases(N):
    A=[1,3]
    for n in range(1,N):
        u=(11*n*n+11*n+3)*A[n]+n*n*A[n-1]
        assert u%(n+1)**2==0
        A.append(u//(n+1)**2)
    out=[]
    for s in (0,1):
        b=[0]
        for n in range(1,N+1):
            u=2*A[n]-A[n-1] if s==0 else A[n]+2*A[n-1]
            assert u%5==0
            b.append(u//5)
        out.append(b)
    return A,out

def diagonal(b,N):
    c=[1]
    for k in range(1,N+1):
        u=2*N*sum(b[j]*c[k-j] for j in range(1,k+1,2))
        assert u%k==0
        c.append(u//k)
    return c[N]

def product_exp(b,N):
    # Independent truncated product of exp(2N b_j x^j/j).
    c=[Q(1)]+[Q(0)]*N
    for j in range(1,N+1,2):
        e=[Q(1)]
        for k in range(1,N//j+1): e.append(e[-1]*Q(2*N*b[j],j*k))
        d=[Q(0)]*(N+1)
        for r in range(N+1):
            for k in range((N-r)//j+1): d[r+j*k]+=c[r]*e[k]
        c=d
    return c[N]

def residue(q,m): return q.numerator*pow(q.denominator,-1,m)%m
A,bs=bases(199)
for n in range(200): assert A[n]==apery(n)
# Check the OEIS base identifications against independent binomial sums.
for n in range(1,200):
    assert bs[0][n]==sum(comb(n-1,k)*comb(n,k)*comb(n+k,k) for k in range(n))
    assert bs[1][n]==sum(comb(n-1,k)*comb(n,k)*comb(n+k-1,k) for k in range(n))
print('Apéry recurrence/binomial and both base identities: all indices 1..199 PASS')
for name,b in zip(('A362729','A362727'),bs):
    tests=0
    for p in range(7,200):
        if not prime(p):continue
        value=diagonal(b,p)
        assert (value-2)%(p**3)==0
        S=sum((Q(b[i]*b[j]*b[p-i-j],i*j*(p-i-j)) for i in range(1,p,2) for j in range(1,p-i,2)),Q(0))
        predicted=2*b[p]+Q(4*p**3,3)*S
        assert residue(Q(value)-predicted,p**5)==0
        if p<=43:assert product_exp(b,p)==value
        tests+=1
    print(name, 'prime-index and mod-p^5 defect:',tests,'primes 7..199 PASS; independent exponential product p<=43 PASS')
    for p in (3,5):
        for n in (1,2):
            d=diagonal(b,p*n)-diagonal(b,n)
            print(name,'boundary p,n=',p,n,'residue mod p^3=',d%(p**3))
    print(name,'first five',[diagonal(b,n) for n in range(1,6)])
print('ALL ASSERTIONS PASSED; no higher-depth/general-multiplier theorem asserted')
