#!/usr/bin/env python3
"""Exact small boundary count and independent integer-coefficient checks."""
from fractions import Fraction
from math import comb

H, B = 10, 30
M = 3**H
VAL = [None] + [0] * (M - 1)
for i in range(3, M, 3):
    VAL[i] = 1 + VAL[i // 3]

def certificate():
    counts = dict(pass_=0, unresolved=0, fails=0)
    for d in range(0, M, 3):
        resolved, status = True, 'pass_'
        for e in (0, 1):
            n = 2*d + e
            left = right = 0
            for k in range(1, B+1):
                z = 2*k
                left_top = (2*n-z+2, 2*n-z+1, k, k)
                left_bottom = (n-z+2, n-z+1, n-k+1, n-k+1)
                right_top = (d+k+e, z+e, z-1+e)
                right_bottom = (d-k+1, d-k+1, 2*d+z-1+2*e)
                terms = [[VAL[x % M] for x in y] for y in
                         (left_top, left_bottom, right_top, right_bottom)]
                if any(None in vals for vals in terms):
                    status, resolved = 'unresolved', False
                    break
                a,b,c,f = (sum(row) for row in terms)
                left += a-b
                right += c-f
                if max(left, right) >= k:
                    status, resolved = 'fails', False
                    break
            if not resolved:
                break
        counts[status] += 1
    assert counts == {'pass_': 18177, 'unresolved': 48, 'fails': 1458}
    return counts

def vp(x):
    assert x
    v=0
    while x%3==0:
        x//=3
        v+=1
    return v

def direct(n):
    d,e = divmod(n,2)
    assert d%3==0
    def coeff(j):
        return comb(n,j)**2 * comb(2*n-2*j,n)
    v0,vd = vp(coeff(0)),vp(coeff(d))
    for k in range(1,min(d,30)+1):
        L = sum(vp(2*n-i)-vp(n-i) for i in range(2*k))-2*vp(comb(n,k))
        R = (sum(vp(d+i+e)-2*vp(d-i+1)-vp(2*d+2*i-1+2*e)
                 for i in range(1,k+1)) + sum(vp(j) for j in range(1,2*k+e+1)))
        assert L == v0-vp(coeff(k)),(n,k,L)
        assert R == vd-vp(coeff(d-k)),(n,k,R)

if __name__ == '__main__':
    for d in range(3,121,3):
        for e in (0,1):
            direct(2*d+e)
    for t in range(2,13,2):
        for c in (2,3):
            direct((1<<t)+c)
    m=31
    L=3*Fraction(1,3**(m-1))*(m+Fraction(1,2))
    r=(m+1)//2
    R=Fraction(3,2*3**(r-1))*(4*r+1)
    D=Fraction(certificate()['pass_'],2*3**(H-1))-L-R
    assert D > Fraction(46,100)
    print(certificate())
    print('Proved lower density bound:',D,'=',float(D))
