"""Upper quadratures for the directional two-probe large bias exclusion.

Python 3.10+. No external packages. Float proposals are clamped and
certified by rational tangent bounds at each grid node.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import exp

assert __debug__
N = 100
X = 48
L = 2*137*145*150*155*165*10**6
D = 10**60
B = 10**6
R = 10**12


def divup(a, b):
    return -(-a//b)


def occ(x):
    """F(x/L) between returned integer and integer+B in units 1/D."""
    a = abs(x)
    assert a <= X*L
    term = lo = D
    for k in range(1, 47):
        term = term*a//(128*L*k)
        lo += term
    hi = lo + 100
    for _ in range(7):
        lo = lo*lo//D
        hi = hi*hi//D+1
    low, high = D*D//(D+hi), D*D//(D+lo)+1
    assert 0 < high-low <= B
    return low if x >= 0 else D-high


def root(a, t, n):
    """Propose z,w using w=z+(F(a)-F(z))/g(z)."""
    u,v = a/L, t/L
    fa,ca = 1/(1+exp(u)), 1/(1+exp(-u))
    lo, hi = u,v
    for _ in range(48):
        z = (lo+hi)/2
        ez = exp(z-u)
        w = z+ca*(ez-1)+fa*(1-1/ez)
        if n==1 or w>=v:
            left = w<v
        else:
            ew = exp(w-z)
            left = w+(ew-1)/(1+exp(-z))+(1-1/ew)/(1+exp(z)) < v
        if left:
            lo = z
        else:
            hi = z
    q = min(t,max(a,round(L*z)))
    if n==1:
        return [a,q,t]
    return [a,q,min(t,max(q,round(L*w))),t]


@lru_cache(None)
def upper(b2, m, s, x, n):
    """b=b2/2,m/100,s/100,x/N. Return integer upper units 1/R."""
    assert b2 in (1,2) and m in (137,145,150,155,165)
    assert 0<=s<=30 and abs(x)<=N*X and n in (1,2)
    a = x*L*b2//(2*N)
    t = (x+s)*L//m
    assert a*(2*N)==x*L*b2 and t*m==(x+s)*L
    if a==t: return 0
    if a>t: a,t = -a,-t
    z = root(a,t,n)
    assert z==sorted(z) and z[0]==a and z[-1]==t
    y = [occ(i) for i in z[:-1]]
    gain = error = 0
    for i in range(1,n+1):
        u,v = y[i-1],y[i]
        dist = z[i+1]-z[i]
        den = L*v*(D-v-B)
        assert den>0
        num = abs(L*D*(u-v)-dist*v*(D-v))+(L+dist)*D*B
        error += divup(R*m*num,100*den)
        gain += (t-z[i])*(u-v+B)
    return divup(R*m*gain,100*L*D)+error


def integ(b2,m,s,lo,hi,n):
    # lo and hi in tenths
    i,j = lo*(N//10),hi*(N//10)
    endpoints = upper(b2,m,s,i,n)+upper(b2,m,s,j,n)
    return Q(endpoints+2*sum(upper(b2,m,s,x,n) for x in range(i+1,j)),2*N*R)


def out(name,m,s,hot,cold):
    total = Q(8,10**5) + Q(1,10**7) + Q(4*X,12*N*N)
    for b2,bands in enumerate((hot,cold),1):
        old=-10*X
        for edge,n in bands:
            assert edge>old
            if n:
                total += integ(b2,m,s,old,edge,n)
            old=edge
        assert old==10*X
    v = divup(total.numerator*10**9,total.denominator)
    print(name, "0.%09d"%v, flush=True)
    return v<371000000

if __name__=="__main__":
    assert N==100 and X==48
    X10=10*X
    d1=[(X10,1)]
    d2=[(X10,2)]
    checks=[]
    checks.append(out("No hot witness       ",137,30,[(0,2),(90,0),(X10,2)],d2))
    checks.append(out("No cold witness      ",165,10,d2,[(-60,2),(-6,0),(X10,2)]))
    checks.append(out("Common, low potential",150,10,[(0,2),(60,0),(X10,2)],
                      [(-45,2),(-10,0),(X10,2)]))
    checks.append(out("Common, high potential",150,10,[(0,2),(75,0),(X10,2)],
                      [(-30,2),(-10,0),(X10,2)]))
    checks.append(out("A regular, B slow    ",150,0,[(-180,2),(0,0),(60,1),(X10,2)],
                      [(0,1),(X10,2)]))
    checks.append(out("A slow, B regular    ",155,0,[(0,2),(X10,1)],
                      [(-30,2),(0,1),(120,0),(X10,2)]))
    checks.append(out("Slow, no outer hot   ",155,0,[(52,1),(94,0),(X10,1)],d1))
    checks.append(out("Slow, no inner cold  ",155,0,d1,[(0,1),(26,0),(X10,1)]))
    H=[(-200,2),(60,1),(X10,2)]
    C=[(-30,2),(120,1),(X10,2)]
    checks.append(out("Regular, no hot minus",155,0,
                      [(-200,2),(-100,1),(-15,0),(60,1),(X10,2)],C))
    checks.append(out("Regular, no cold plus",155,0,H,
                      [(-30,2),(0,1),(50,0),(120,1),(X10,2)]))
    assert all(checks)
