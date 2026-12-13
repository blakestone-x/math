"""Independent finite rational diagnostics; no approximation to the Gaussian theorem.
Python 3.9+ standard library. Run with assertions enabled.
"""
from fractions import Fraction as F
from itertools import product


def primitives():
    # A finite-grid analogue of the centered primitive blend. The extra
    # negative drift is at most M/steps, removable by constant contraction.
    cases=0
    for M in range(1,5):
        for n in range(2,14):
            for a,b,s,t in product(range(M+1),range(M+1),(-1,1),(-1,1)):
                one=[(a+s*i)%(M+1) for i in range(n+1)]
                two=[(b+t*i)%(M+1) for i in range(n+1)]
                # Every centered sawtooth is built with unit falling slope.
                def center(seq):
                    out=[seq[0]]
                    for x in seq[1:]:
                        out.append(max(out[-1]-1,x))
                    return [u-F(M,2) for u in out]
                v,w=center(one),center(two)
                x=[((n-i)*v[i]+i*w[i])/n for i in range(n+1)]
                assert max(map(abs,x))<=F(M,2)
                assert min(y-z for y,z in zip(x[1:],x))>=-1-F(M,n)
                x=[z*n/(M+n) for z in x]
                measure=[1+y-z for y,z in zip(x[1:],x)]
                assert min(measure)>=0
                for i in range(n):
                    discrepancy=F(0)
                    for mass in measure[i:]:
                        discrepancy+=mass-1
                        assert abs(discrepancy)<=M
                cases+=1
    return cases


def dk(x):
    # Discrete diagnostic kernel only, not the positive-part kernel.
    return F(1,2**(x*x))


def lower_dual(H,M):
    # On a finite integer interval, unit background, integer masses,
    # optimize sum H_i lambda_i over all interval discrepancies <= M.
    # State is any integer primitive value in [0,M]. Counts refer to
    # paths, so shifts of a primitive are not identified by convention.
    cost=[(F(0),1) for _ in range(M+1)]
    for z in H:
        # lambda=1+j-i from state i to j; require i<=j+1.
        nxt=[]
        best=None
        for j in range(M+1):
            for i in ([0,1] if not j else ([j+1] if j<M else [])):
                val=cost[i][0]-i*z
                if best is None or val<best:
                    best,ways=val,cost[i][1]
                elif val==best:
                    ways+=cost[i][1]
            nxt.append((best+(1+j)*z,ways))
        cost=nxt
    val=min(p for p,n in cost)
    return val,sum(n for p,n in cost if p==val)


def sharp():
    gates=shifts=0
    for R in range(1,6):
      for j in (2*R+2,2*R+4):
        for h in (1,3,4):
            M=2*j+1-h
            grid=range(-j-4,j+5)
            target=[h if not x else int(abs(x)>j) for x in grid]
            def S(x,r):return (dk(x-r)+dk(x+r))/2
            z=S(j,R)/2
            alpha=dk(R)-z
            assert 0<alpha<dk(R)
            H=[S(x,R)-alpha*dk(x) for x in grid]
            W=[min(y,z) for y in H]
            assert all((val>=z)==(abs(x)<=j) for x,val in zip(grid,H))
            assert all(H[x+len(grid)//2]>H[x+1+len(grid)//2] for x in range(j,j+4))
            # Direct full-interval test on the presumed optimizer.
            cum=[0]
            for m in target:cum.append(cum[-1]+m-1)
            assert max(cum)-min(cum)==M
            candidate=sum(m*y for m,y in zip(target,H))
            assert candidate==sum(W)-M*z
            assert lower_dual(H,M)==(candidate,1)
            gates+=1
            # Test asymmetric competing peak at every other interior
            # integer location and half-width, without guessing its shape.
            for r in range(1,R+1):
                for t in range(1-r,r):
                    if (r,t)==(R,0): continue
                    # Use the localized multiplier, not the central
                    # plateau multiplier: its strict test is local only.
                    weight=F(r-t,2*r)
                    coeff=F(1,2**(r*r-t*t))
                    G=[weight*dk(x+r)+(1-weight)*dk(x-r)-coeff*dk(x-t)
                       for x in grid]
                    assert min(G)>=0
                    L=sum(m*S(x,R) for x,m in zip(grid,target))
                    U=sum(m*dk(x) for x,m in zip(grid,target))
                    assert L-coeff*U<0<=lower_dual(G,M)[0]
                    shifts+=1
    return gates,shifts


def ceiling():
    # Check the discrete layer cake and maximum independently by DP.
    cases=0
    for width,M in product(range(1,13),range(1,10)):
        G=[dk(x) for x in range(-width,width+1)]
        assert lower_dual([-q for q in G],M)==(-sum(G)-M,1)
        cases+=1
    return cases


if __name__=="__main__":
    if not __debug__:raise RuntimeError("Assertions required")
    print("Blended and drift-corrected primitive windows:",primitives())
    print("Discrete unique ceiling checks:",ceiling())
    print("Clipped centered optimizers; strict shorter or shifted comparisons:",sharp())
    print("Exact discrete diagnostics only: PASS")
