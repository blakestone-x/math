"""Exact tests of the noisy-wire substitution. Uses only the standard library."""
from fractions import Fraction as F
from math import comb


def exp_negative(x):
    # Odd and even Taylor bounds on exp(-x) for x>0 by signed remainder.
    s = t = F(1)
    for j in range(1, 46):
        t *= -x / j
        s += t
    return s, s - t


def bracket():
    lo, hi = F(245873482, 10**8), F(245873483, 10**8)
    assert 3 * exp_negative(4*lo/3)[0] > F(1,27)+F(8,9)*exp_negative(lo)[1]
    assert 3 * exp_negative(4*hi/3)[1] < F(1,27)+F(8,9)*exp_negative(hi)[0]
    assert exp_negative(hi)[0] * (1 + lo**2/2) > F(344,1000)
    assert hi*16/3 < F(13113253,10**6)
    print("Root strictly in (2.45873482, 2.45873483), upper constant < 13.113253.")


def check(k, h, q, a, sharp=False):
    b=1-a
    T=[comb(k,j)*h**j*(1-h)**(k-j) for j in range(k+1)]
    if sharp:
        assert a==F(1,4) and q==F(2,3)
        M=[F(0)]*(k+1)
        M[0]=(27*(1-4*h/3)**k-F(1,3))/8
        M[2]=F(1,3)-M[0]
        Q=[(9*t-3*m)/8 for t,m in zip(T,M)]
        u=[Q[0]/a]
        for j in range(1,k):
            u.append((Q[j]-b*u[-1])/a)
    else:
        u=[T[0]+T[1]]+T[2:]
        Q=[a*x+b*y for x,y in zip(u+[0],[0]+u)]
    assert len(u)==k and min(u)>=0 and sum(u)==1
    assert Q==[a*x+b*y for x,y in zip(u+[0],[0]+u)]
    H=1-q
    K0=[(b*t-q*l)/(b-q) for t,l in zip(T,Q)]
    K1=[(H*l-a*t)/(b-q) for t,l in zip(T,Q)]
    assert min(K0+K1)>=0 and sum(K0)==sum(K1)==1
    assert all(H*x+q*y==t and a*x+b*y==l for x,y,t,l in zip(K0,K1,T,Q))


def timing():
    # Enumerate schedules and choices of a mark for every adjacent pair.
    # Free edges get one dummy mark. Index outputs as receiver times minus sender times.
    from itertools import product
    tests=0
    for k in range(1,7):
        for stages in product(range(3), repeat=3):
            middles=[i*(2*k-1)+k for i in stages]
            choices=[range(1,k+1) if x>=y else (None,)
                     for x,y in zip(middles,middles[1:])]
            for marks in product(*choices):
                for x,y,j in zip(middles,middles[1:],marks):
                    t=[x]+[x+i if j and i<j else y+i-k for i in range(1,k)]+[y]
                    assert [i for i in range(1,k+1) if t[i-1]>=t[i]]==([] if j is None else [j])
                    assert min(t)>=1 and max(t)<=3*(2*k-1)
                tests+=1
    print("Exact two-segment timing checks:",tests)


if __name__=='__main__':
    bracket()
    for d in (2,3,10):
        for q in (F(1,100),F(1,8),F(249,1000)):
            for k in range(1,13):
                check(k,q/(k*(1-2*q)),q,F(1,d*d))
    for k in (128,144,160):
        check(k,F(249,100*k),F(2,3),F(1,4),True)
    print("Rational substitution kernels verified: 108 small-noise and 3 two-batch cases.")
    timing()
