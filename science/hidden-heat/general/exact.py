"""Pure-Python certificates for the multi-terminal and layered examples.

The large argument combines exact integer bounds with the analytic lemmas in
Hidden-heat.tex. It does not round floating point eigenvalues to claim equality.
Run with Python 3.10+ and no -O.
"""
from fractions import Fraction as F
from itertools import permutations

def T(A):
    return [list(x) for x in zip(*A)]

def mul(A,B):
    return [[sum(x*y for x,y in zip(r,c)) for c in T(B)] for r in A]

def det(A):
    if not A:
        return 1
    return sum((-1)**i*x*det([r[:i]+r[i+1:] for r in A[1:]]) for i,x in enumerate(A[0]))

def small():
    A=[[13,-1,-1,-1],[-1,30,-9,-10],[-1,-9,21,-10],[-1,-10,-10,22]]
    v=[1,-1,-1,1]
    Q=[[int(i==j)-F(v[i]*v[j],2) for j in range(4)] for i in range(4)]
    I=[[int(i==j) for j in range(4)] for i in range(4)]
    assert mul(Q,T(Q))==I
    C=mul(mul(Q,A),T(Q))
    B=[[F(x,4) for x in r] for r in [[1,5,34],[1,4,35],[1,2,1],[1,1,2]]]
    assert mul(Q,B)==B and det(mul(T(B),B))>0
    ones=[[1]]*4
    assert mul(Q,ones)==ones
    peaks=[]
    for L,x in [(A,[5750,8960,11648,11564]),(C,[7397,7313,10001,13211])]:
        assert mul(L,ones)==mul(B,[[1]]*3)
        assert all(L[i][j]<0 for i,j in permutations(range(4),2))
        u=[[F(y,42578)] for y in x]
        assert mul(L,u)==ones
        cols=[ones]
        for _ in range(3):
            cols.append(mul(L,cols[-1]))
        krylov=det([[cell[0] for cell in v] for v in cols])
        assert abs(krylov)==216513
        peaks.append(max(x))
    assert F(max(peaks),min(peaks))==F(13211,11648)
    print('4 sites, 3 ports: exact conjugacy and rank 3, absolute Krylov determinant 216513')
    print('Exact ratio 13211/11648, or %.9f' % (13211/11648))

def dyadic(j):
    # The path has cumulative sizes 1,2,4,...,2^j.
    # A = 1 + j(3 - 2 sqrt(2)). Bound sqrt(2) by rational endpoints.
    lo=F(1414213562373095,10**15)
    hi=lo+F(1,10**15)
    assert lo*lo<2<hi*hi
    N=2**j
    r=j+1
    first=1+j*(3-2*hi)
    last=1+j*(3-2*lo)
    # Active rates in [1,32N^2] require at most 5+2j insertions.
    p=r+5+2*j
    n=N+2*(p-1)+1
    assert N/last>r+p
    assert first>F(254,100)
    print('Core %d, total %d including hub, limiting ratio at least %.8f' %
          (N,n,first))

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Re-run with assertions enabled')
    small()
    for j in (9,12,16,18,20):
        dyadic(j)
