#!/usr/bin/env python3
"""Exact ordinary-prime-filter q=3 unitary Weil boundary checks.
Standard library only; integer formal coefficients and rational final sums.
"""
from itertools import product
from math import prod
from fractions import Fraction

Q = [0] + [3**k - (-1)**k for k in range(1, 15)]

def factor(n):
    out = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out

fac = [{}] + [factor(x) for x in Q[1:]]
phi = {1: 1, 2: 1, 4: 2}

def profiles(n):
    primes = sorted(set().union(*(set(y) for y in fac[:n+1])))
    for bits in product([0, 1], repeat=len(primes)):
        pi = {p for p, b in zip(primes, bits) if b}
        A = [0] + [prod(p**v for p, v in f.items() if p in pi)
                   for f in fac[1:n+1]]
        yield pi, A

def series(A, P, t, n):
    """Return C,F through rank n. t is determinant character exponent mod4."""
    a = A[1]
    lc = [0]*(n+1)
    lf = [0]*(n+1)
    for j in range(1, min(P,n)+1):
        for k in range(1, n//j+1):
            l = j*k
            # The unitary norm is onto Omega, hence onto the pi-part.
            X = A[k] if j*t % a == 0 else 0
            lc[l] += j*X
            lf[l] += j*((Q[k]-X) if l%2 else ((-1)**k*Q[k]+X))
    C, F = [1], [1]
    for i in range(1, n+1):
        c = sum(lc[j]*C[i-j] for j in range(1,i+1))
        f = sum(lf[j]*F[i-j] for j in range(1,i+1))
        assert c%i == 0 and f%i == 0
        C.append(c//i)
        F.append(f//i)
    return C,F

def pair_checks(r):
    mins = [None,None]
    counts = [0,0]
    for pi,A in profiles(2*r):
        for P in [1,2*r]: # 1 or infinity for these coefficients
            ss = [series(A,P,t,2*r) for t in range(4)]
            for t0 in range(4):
                C0,F0 = ss[t0]
                for t in sorted({t0,2*t0%4}):
                    C,F = ss[t]
                    if 2 in pi:
                        i = 0
                        margin = F0[2*r]-3*F[r]
                    elif P > 1:
                        i = 1
                        margin = F0[2*r]-C0[2*r]-2*(F[r]+C[r])
                    else:
                        continue
                    assert margin >= 0, (r,pi,P,t0,t,margin)
                    mins[i] = margin if mins[i] is None else min(mins[i],margin)
                    counts[i] += 1
    return counts,mins

def full_checks(n):
    count, zeros = 0,0
    minimum = None
    for pi,A in profiles(n):
        a = A[1]
        for P in [1,n]:
            ss = [series(A,P,t,n) for t in range(4)]
            # d=|D|, z=|Z|, k=scalar Fourier exponent, t=twist exponent.
            for d,z,k,t in product([1,2,4],[1,2,4],range(4),range(4)):
                if (d*n)%z or (n*t-k)%z:
                    continue # central subgroup membership and descent
                zp = z if a == 4 else 1
                total = Fraction()
                for e in [1,2,4]:
                    if n%e or zp%e:
                        continue
                    assert k%e == 0
                    N = n//e
                    for h in [1,2,4]:
                        if (4//d)%h or N%h or (P == 1 and h > 1):
                            continue
                        r = N//h
                        for lam in range(0,4,d):
                            theta = ((t+lam)*h)%4
                            C,F = ss[theta]
                            ab, mb, kb = a//e, 4//e, k//e
                            if (kb-theta*r)%ab:
                                continue
                            bb = (mb-ab) if kb%mb==0 else (-ab if kb%ab==0 else 0)
                            W = Fraction(ab*F[r]+(-1)**r*bb*C[r],mb)
                            sign = (-1)**((e-1)*N*(t+lam)+n-r)
                            total += phi[e]*phi[h]*sign*W
                total /= zp*(4//d)
                assert total >= 0 and total.denominator == 1, (n,pi,P,d,z,k,t,total)
                count += 1
                zeros += total == 0
                minimum = total if minimum is None else min(minimum,total)
    return count,minimum,zeros

if __name__ == "__main__":
    for r in [3,5,7]:
        counts,mins = pair_checks(r)
        print("PAIR",r,"counts",counts,"minima",mins)
    for n in [2,4,8]:
        count,minimum,zeros=full_checks(n)
        print("FULL",n,"count",count,"minimum",minimum,"zeros",zeros)
    print("ALL EXACT CHECKS PASS")

