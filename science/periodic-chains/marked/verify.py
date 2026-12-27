#!/usr/bin/env python3
"""Exact checks of the single-tag and untagged experiments. Python 3.10+.

At omega^2=1 the normalized determinant at theta=pi/4 is represented
by its two rational coefficients in Q(sqrt(2)). No rounding or modular
arithmetic. Commands and scope are in the accompanying note.
"""
from itertools import product
from argparse import ArgumentParser
from math import gcd


def check(cond, detail):
    if not cond:
        raise ValueError(detail)


def params(word, tag):
    # q=1 throughout. m0=13, m1=36, tag shift=41, k=17, lambda=7.
    mass = [13 + 23*x for x in word]
    mass[0] += tag
    k = [17 + 7*(word[i-1] + x) for i,x in enumerate(word)]  # incoming
    return mass, k


def monodromy(word, tag):
    # Rows correspond to u_{i+1}, u_i, u_{i-1}, u_{i-2} before step i.
    m,k = params(word,tag)
    a,b,c,d = (1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1)
    den = 1
    for i,mi in enumerate(m):
        left,right = k[i],k[(i+1)%len(k)]
        middle = left + right + 2 - mi
        a,b,c,d = (tuple(-right*u+middle*v-left*w-y for u,v,w,y in zip(a,b,c,d)),
                   a,b,c)
        den *= mi
    tr = a[0]+b[1]+c[2]+d[3]
    e2 = (a[0]*(b[1]+c[2]+d[3]) + b[1]*(c[2]+d[3]) + c[2]*d[3]
          -a[1]*b[0]-a[2]*c[0]-a[3]*d[0]-b[2]*c[1]-b[3]*d[1]-c[3]*d[2])
    return tr,e2,den


def fingerprint(w,tag):
    # (-1)^n times det(K-M)/det(M), at theta=pi/4, equals
    # (e2 - sqrt(2)*tr)/den. Normalize by gcd.
    a,b,d = monodromy(w,tag)
    h = gcd(a,b,d)
    return a//h,b//h,d//h


def bareiss(mat):
    """Independent integer determinant using fraction-free elimination."""
    a = [row[:] for row in mat]
    sign,prev,n = 1,1,len(a)
    for i in range(n-1):
        if a[i][i]==0:
            p = next((j for j in range(i+1,n) if a[j][i]),None)
            if p is None:
                return 0
            sign *= -1
            a[i],a[p] = a[p],a[i]
        pivot = a[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                val = pivot*a[j][k]-a[j][i]*a[i][k]
                check(val % prev == 0,'inexact elimination')
                a[j][k] = val//prev
        prev = pivot
    return sign*a[-1][-1]


def direct(word,tag,z):
    """Direct periodic (z=1) or antiperiodic (z=-1) determinant."""
    m,k = params(word,tag)
    n = len(m)
    mat = [[0]*n for _ in range(n)]
    for i in range(n):
        mat[i][i] -= m[i]
        for step,stiff in ((1,k[(i+1)%n]),(2,1)):
            j = (i+step)%n
            phase = z if i+step >= n else 1
            mat[i][i] += stiff
            mat[j][j] += stiff
            mat[i][j] -= phase*stiff
            mat[j][i] -= phase*stiff
    return bareiss(mat)


def verify_transfer():
    for n in range(3,9):
        for word in product((0,1),repeat=n):
            for tag in (0,41):
                a,b,_ = monodromy(word,tag)
                for z in (-1,1):
                    check(direct(word,tag,z) == (-1)**n*(2+b-2*a*z),
                          ('monodromy',word,tag,z))
    print('Direct periodic and antiperiodic matrices agree with the transfer formula through n=8.')


def census(limit):
    print('period   tagged classes  untagged classes')
    total = [0,0]
    for n in range(3,limit+1):
        seen = set()
        bare = set()
        for word in product((0,1),repeat=n):
            rev = word[:1] + word[:0:-1]
            if rev < word:
                continue
            fp = fingerprint(word,41)
            check(fp not in seen,('tagged fingerprint collision',word))
            seen.add(fp)
            if any(v[i:]+v[:i]<word for v in (word,rev) for i in range(1,n)):
                continue
            fp = fingerprint(word,0)
            check(fp not in bare,('untagged fingerprint collision',word))
            bare.add(fp)
        check(len(seen) == ((1<<n)+(1<<(1+n//2)))//2,'tagged class count')
        total[0] += len(seen)
        total[1] += len(bare)
        print(f'{n:>5}  {len(seen):>13}  {len(bare):>15}',flush=True)
    print('totals', *total, 'all fingerprints distinct within each column and length')


if __name__ == '__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--limit',type=int,default=14)
    opts=parser.parse_args()
    verify_transfer()
    census(opts.limit)
