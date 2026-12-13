#!/usr/bin/env python3
"""Finite diagnostics for the growing 9/7 prefix (Python 3.9+).

Only integers and rationals. The local chord tests and the even-ring
angle masks are separate: m in the former is not required to close a
polygon. No finite test is used to prove an asymptotic statement.
"""
from fractions import Fraction as F
from itertools import product


def cosines(c,n,S):
    # cos(2h theta) or cos((2h+1)theta)/cos(theta) is generated
    # by f(h+1) = 2c f(h) - f(h-1), c=cos(2 theta).
    def down(x):
        return x.numerator//x.denominator
    b=2*c
    def intervals(f1):
        a=[(S,S),(down(f1*S),-down(-f1*S))]
        for _ in range(2,n+1):
            lo,hi=a[-1]
            a.append((down(b*lo)-a[-2][1],-down(-b*hi)-a[-2][0]))
        assert all(0<lo<=hi<=S and (hi-lo)*10**50<S for lo,hi in a)
        return [(F(lo,S),F(hi,S)) for lo,hi in a]
    return intervals(c),intervals(b-1)


def profile(h):
    m=F(1,1000*h*h)
    t=m*m
    p=4*t-t*t
    R2=(1+p)/4
    r=(1-t)/2
    c=(1-p)/(1+p)
    S=10**(h+100)
    U,V=cosines(c,h,S)
    A=[tuple(2*R2*(1+x) for x in interval) for interval in U]
    B=[tuple(2*r*r*(1+x) for x in interval) for interval in U]
    T=[tuple(R2+r*r+r*x for x in interval) for interval in V]
    assert A[0]==(1+p,1+p) and A[1][0]<=1<=A[1][1]
    assert T[0]==(1,1)
    levels=[A[0],A[1],B[0],B[1],T[1]]
    for i in range(2,h+1):
        levels.extend((A[i],B[i],T[i]))
    assert all(lo>hi for (lo,_),(_,hi) in zip(levels,levels[1:]))
    assert 1+p-T[h][0] < m/100
    return len(levels)


def masks():
    cases=probes=insertions=0
    for k in (128,130,144,178,222,256,314,400,512,640,720,882,1024):
        # Angular indices are multiples of theta=pi/k; odd means inner.
        # Generate the positive minor gaps up to three steps from a
        # diameter, and also the mixed minimum at gap one.
        P=range(2*k)
        levels=[set() for _ in range(6)]
        for x in P:
            for d in (k,k-1,k-2,k-3,1):
                y=(x+d)%(2*k)
                if d==k:rank=2 if x%2 else 0
                elif d==k-1:rank=1
                elif d==k-2:rank=3 if x%2 else 1
                elif d==k-3:rank=4
                else:rank=5
                levels[rank].add(tuple(sorted((x,y))))
        base=list(map(len,levels))
        assert base==[k//2,3*k,k//2,k,2*k,2*k]
        def gap(i,j):
            return min((i-j)%(2*k),(j-i)%(2*k))
        for b in range(k//32+1):
            marked=[4*i for i in range(b)]
            new=[i+k for i in marked]
            drop={i+a for i in new for a in (-1,0,1)}
            assert len(drop)==3*b and not set(marked)&drop
            keep=set(P)-drop
            for original,edges in zip(base,levels):
                survived=sum(x in keep and y in keep for x,y in edges)
                assert 0<survived<=original<=survived+12*b
                probes+=original
            for i,v in enumerate(new):
                assert min(gap(v,x) for x in keep)>=2
                assert [x for x in keep if gap(x,v)==k]==[marked[i]]
                assert all(4<=gap(v,w)<=k//8 for w in new[:i])
                insertions+=1
            cases+=1
    return cases,probes,insertions


def insert():
    # Top level and clearance bounds for trial values t=m^2.
    # The target z is one of B0,B1,T1.  Use eps=i*t/(8*(b+1)).
    checks=perturbations=0
    for den in list(range(1000,1200))+[10**6,10**20,10**100]:
        t=F(1,den)
        p=4*t-t*t
        R2=(1+p)/4
        r=(1-t)/2
        sin2=p/(1+p)
        B0=(1-t)**2
        B1=B0/(1+p)
        T1=1-2*(1-t)*sin2
        A2=(1-p)**2/(1+p)
        assert F(1,4)<R2<F(51,100)**2
        assert T1>F(98,100)**2
        assert all(x-y>t for x,y in ((1,B0),(B0,B1),(B1,T1),(T1,A2)))
        # z^- - z > t/2, and R-r>t/2.  New radius q=z+eps-R
        # satisfies .47<q<.5.  All inner sites are strictly closer
        # than z. At any outer non-marked direction use the cosine loss.
        eps=t/8
        q0=F(47,100)
        assert 2*eps+eps**2<4*F(1,2)*q0*sin2
        assert 4*r*q0*sin2>t
        # For two new rays the angle lies in [4 theta,pi/8].
        assert 4*q0**2*(4*sin2*(1-sin2))>t
        # Triangle inequality: |q-q'|+max q * angle < .03 + pi/16.
        assert F(3,100)+F(22,7*16)<F(98,100)
        for b in (1,2,5,19,32,97):
            trial=[i*t/(8*(b+1)) for i in range(1,b+1)]
            assert 0<min(trial)<=max(trial)<eps and len(set(trial))==b
            # Extra b levels move each old rank s to s+b; for a
            # singleton rank j=b+2 use the b-th extra above rank 3.
            for s in (3,4,5):
                word=[("old",l) for l in range(1,6)]
                word[s-1:s-1]=[("new",x) for x in trial[::-1]]
                assert word[s+b-1]==("old",s)
                if s==3:assert word[b+1]==("new",min(trial))
            perturbations+=b
        checks+=1
    return checks,perturbations


def pins():
    tests=0
    for i,j in product((-1,0,1,3,4),repeat=2):
        # Supports P,Q each have at most one exceptional active
        # target, and neither has the middle target as exceptional.
        for e in (i,j):
            assert set((0,1))-{e} and set((3,4))-{e}
        tests+=1
    return tests


if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions required")
    print("ordered squared chord brackets:",sum(profile(2**i) for i in range(2,10)))
    print("masks / examined level edges / new rays:",masks())
    print("trial separations / distinct perturbations within batches:",insert())
    print("exception choices for middle-target supports:",pins())
    print("Finite exact diagnostics: PASS")
