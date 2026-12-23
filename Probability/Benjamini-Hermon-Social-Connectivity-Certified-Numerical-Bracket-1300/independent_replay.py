#!/usr/bin/env python3
"""Independent replay. Exact Fraction uniformization weights (no iterative
rounding), separately constructed pointwise cell bounds and integer matvec."""
from fractions import Fraction as F
from math import factorial
import numpy as np
B=10**8; L=16; R=100; M=96
def fl(x): return x.numerator//x.denominator
def ce(x): return -fl(-x)
def expneg(z, up):
    # direct summation, Taylor remainder alternating sign for e^-z
    n=80 if up else 81
    return min(F(1),max(F(0),sum(((-z)**j/factorial(j) for j in range(n+1)),F(0))))
def tail(z,k): return z**k/factorial(k)/(1-z/F(k+1))
# numerator of killed P^r 1 with common denominator (L+1)^r;
# stationary weights without e^-1 have denominator L!.
vals=[1]*L; pj=[]
for r in range(R+1):
    pj.append(F(sum(vals[k-1]*(factorial(L)//factorial(k)) for k in range(1,L+1)),
                factorial(L)*(L+1)**r))
    vals=[(L-k)*vals[k-1]+(k*vals[k-2] if k>1 else 0)+(vals[k] if k<L else 0) for k in range(1,L+1)]
def busy(t,T,up):
    x=(L+1)*t
    prob=expneg(x+1,up)*sum((pj[r]*x**r/factorial(r) for r in range(R+1)), F(0))
    if up: prob+=tail(x,R+1)+tail(1+T,L+1)
    prob=min(F(1),max(F(0),prob))
    return (ce if up else fl)(B*prob)
def replay(T,up):
    h=T/M; rd=ce if up else fl
    ex=[expneg(i*h,up) for i in range(M+1)]
    q=np.array([busy(i*h,T,up) for i in range(M+1)],dtype=np.int64)
    # use cells with explicit coordinate ranges, and separate labels for edges.
    cells=[('full',0,M,0,0,M,M)]
    cells += [('left',-1,j,0,0,j,j+1) for j in range(M)]
    cells += [('right',j,M,j,j+1,M,M) for j in range(M)]
    cells += [('inner',i,j,i,i+1,j,j+1) for i in range(M) for j in range(i,M)]
    C=len(cells)
    mass=[]; lookup={}
    for ix,(kind,i,j,a,A,b,U) in enumerate(cells):
        lookup[(kind,i if kind!='full' else 0,j)]=ix
        vol=F(1) if kind=='full' else h if kind!='inner' else h*h/F(2 if i==j else 1)
        gap=max(0,b-A) if up else U-a
        mass.append(rd(B*vol*ex[gap]))
    mass=np.array(mass,dtype=np.int64)
    assert int(mass.max())*B+B <2**63
    a,A,b,U=np.array([c[3:] for c in cells],dtype=np.int64).T
    S=np.empty((C,C),dtype=np.int64)
    for i in range(C):
        if up:
            gap=np.maximum(0,np.maximum(a[i]-U,a-U[i]))
            overlap=(a[i]<U)&(a<U[i])&(a[i]<U[i])&(a<U)
        else:
            gap=np.maximum(0,np.maximum(A[i]-b,A-b[i]))
            overlap=(A[i]<b)&(A<b[i])&(A[i]<b[i])&(A<b)
        # equivalent to max start < min end for nonempty extremal intervals.
        S[i]=(np.where(overlap,B,q[gap])*mass+(B-1 if up else 0))//B
    # Explicit prefix matrix indexed by bin of distinguished start.
    Wpre=np.zeros((M,C),dtype=np.int64)
    for r in range(M):
        for c,(kind,i,j,*_) in enumerate(cells):
            if kind not in ('left','inner') or j>r: continue
            if j<r: Wpre[r,c]=mass[c];continue
            if kind=='left': last=ex[r if up else r+1]
            elif i<r: last=h*ex[max(0,r-i-1) if up else r+1-i]
            else: last=h if up else F(0)
            Wpre[r,c]=(int(mass[c]) if up else 0)+rd(B*last)
    # Suffix: direct reflection assignment rather than inverse indexing.
    ref=[]
    for kind,i,j,*_ in cells:
        if kind=='full': new=('full',0,M)
        elif kind=='left': new=('right',M-1-j,M)
        elif kind=='right': new=('left',-1,M-1-i)
        else: new=('inner',M-1-j,M-1-i)
        ref.append(lookup[new])
    W=np.zeros((C,C),dtype=np.int64)
    for c,(kind,i,j,*_) in enumerate(cells):
        if kind in ('inner','right'): W[c]+=Wpre[i]
        if kind in ('inner','left'): W[c]+=Wpre[M-1-j,ref]
    assert not W[0].any() and not W[:,0].any()
    def mul(A,v):
        assert int(A.max())*C+B<2**63
        assert int(A.sum(axis=1).max())*int(v.max())+B<2**63
        return (A@v+(B-1 if up else 0))//B
    v=np.full(C,B,dtype=np.int64)
    for _ in range(8):
        u=mul(S,mul(W,v)); vmax=int(u.max())
        v=np.array([max(1,B*int(y)//vmax) for y in u],dtype=np.int64)
    u=mul(S,mul(W,v))
    ratios=[F(int(a),int(b)) for a,b in zip(u[1:],v[1:])]
    bound=(max if up else min)(ratios)
    assert (bound<1 if up else bound>1), bound
    print(T,'upper' if up else 'lower',bound,'active',C-1,flush=True)
if __name__=='__main__':
    replay(F(47,100),True)
    replay(F(49,100),False)
