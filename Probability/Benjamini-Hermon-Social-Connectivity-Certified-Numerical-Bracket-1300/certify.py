#!/usr/bin/env python3
"""Exact-integer certificate for the social-connectivity threshold bracket.
Requires Python 3 and NumPy. NumPy is used only for signed 64-bit integer
arithmetic; bounds on all matrix/vector products are checked. No floats.
The arguments are endpoint T (rational string), grid bins, and direction.
"""
from fractions import Fraction as F
from math import factorial
import argparse
import numpy as np

D = 10**8
LIMIT = 2**63 - 1

def floor(x):
    x = F(x)
    return x.numerator // x.denominator

def ceil(x):
    return -floor(-F(x))

def exp_bounds(x):
    """Bounds on exp(-x), from Taylor remainder signs, x >= 0."""
    assert x >= 0
    term = F(1)
    s = term
    for j in range(1, 82):
        term *= -x/j
        s += term
        if j == 80:
            hi = s
    lo = s   # order 81 has negative remainder sign for partial sum
    assert lo <= hi
    return max(F(0), lo), min(F(1), hi)

def poisson_tail_upper(x, k):
    """P(Poi(x) >= k) <= x^k/k! / (1-x/(k+1))."""
    assert 0 <= x < k+1
    return x**k/factorial(k) / (1-x/F(k+1))

