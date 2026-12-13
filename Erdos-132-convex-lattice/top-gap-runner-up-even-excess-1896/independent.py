#!/usr/bin/env python3
"""Integer-bracket diagnostics for even runner-up path models.
All trigonometric comparisons use Chebyshev recurrences; no numerical library.
"""
from fractions import Fraction as F

bits=72
Q=1<<bits

def s(j,z):
    # Q^(j-1) sin(jx)/sin(x), cos(x)=z/Q.
    b,a=0,1
    for _ in range(1,j):
        b,a=a,2*z*a-Q*Q*b
    return a

def bracket(f,lo,hi):
    assert f(lo)<0 and f(hi)>0
    while hi>lo+1:
        t=(lo+hi)//2
        v=f(t)
        if v==0: return (t,t)
        if v<0: lo=t
        else: hi=t
    return lo,hi

def cosine(k):
    # 1-6/k^2 lies strictly between cos(2pi/k) and cos(pi/k):
    # 1-cos(2pi/k)>=8/k^2, 1-cos(pi/k)<5/k^2.
    # Rounding down by at most 1/Q preserves this ordering here.
    assert 2*Q>k*k
    return bracket(lambda z:s(k,z),Q-(6*Q+k*k-1)//(k*k),Q)

def poly(l,z):
    # Common positive denominator removed from (1) minus one.
    a=s(l,z); b=Q*s(l-1,z)
    t=4*z**3-3*z*Q*Q
    return (Q**3*(a*a+b*b)+2*a*b*t)*Q**(2*l-2)-4*(Q*Q-z*z)*Q*a*a*b*b

def h2(z):
    return F(Q**2,(2*z-Q)**2)

def run(d):
    l=d//2
    cd=cosine(d)
    ca=cosine(d+1)
    cb=cosine(d+2)
    lo,hi=bracket(lambda z:poly(l,z),cd[1],cb[0])
    if d>=6: assert ca[1]<lo
    else: assert (32*lo**4-24*lo*lo*Q*Q+Q**4<=0<=32*hi**4-24*hi*hi*Q*Q+Q**4)
    # For every j<=l, S_j(c)=sin(jx)/sin x increases weakly in c on
    # this interval, by its factorization with all roots <=cos(pi/j).
    # Directly bracket the adjacent-edge length via the second formula.
    def prod(z): return s(l,z)*s(l-1,z)
    low=1+F(2*lo*Q**(2*l-4),prod(hi))
    high=1+F(2*hi*Q**(2*l-4),prod(lo))
    assert h2(cb[0])<low<=high<h2(ca[1])
    if d==4: assert low<=2<=high
    # Both center radii are strictly below 1, so their circles intersect.
    for j in (l-1,l):
        assert 4*(Q*Q-hi*hi)*s(j,lo)**2>Q**(2*j)
    # Exact cyclic-graph rank counts by parity and index difference.
    eq=[]; diam=[]; shorter=[]
    for i in range(d+1):
        for j in range(i+1,d+1):
            r=j-i
            if r%2:
                assert s(r,lo)>0
                (diam if r==1 else eq if r==3 else shorter).append((i,j))
            else:
                same_max=(d if i%2==0 else d-2)
                assert r<=same_max
                (eq if r==same_max else shorter).append((i,j))
    assert len(diam)==len(eq)==d
    assert set(eq)=={(i,i+3) for i in range(d-2)} | {(0,d),(1,d-1)}
    assert set(range(d+1))=={j for i in range(d-1) for j in (i,i+2)}
    return hi-lo,len(eq),len(diam),len(shorter)

if __name__=='__main__':
    rows=[run(d) for d in range(4,125,2)]
    assert max(row[0] for row in rows)<=1
    print("even d=4..124; exact cos(x) brackets of width <=2^(-72):",len(rows))
    print("unit, diameter, other path-model pairs:",*(sum(row[k] for row in rows) for k in (1,2,3)))
    print("each H(d+2)^2 < D*^2 < H(d+1)^2, both radii <1: PASS")
    print("Finite diagnostics only; uniqueness and geometry use the analytic proof.")
