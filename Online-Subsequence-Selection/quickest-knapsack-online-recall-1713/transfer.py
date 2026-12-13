"""Separate exact finite six-label approximation to both transfer directions.
No smooth-law asymptotic is inferred from finite data.
"""
from fractions import Fraction as F
from functools import cache
from math import lcm

N=12; K=72; lam=F(57,100); r=lam/N
p=F(8,25); q=1-p-r; t=lam/K
w=F(1,5); e=w/N**3; b=F(1,4)
lo=lambda n: F(1,n)-F(1,6*n**3)
hi=lambda n: F(1,n)+F(5,12*n**2)
# order: bad exceptional filler, very deep bargain, first bargain, low, high, expensive ineffective
x=[0,lo(12*K),lo(K),lo(N),hi(N),b]
P=[e,w*r*t,w*r*(1-t),w*p,w*q,1-w-e]
assert min(P)>0 and sum(P)==1 and x==sorted(x)
S=lcm(*(z.denominator for z in x))
x=tuple(int(S*z) for z in x)
assert (N-1)*x[4]+3*x[2]<S and N*x[3]+x[2]>S
assert (N+1)*x[3]>S and (N-1)*x[3]+x[4]>S
def exact(n):
    @cache
    def online(j,u):
        if not j:return F()
        # Every consumption allowed leaves a finite continuation: cost zero is possible.
        # Waiting for the first acceptable value from any fixed subset leads
        # to a weighted duration; minimizing subsets are cost-ordered prefixes.
        num=F(1); mass=F(0); v=None; last=F(0)
        for c,a in zip(x,P):
            if c>u: break
            child=online(j-1,u-c)
            assert child>=last
            last=child
            if v is not None and child>=v:break
            num+=a*child; mass+=a; v=num/mass
        return v
    @cache
    def recall(counts):
        # Retain the n cheapest observed values. A move either improves the
        # ordered list strictly or revisits it; remove the self-loop exactly.
        full=sum(counts)==n
        if full and sum(c*h for c,h in zip(x,counts))<=S:return F()
        if full:
            m=max(j for j,h in enumerate(counts) if h)
        else:m=len(P)
        num=F(1)
        for j in range(m):
            new=list(counts); new[j]+=1
            if full:new[m]-=1
            num+=P[j]*recall(tuple(new))
        return num/sum(P[:m])
    v=online(n,S); z=recall((0,)*len(P))
    assert z<=v
    return v,z,online.cache_info().currsize,recall.cache_info().currsize
@cache
def unavoidable(k,j):
    # Time until both k further chances and j further bargains, order irrelevant.
    if k==0:return j/r
    if j==0:return F(k)
    return 1+r*unavoidable(k-1,j-1)+(1-r)*unavoidable(k-1,j)
def ideal():
    # Enumerate the number h of final slots at which one would pass on highs.
    # Prior to first low/bargain, choosing a high forces an eventual bargain.
    a=list(range(N+1))
    for j in range(1,N+1):
        a[j]=(1+r*(j-1)+p*a[j-1])/(p+r)
    W=lambda j: j+(1-r)**j/r
    v=min(W(N)-p**(N-h)*(W(h)-a[h]) for h in range(1,N+1))
    # Recall may stop earlier than the mandatory bargain only if N lows arrive first.
    z=W(N)-(p/(p+r))**N/r
    return v,z
for j in range(3):
    n=N+j
    v,z,s,u=exact(n)
    V,Z=ideal() if j==0 else (unavoidable(n,j+1),)*2
    d=e+(w*r*t if j>0 else 0)
    repair=n+(j+1)/r
    assert Z<=V
    for real,A in ((v,V),(z,Z)):
        assert (A-1/b)/(w+repair*d) <= real <= A/w
    print("target", n,"online+recall states",s,u,"real/ideal ratios in ppm, rounded down",
          int(10**6*w*v/V),int(10**6*w*z/Z),"online vs recall ppm",int(10**6*v/z))
