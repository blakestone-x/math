"""Evaluate exact counts and the formal constituent polynomials. Standard Python."""
from geometry import *
from math import comb

# Bernoulli numbers through degree nine, with B_1=-1/2.
BERN=(1,F(-1,2),F(1,6),0,F(-1,30),0,F(1,42),0,F(-1,30),0)

def series_mul(a,b):
    return tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(len(a)))

def prepare(D,d,w):
    # Cone M_I y >= b_I, D = d M_I^{-1}. Work in nonnegative slacks.
    n=len(w)
    L=mul(D,w)
    check(all(L))
    dp={(0,)*n:(1,)+(0,)*n}
    series=(1,)+(0,)*n
    denominator=1
    for col,l in zip(zip(*D),L):
        o=d//gcd(d,*col)
        q=o*l
        denominator*=-q
        series=series_mul(series,tuple(BERN[i]*F(q**i,factorial(i)) for i in range(n+1)))
        # dp[key][k] is sum of (L.s)^k in this residue after the given columns.
        nxt={}
        for t in range(o):
            shift=tuple((t*x)%d for x in col)
            trans=tuple(tuple(comb(k,j)*(t*l)**(k-j) for j in range(k+1)) for k in range(n+1))
            for key,mom in dp.items():
                r=tuple((x+y)%d for x,y in zip(key,shift))
                vec=nxt.setdefault(r,[0]*(n+1))
                for k,row in enumerate(trans):
                    vec[k]+=sum(u*v for u,v in zip(row,mom))
        dp=nxt
    check(len(dp)==d and len({u[0] for u in dp.values()})==1)
    return L,series,denominator,dp

@cache
def cones(n,base):
    w=tuple(base**k for k in range(n))
    return tuple((I,d,D,*prepare(D,d,w)) for I,d,D,v in polytope(n))

def part(n,b,drift=None,base=None):
    # b determines the slack class. Drift affects the apex alone.
    base=base or (2 if n==9 else 3)
    total=F(0)
    for I,d,D,L,series,den,dp in cones(n,base):
        c=tuple(b[i] for i in I)
        key=tuple(-dot(r,c)%d for r in D)
        a=dot(L,c)
        if drift is not None:
            a+=dot(L,tuple(drift[i] for i in I))
        # Coefficient of degree n after clearing the pole at zero.
        mom=dp[key]
        powers=[a**i for i in range(n+1)]
        num=sum(series[n-k]*F(sum(comb(k,j)*powers[k-j]*mom[j] for j in range(k+1)),factorial(k))
                for k in range(n+1))
        total+=num/den
    return total

def constituent(r,x):
    """The polynomial of the residue r evaluated at x, possibly off-residue."""
    if r%30 in S:
        return F(0)
    b9,b8=targets(r)
    return sum(part(n,b,tuple(F((x-r)*t,G) for t in B))
               for n,b,B in ((9,b9,B9),(8,b8,B8)))

def count(h):
    if h<H:
        raise ValueError(f'certified formula starts at {H}')
    if h%30 in S:
        return 0
    b9,b8=targets(h)
    N=part(9,b9)+part(8,b8)
    check(N.denominator==1 and N>0)
    return N.numerator

if __name__=='__main__':
    if len(sys.argv)==1:
        sys.exit('usage: python3 -B count.py ORDER ...')
    for h in map(int,sys.argv[1:]):
        print(h,count(h))
