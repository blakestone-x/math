"""Independent 1839 finite checks (Python stdlib; no author code).
The quadratic kernel is a uniform-noise surrogate for checking interval and
lattice identities only. Gaussian and asymptotic assertions are analytic.
"""
from fractions import Fraction as Q
from math import ceil, floor
from functools import lru_cache
from itertools import product

def compositions(n,k):
    if k==1:
        yield (n,)
    else:
        for i in range(n+1):
            for rest in compositions(n-i,k-1):
                yield (i,)+rest

# First four coordinates are present; fifth is absence, not an offer of zero size.
sx=[Q(1,8),Q(1,3),Q(5,6),Q(7,4)]
def profile(a):
    # price layers in increasing size order; last finite layer extends down to 0
    return sum((1/s-(1/sx[i+1] if i+1<len(sx) else 0))*min(1,sum(x*s0 for x,s0 in zip(a[:i+1],sx))) for i,s in enumerate(sx))
def size_sort(a):
    used=Q(0); packed=Q(0)
    for x,q in zip(a,sx):
        k=min(x,(1-used)/q)
        used+=k*q; packed+=k
        if used==1:break
    return packed
@lru_cache(None)
def dual(w):
    return min((z+sum(max(1-z*t,0) for t in w),z) for z in [Q(0)]+[1/t for t in set(w)])
cnt=cuts=tied=0
for i in range(1,13):
    for a in compositions(i,5):
        f=profile(a)
        assert f==size_sort(a)
        present=sum(([q]*x for q,x in zip(sx,a)),[])
        assert floor(f)==max(k for k in range(len(present)+1) if sum(present[:k])<=1)
        # split every present suffix by size, including inside tie blocks
        for j in range(1,len(present)):
            if present[j-1]==present[j]:tied+=1
            def plus(z):return sum(max(1-z*x,0) for x in present[j:])
            q0,z0=dual(tuple(present[:j])); q1,z1=dual(tuple(present))
            assert q1==f and plus(z1)<=q1-q0<=plus(z0)
            cuts+=1
        cnt+=1
print("sample histograms, suffix squeezes, cuts through ties:",cnt,cuts,tied)
# Split-atom second moment is linear in the selection fraction.
tied=0
for m in product(range(1,6),repeat=4):
    prob=[Q(i,1+sum(m)) for i in m]  # absence mass >0
    for n in range(4,32):
        cap=Q(1,n)
        left=Q(0); c=q=Q(0)
        for w,p in zip(sx,prob):
            r=min(cap-left,w*p)
            assert 0<=r<=w*p
            if 0<r<w*p:
                x=r/(w*p)
                assert p*x*w*w==w*r>p*(x*w)**2
                tied+=1
            left+=r; c+=r/w; q+=w*r
        assert left==cap and n*q>=cap
        assert n*c==profile([n*p for p in prob])
print("interior atom checks:",tied)

# In the phase law use a symmetric Uniform[-a,a] noise instead of a Gaussian.
# Then Ψ=(a-|x|)_+²/(4a), with a cusp at 0 and compact piecewise quadratic support.
def ker(x,a):return max(0,a-abs(x))**2/(4*a)
def integral(a,b):
    M=2+ceil(a/b)
    def p(x):return b*sum(ker(b*(x-j),a) for j in range(-M,M+1))
    grid=sorted({j+e*a/b for j in range(-M,M+1) for e in (-1,0,1) if 0<=j+e*a/b<=1})
    area=sum((y-x)*(p(x)+p(y)+4*p((x+y)/2))/6 for x,y in zip(grid,grid[1:]))
    assert area==a*a/6
    assert p(Q(0))>p(Q(1,2))
for i,j in product(range(1,9),range(1,16)):
    integral(Q(i,5),Q(j,6))
print("exact uniform-kernel phase areas:",120)
# Offset noninteger centers h=(j+1/3)^(alpha*(d+1)); T=1,
# half-width h/j^(alpha/2). Compare the finite quadratic sums to integrals.
for alpha,d,j in product((4,6,8),(1,2),range(3,14)):
    h=(j+Q(1,3))**(alpha*(d+1))
    w=h/j**(alpha//2)
    L,R=ceil(h-w),floor(h+w)
    assert h!=floor(h) and L<=h<=R
    def prefix(m):
        def sg(a,b):return b-a+1,(b*(b+1)-a*(a-1))/2,(b*(b+1)*(2*b+1)-a*(a-1)*(2*a-1))/6
        def side(a,b,c):
            n,t,r=sg(Q(a),Q(b))
            return (r-2*c*t+n*c*c)/(4*w*w)
        return side(L,m,h-w)+side(m+1,R,h+w)
    # sum (1-|n-h|/w)^2/4 differs by at most total variation, 1/2
    assert abs(prefix(floor(h))-w/6)<=Q(1,2)
print("noninteger pulse-grid exact rational checks:",66)