def busy_bounds(t, T):
    """D-scaled lower/upper bound on stationary M/M/infinity busy survival."""
    L, R = 16, 100
    rate = L+1
    el, eu = exp_bounds(F(1))
    pil = [floor(D*el/factorial(k)) for k in range(1, L+1)]
    piu = [ceil(D*eu/factorial(k)) for k in range(1, L+1)]
    x = rate*t
    pl, pu = exp_bounds(x)
    vl, vu = [D]*L, [D]*L
    lower = upper = 0
    for r in range(R+1):
        dl = sum(p*v for p,v in zip(pil,vl))
        du = sum(p*v for p,v in zip(piu,vu))
        lower += floor(D*pl)*dl
        upper += ceil(D*pu)*du
        # Killed birth-death chain uniformized at rate L+1.
        # State j+1, birth rate 1, death rate j+1.
        nxtl, nxtu = [], []
        for j in range(L):
            def apply(v):
                return ((L-j-1)*v[j] + ((j+1)*v[j-1] if j else 0)
                        + (v[j+1] if j+1<L else 0))
            nxtl.append(apply(vl)//rate)
            nxtu.append((apply(vu)+rate-1)//rate)
        vl,vu = nxtl,nxtu
        pl *= x/F(r+1)
        pu *= x/F(r+1)
    # lower/upper sums are D^3-scaled. Include truncated jump count and
    # hitting state L+1, bounded by initial population plus future births.
    error = poisson_tail_upper(x, R+1)+poisson_tail_upper(1+T,L+1)
    lo = lower//(D*D)
    hi = (upper+D*D-1)//(D*D)+ceil(D*error)
    return max(0,lo), min(D,hi)

def make_matrices(T, m, upper):
    h=T/m
    ev = [exp_bounds(j*h) for j in range(m+1)]
    qv = [busy_bounds(j*h,T) for j in range(m+1)]
    side = int(upper)
    roundfun = ceil if upper else floor
    # Endpoint codes: left atom -1, right atom m, interiors 0..m-1.
    types = [(-1,m)]
    types += [(-1,b) for b in range(m)]
    types += [(a,m) for a in range(m)]
    types += [(a,b) for a in range(m) for b in range(a,m)]
    idx = {p:i for i,p in enumerate(types)}
    n=len(types)
    al=np.array([0 if a==-1 else a for a,b in types],dtype=np.int64)
    ah=np.array([0 if a==-1 else a+1 for a,b in types],dtype=np.int64)
    bl=np.array([m if b==m else b for a,b in types],dtype=np.int64)
    bh=np.array([m if b==m else b+1 for a,b in types],dtype=np.int64)
    mass=[]
    for i,(a,b) in enumerate(types):
        if a==-1 and b==m:
            area=F(1)
        elif a==-1 or b==m:
            area=h
        else:
            area=h*h/(2 if a==b else 1)
        gap=int(max(0,bl[i]-ah[i]) if upper else bh[i]-al[i])
        mass.append(roundfun(D*area*ev[gap][side]))
    mass=np.array(mass,dtype=np.int64)
    assert D*int(mass.max()) <= LIMIT
    q=np.array([x[side] for x in qv],dtype=np.int64)
    S=np.empty((n,n),dtype=np.int64)
    for i in range(n):
        if upper:
            gap=np.maximum(0,np.maximum(al[i]-bh,al-bh[i]))
            ov=np.maximum(al[i],al)<np.minimum(bh[i],bh)
        else:
            gap=np.maximum(0,np.maximum(ah[i]-bl,ah-bl[i]))
            ov=np.maximum(ah[i],ah)<np.minimum(bl[i],bl)
        vals=np.where(ov,D,q[gap])*mass
        S[i]=(vals+(D-1 if upper else 0))//D
    # Left conditional prefix ending at a in time bin r:
    # complete visits ending before its final bin, plus partial visits
    # in the final bin and the separately counted visit ending at a.
    left=np.zeros((m+1,n),dtype=np.int64) # last row is empty prefix
    for r in range(m):
        for j,(a,b) in enumerate(types):
            if b>r: continue
            if b<r:
                left[r,j]=mass[j]
                continue
            partial=int(mass[j]) if upper else 0
            if a==-1:
                final=roundfun(D*ev[r if upper else r+1][side])
            elif a<r:
                gap=max(0,r-a-1) if upper else r+1-a
                final=roundfun(D*h*ev[gap][side])
            else:
                final=ceil(D*h) if upper else 0
            left[r,j]=partial+final
    refs=np.array([idx[(-1 if b==m else m-1-b,
                        m if a==-1 else m-1-a)] for a,b in types],
                  dtype=np.int64)
    W=np.empty((n,n),dtype=np.int64)
    for i,(a,b) in enumerate(types):
        W[i]=left[m if a==-1 else a]+left[m if b==m else m-1-b,refs]
    # Full-span distinguished walker has no other visits, and no other
    # visit in any walker can be full-span.
    assert not W[0].any() and not W[:,0].any()
    assert (S>=0).all() and (W>=0).all()
    return S,W

def mv(M,v,upper):
    # Nonnegative dot products; row-sum bound also checks all partial sums.
    assert int(M.max())*M.shape[1] + D <= LIMIT
    assert max(map(int,M.sum(axis=1))) * int(v.max()) + D <= LIMIT
    s=M@v
    return (s+(D-1 if upper else 0))//D

def certificate(T,m,upper):
    S,W=make_matrices(T,m,upper)
    v=np.full(S.shape[0],D,dtype=np.int64)
    for _ in range(8):
        u=mv(S,mv(W,v,upper),upper)
        # Any strictly positive test vector is admissible; choose an
        # integer approximation by normalized power iteration.
        vmax=int(u.max())
        assert vmax>0
        v=np.array([max(1,int(x)*D//vmax) for x in u],dtype=np.int64)
    u=mv(S,mv(W,v,upper),upper)
    # Ignore full-span row, not an active type.
    ratios=[F(int(a),int(b)) for a,b in zip(u[1:],v[1:])]
    if upper:
        result=max(ratios)
        assert result<1, f"not certified: upper {result}"
    else:
        result=min(ratios)
        assert result>1, f"not certified: lower {result}"
    print("T =",T,"bins =",m,"upper" if upper else "lower",
          "Collatz ratio =",result,
          "decimal enclosure", floor(result*10**6), ceil(result*10**6),
          "in millionths", "active types =",len(v)-1)
    return result

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--bins",type=int,default=96)
    p=parser.parse_args()
    certificate(F(47,100),p.bins,True)
    certificate(F(49,100),p.bins,False)
    print("CERTIFIED: 47/100 < T_c < 49/100")
