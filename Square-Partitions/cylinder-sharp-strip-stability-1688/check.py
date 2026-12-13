"""Exact checks for cylinder-specific phase and label optimization.

The step-function probes exercise the overlap comparisons only. They do
not approximate the curvature or serve as proof of the geometric bounds.
"""
from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise RuntimeError("Run without disabling assertions")


def arithmetic():
    lower=4*F(314,100)/3-F(1733,1000)
    assert F(1733,1000)**2>3
    assert lower>1 and F(1,1)/lower<F(408,1000)
    # X=n*epsilon^3 <=4 for the guard; epsilon^3 <= 10^-12.
    assert F(4,1)/(2*lower)**2 < F(408,1000)**2
    assert 50**2*F(1,10**12)<=F(5,100000)**2
    assert F(40805,100000)**2<F(1,6)
    assert 10-9-12*F(1,20)==F(2,5)
    # Ratios in (4) use the inequality (1-a)(1+a)^2<=32/27.
    for i in range(101):
        a=F(i,100)
        assert 32-27*(1-a)*(1+a)**2==(3*a-1)**2*(3*a+5)
    # Basic periodic slot guards at M >= .5806 and n>=3.
    M=F(2903,5000)
    assert 3*M/2+F(2,100)<2*M and M/2+F(2,100)<M-F(2,100)
    assert M/4>4*F(1,10**8)
    print("Scalar guards passed.")


def center():
    checks=0
    for n in range(3,8):
        for moves in product(range(-2,3),repeat=n):
            # n cuts of the split rectangle; the last chamber balances.
            changes=moves+(-sum(moves),)
            delta=sum(max(0,k) for k in changes)
            prefixes=[sum(moves[:j+1]) for j in range(n)]
            z2=max(prefixes)+min(prefixes)
            assert abs(z2)<=2*delta
            assert all(abs(2*h-z2)<=delta for h in prefixes)
            checks+=1
    print("Centered cyclic prefix checks:",checks)


def assignment(A):
    # Dot product with a permutation matrix, maximizing total overlap.
    f={0:0}
    for row in A:
        h={}
        for mask,g in f.items():
            for j,val in enumerate(row):
                if not (mask>>j)&1:
                    u=mask|(1<<j)
                    h[u]=max(h.get(u,-1),g+val)
        f=h
    return f[(1<<len(A))-1]


def remote():
    probes=[(30,23,17,10,9,7,0,0),(31,13,7,5,0,0,0,0),
            (41,2,1,0),(12,8,0,0,0),(6,0,0)]
    checks=0
    A=1000
    for n in range(3,10):
        H=n*A
        j0=(n+1)//2
        for U in probes:
            # Equal-width columns with lens half-height U[x].
            l=len(U)
            assert sum(U)%l==0
            h=sum(U)//l
            v=2*h
            cuts=[j*A+(h if j<j0 else -h) for j in range(1,n)]
            intervals=[]
            for u in U:
                row=[u]+cuts+[H-u]
                intervals+=[(i,row[i],row[i+1]) for i in range(n)]
                intervals += [(j0-1,0,u),(j0-1,H-u,H)]
            for i in range(n):
                assert sum(b-a for k,a,b in intervals if i==k)==l*A
            # The optimal overlap over all permutations is convex on
            # each phase subinterval between consecutive breakpoints:
            # each fixed assignment has affine overlap there.
            ts={-A//2,0,A//2}
            for _,a,b in intervals:
                for e in [a,b]:
                    ts.add((e+A//2)%A-A//2)
            best=n*l*A
            for t in ts:
                matrix=[[0]*n for _ in range(n)]
                for i,a,b in intervals:
                    for j in range(n):
                        for k in [-1,0,1]:
                            lo=j*A+t+k*H
                            matrix[i][j]+=max(0,min(b,lo+A)-max(a,lo))
                cost=l*H-assignment(matrix)
                best=min(best,cost)
                if abs(t)<=A//4:
                    analytic=l*sum(abs(c-(j+1)*A-t) for j,c in enumerate(cuts))
                    analytic+=v*l+sum(max(0,abs(t)-u) for u in U)
                    assert analytic==cost
                checks+=1
            expected=(n+1)*h*l
            if n%2==0:
                expected-=sum(min(h,u) for u in U)
            assert best==expected and best>=n*h*l
    print("Phase-breakpoint comparisons with unrestricted permutations:",checks)


if __name__=="__main__":
    arithmetic()
    center()
    remote()
