#!/usr/bin/env python3
'''Exact finite arithmetic checks for arbitrary-base favorable input pairs.'''
from math import gcd

def s(n,q):
    out=0
    while n:
        n,r=divmod(n,q);out+=r
    return out

def power_gt(q,H):
    p=q
    while p<=H:p*=q
    return p

pairs=0
for q in range(2,17):
    for H in (3,7,15,31):
        R=power_gt(q,H+1)
        A=power_gt(q,H)
        Q=R*A*q*q
        for j in range(1,H+1):
            W=R*(A-j);Wp=R*(A*q-j)
            assert 0<=W<Wp<Q
            sw,swp=s(W,q),s(Wp,q)
            for ell in range(1,H+1):
                for kappa in range(ell):
                    for carry in (0,1):
                        beta=ell*R+kappa
                        x,xp=W+beta+carry,Wp+beta+carry
                        assert 0<=x<xp<Q
                        d,dp=s(x,q)-sw,s(xp,q)-swp
                        assert dp-d==-(q-1)*(ell>=j),(q,H,j,ell,kappa,carry)
                        pairs+=1
variance=0
for q in range(2,9):
    for K in range(1,4):
        Q=q**K; digs=[s(n,q) for n in range(Q)]
        for t in range(Q):
            direct=sum((digs[(n+t)%Q]-digs[n])**2 for n in range(Q))
            formula=0
            for i in range(K):
                R=q**i; rem=t%R; b=t//R%q
                num=(R-rem)*b*(q-b)+rem*(b+1)*(q-b-1)
                formula+=num*(Q//R)
            assert direct==formula,(q,K,t,direct,formula)
            variance+=1
# Check the modular image multiplicity for composite q and h sharing arbitrary factors.
mod=0
for q in range(2,13):
    for K in range(1,4):
        Q=q**K
        for h in range(1,41):
            cnt=[0]*Q
            for t in range(Q):cnt[h*t%Q]+=1
            g=gcd(h,Q)
            assert all(c==(g if i%g==0 else 0) for i,c in enumerate(cnt))
            mod+=1
print('PASS integer favorable-block coordinate pairs:',pairs)
print('PASS exact finite arbitrary-base variance identities:',variance)
print('PASS exact multiplication image/conditioning checks:',mod)
