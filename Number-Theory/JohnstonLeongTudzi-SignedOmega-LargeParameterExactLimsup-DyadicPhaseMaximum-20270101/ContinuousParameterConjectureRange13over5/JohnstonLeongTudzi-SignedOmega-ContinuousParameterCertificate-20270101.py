#!/usr/bin/env python3
"""Integer-only interval certificate for the continuous signed-Omega range.

Python 3 + NumPy. Run with no argument to check all three certified ranges,
or with one of 3, 27, 26 to check one range. No network or input files.
All comparisons are exact integer/rational comparisons. NumPy is used only
for bounded signed-int64 counting, sums, and products. Python integers are
used for the potentially larger fixed-point products and rational ceilings.
"""
import sys
from fractions import Fraction
import numpy as np

L = 1 << 32

def rootbounds(num, den, r, s):
    assert num >= den >= 1 and r > 0 and s > 0
    target = L**s * den**r
    q = num**r
    lo, hi = 0, L+1
    while hi-lo > 1:
        md = (lo+hi)//2
        if md**s*q <= target:
            lo = md
        else:
            hi = md
    return lo, lo+int(lo**s*q != target)

def ceildiv(a, b):
    assert a >= 0 and b > 0
    return (a+b-1)//b

def check(which):
    if which == '3':
        # a in [3,32].
        M,G,I = 1<<21,4096,4096
        A,B = 3,1
        r,s,R,S = 19,12,27,17
        Q,zlo,zhi = 1536,48,512
        expected_tail = 180858841
        expected_cap = Fraction(132213079,134217728)
    elif which == '27':
        # a in [27/10,3].
        M,G,I = 1<<23,4096,4096
        A,B = 27,10
        r,s,R,S = 53,37,43,30
        Q,zlo,zhi = 3456,1152,1280
        expected_tail = 633693043
        expected_cap = Fraction(320875364494935083007,341192707769588776960)
    elif which == '26':
        # a in [13/5,27/10].
        M,G,I = 1<<25,8192,8192
        A,B = 13,5
        r,s,R,S = 51,37,40,29
        Q,zlo,zhi = 5616,2080,2160
        expected_tail = 721308488
        expected_cap = Fraction(8603809585398644304051,8963964698318235238400)
    else:
        raise ValueError(which)
    assert A**s > B**s * 2**r
    assert A**S < B**S * 2**R
    assert Fraction(zhi,Q) == Fraction(B,A)
    # Integer fixed-point mantissa bounds for a0^(-log2 t).
    upper = [rootbounds(G+j,G,r,s)[1] for j in range(G)]
    lower = [rootbounds(G+j+1,G,R,S)[0] for j in range(G)]
    D = M.bit_length()
    lg = np.array([[x*B**g//A**g for x in lower]
                   for g in range(D)], dtype=np.int64)
    ug = np.array([[ceildiv(x*B**g,A**g) for x in upper]
                   for g in range(D)], dtype=np.int64)

    # For n>=1, Omega(n)<=log2 M<=25, so uint8 is exact.
    # Index zero is unused and excluded from the updates.
    omega = np.zeros(M+1, np.uint8)
    primes = []
    for p in range(2,M+1):
        if omega[p]==0:
            primes.append(p)
            q=p
            while q<=M:
                omega[q::q]+=1
                q*=p
    N = np.zeros(D,dtype=np.int64)
    C = np.zeros((I,D),dtype=np.int64)
    lower_sum=0
    for start in range(1,M,1<<20):
        m=np.arange(start,min(M,start+(1<<20)),2,dtype=np.int64)
        k=np.array([int(x).bit_length()-1 for x in m],dtype=np.int64)
        pow2=1<<k
        b=((m-pow2)*G)//pow2
        j=((m-pow2)*I)//pow2
        om=omega[m].astype(np.int64)
        d=k+1-om
        if start==1:d[0]=0
        assert np.min(k-om)>=0 and np.max(d)<D and np.min(d)>=0
        lower_sum+=int(np.sum(lg[k-om,b]))
        N+=np.bincount(d,minlength=D).astype(np.int64)
        ix=m>1
        np.add.at(C,(j[ix],d[ix]),1)
    assert int(N.sum()) == M//2
    assert int(C.sum()) == M//2-1
    assert np.all(C[:,0]==0)

    # Upper bound on Euler product up to M.
    P=L
    for p in primes[1:]:
        k=p.bit_length()-1
        b=((p-(1<<k))*G)//(1<<k)
        w=int(ug[k-1,b])
        P=ceildiv(P*L,L-w)
    # Bound sum over primes>M by integral, modulus210 in final case.
    if which=='3':
        P=ceildiv(P*28672,28672-36)
    elif which=='27':
        u=rootbounds(M,1,16,37)[1]
        Z=ceildiv(u*999,160)
        P=ceildiv(P*L,L-Z)
    else:
        u=rootbounds(M,1,14,37)[1]
        Z=ceildiv(u*13*(48*210*14+48*37*M),5*210*14*M)
        P=ceildiv(P*L,L-Z)
    tail=P-lower_sum
    assert tail == expected_tail and tail>0

    # Counts before each phase bin, subtracting previous crossings with
    # old exponent d and adding them with exponent d-1.
    prev=np.cumsum(C,axis=0)-C
    before=N-prev
    before[:,:-1]+=prev[:,1:]
    stay=before-C
    assert np.min(stay)>=0
    assert np.all(before.sum(axis=1)==M//2)
    assert np.all(stay.sum(axis=1)+C.sum(axis=1)==M//2)

    phases={}
    for rr,ss in [(r,s),(2,1),(3,1),(4,1)]:
        phases[(rr,ss)] = np.array(
            [rootbounds(I+j,I,rr,ss)[1] for j in range(I)],
            dtype=np.int64)
    # All arrays below count <=M/2 terms of magnitude <=L. In particular
    # the int64 matrix products and sums are bounded by M*L <=2**57.
    assert M*L < 2**63
    maxbound=Fraction(0)
    worst=None
    for q in range(zlo,zhi):
        fl=[L*q**i//Q**i for i in range(D)]
        nh=[ceildiv(L*(q+1)**i,Q**i) for i in range(D)]
        lo=np.array([fl[i] if i%2==0 else -nh[i]
                     for i in range(D)],dtype=np.int64)
        hi=np.array([nh[i] if i%2==0 else -fl[i]
                     for i in range(D)],dtype=np.int64)
        clo=np.array([0]+[min(lo[i],lo[i-1])
                          for i in range(1,D)],dtype=np.int64)
        chi=np.array([0]+[max(hi[i],hi[i-1])
                          for i in range(1,D)],dtype=np.int64)
        bound=np.maximum(stay@hi+C@chi,-(stay@lo+C@clo))
        rs=(4,1) if 16*(q+1)<=Q else (3,1) if 8*(q+1)<=Q else (2,1) if 4*(q+1)<=Q else (r,s)
        ph=phases[rs]
        uppermax=max(int(u)*int(v) for u,v in zip(bound,ph))
        cap=Fraction((uppermax+tail*L)*Q,L*L*(Q+q))
        assert cap < 1, (which,q,cap)
        if cap>maxbound:
            maxbound=cap;worst=q
    assert maxbound == expected_cap
    print('PASS',which,'intervals',zhi-zlo,'phase_bins',I,
          'odd_terms',M//2,'tail',str(tail)+'/'+str(L),
          'worst',worst,'cap',str(maxbound))

if __name__ == '__main__':
    for which in sys.argv[1:] or ['3','27','26']:
        check(which)
