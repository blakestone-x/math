#!/usr/bin/env python3
"""Whole-rectangle certificate for the two-half cubic comparison.
Python 3.10+ and NumPy. Candidate witnesses are searched on fixed integer grids.
All acceptance conditions are checked in directed fixed-point arithmetic.
"""
from fractions import Fraction as F
import numpy as np

if not __debug__:
    raise RuntimeError("Enable assertions")
Q=10**8
I=np.int64
PI=314159265
MU0=54300000
MU1=54400000
CUTOFF=2000000
J=512

def atan_range(n):
    s=sum(F((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(16))
    return s,s+F(1,33*n**33)
a,b=atan_range(5);c,d=atan_range(239)
assert F(PI,Q)<16*a-4*d
assert F(PI,Q)>F(1000,319)

def ceil(a,b):
    return -((-a)//b)
def floor_root(t):
    assert np.min(t)>=0 and np.max(t)<=4*Q*Q
    x=np.sqrt(t).astype(I)
    assert np.min(x)>=0 and np.max(x)<=2*Q
    x=x-(x*x>t)
    x=x+((x+1)*(x+1)<=t)
    assert np.all(x*x<=t) and np.all((x+1)*(x+1)>t)
    return x
def g_lo(v):
    assert np.min(v)>=0 and np.max(v)<=Q
    return floor_root(4*np.minimum(Q*Q,PI*np.minimum(v,Q-v)))

def box_data(box,J):
    r0,r1,R0,R1=box
    assert 0<=r0<r1<R0<R1<=Q
    k=np.arange(J,dtype=I)
    # Use monotonicity in r,R and t to round an enclosing physical level interval.
    v0=((J-k)*r0+k*R0)//J
    v1=ceil((J-k-1)*r1+(k+1)*R1,J)
    g=np.minimum(g_lo(v0),g_lo(v1))
    th0=max(0,min(Q,((MU0-r1)*Q)//(R1-r1)))
    th1=max(0,min(Q,ceil((MU1-r0)*Q,R0-r0)))
    assert th0<=th1
    return r0,R0-r1,th0,th1,k,g

def score(J,data,candidates):
    r0,d,th0,th1,k,g=data
    m=candidates[:,0,None]
    n=candidates[:,1,None]
    assert np.min(candidates)>=-Q and np.max(candidates)<=2*Q
    # Round an upper bound on the nonnegative affine multiplier for every slab.
    ms=np.maximum(0,np.maximum(ceil((J-k)*m+k*n,J),
                                  ceil((J-k-1)*m+(k+1)*n,J)))
    rat=np.where(ms>0,np.minimum(Q,ceil(ms*Q,np.maximum(1,g))),0)
    s=floor_root(Q*Q-rat*rat)
    charge=np.minimum(2*s,s+Q//2)
    integer_integral=(charge.sum(axis=1)//J)*d//Q
    avg=np.minimum(m*(Q-th0)+n*th0,m*(Q-th1)+n*th1).ravel()//(2*Q)
    return r0+avg+integer_integral

def check(box):
    G=g_lo(np.array(box,dtype=I))
    m0,n0=int(min(G[:2])),int(min(G[2:]))
    def bounded(u,step):
        return sorted(set([0,u]+list(range(u,-Q-1,-step))))
    data=box_data(box,J)
    candidates=np.array([(m,n) for m in bounded(m0,Q//4) for n in bounded(n0,Q//4)],dtype=I)
    coarse=score(J,data,candidates)
    best=int(coarse.max())
    if best>3*Q//2:
        return best
    # Deterministic full lattice refinement around the four best coarse witnesses.
    # Every refined candidate is checked by the same full directed 512-panel sum.
    order=np.argsort(coarse,kind="stable")
    step=Q//32
    vals=set()
    for m,n in candidates[order[-4:]]:
        m,n=int(m),int(n)
        for i in range(-5,6):
            for j in range(-5,6):
                vals.add((min(m0,max(-Q,m+i*step)),min(n0,max(-Q,n+j*step))))
    candidates=np.array(sorted(vals),dtype=I)
    return max(best,int(score(J,data,candidates).max()))

def grid(a,b,step=1000000):
    e=list(range(a,b,step))+[b]
    return list(zip(e,e[1:]))
def audit(rlo,rhi,Rlo,Rhi):
    passed=analytic=0
    gap=Q
    row=[(r0,r1,R0,R1) for r0,r1 in grid(rlo,rhi) for R0,R1 in grid(Rlo,Rhi)]
    for box in row:
        _,r1,R0,_=box
        if r1<=CUTOFF and R0>=Q-CUTOFF:
            analytic+=1
            continue
        val=check(box)
        assert val>3*Q//2,(box,val)
        passed+=1
        gap=min(gap,val-3*Q//2)
    assert passed+analytic==len(row)
    print(rlo,rhi,Rlo,Rhi,"passed",passed,"analytic",analytic,"min gap",gap,flush=True)

if __name__=="__main__":
    audit(0,31900000,MU0,Q)
    audit(0,MU1,68100000,Q)
    print("PASS: complete exterior-range certificate")
