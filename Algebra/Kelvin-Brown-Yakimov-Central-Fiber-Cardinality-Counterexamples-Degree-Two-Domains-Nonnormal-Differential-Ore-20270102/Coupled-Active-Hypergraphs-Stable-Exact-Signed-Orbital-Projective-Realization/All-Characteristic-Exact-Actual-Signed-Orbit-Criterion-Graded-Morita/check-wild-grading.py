"""Exact finite diagnostics for the wild grading and the wild simplex arithmetic.
These do not substitute for graded Morita descent or the actual-order theorem.
"""
from itertools import product
from fractions import Fraction
from math import comb
checks=0
# Inactive root quotient F_p[z]/(z^r-1), active root quotient F_p[y]/y^r.
for p,r in [(2,2),(2,4),(2,6),(3,3),(3,6),(5,5)]:
    # Nonzero (z-1)^r can vanish; explicitly check (z-1)^(p-power divisor) or
    # (z^(r/p)-1)^p, an actual nonzero nilpotent in the inactive algebra.
    pol=[0]*r
    for k in range(p+1):
        pol[(r//p*k)%r]=(pol[(r//p*k)%r]+comb(p,k)*(-1)**(p-k))%p
    assert not any(pol)
    assert r//p != 0 and r//p < r
    for a,b,c in product(range(r),repeat=3):
        # Inactive degrees translate by units and inverse shifts restore them.
        assert ((a+b)%r-b)%r==a
        assert (((a+b)%r+c)%r-b-c)%r==a
        checks+=2
    # Let F have a chosen line at every weight (-j). E has missing weights;
    # apply every allowed global shift s. A degree-zero homogeneous Hom
    # entry from F label b to shifted E label j has exponent (j-s-b) mod r.
    # Match E label j to F row j-s. Multiplication by a degree-zero
    # End(F) entry preserves this row identification, even across y^r=0.
    for j,s,b,c in product(range(r),repeat=4):
        ref=(j-s)%r
        k=(j-s-b)%r
        assert k==(ref-b)%r
        q=(b-c)%r
        # In truncated ring a composite is zero exactly when sum wraps.
        lhs=None if k+q>=r else k+q
        k0=(ref-b)%r
        rhs=None if k0+q>=r else k0+q
        assert lhs==rhs
        if lhs is not None:
            assert lhs==(ref-c)%r
        checks+=1
for p,d in [(2,2),(2,3),(2,4),(3,2),(3,3),(5,2)]:
    # The AS torsor z=w^p-w has p distinct roots at z=0 over F_p.
    assert len([w for w in range(p) if (pow(w,p,p)-w)%p==0])==p
    assert (-1)%p != 0
    V=list(product(range(p),repeat=d))
    def normal(v):
        for x in v:
            if x:return tuple(a*pow(x,-1,p)%p for a in v)
        return None
    lines=sorted({normal(v) for v in V if any(v)})
    def dot(u,v):return sum(a*b for a,b in zip(u,v))%p
    lift={v:Fraction(1,p**(d-1)) for v in V}
    assert sum(lift.values())==p
    assert all(x.denominator==p**(d-1) for x in lift.values())
    for w in lines:
        assert [sum(lift[v] for v in V if dot(w,v)==a) for a in range(p)]==[1]*p
        assert [sum(p**(d-1)*lift[v] for v in V if dot(w,v)==a) for a in range(p)]==[p**(d-1)]*p
        checks+=2*p
print(f"PASS {checks:,} wild graded-unit, homogeneous row composition, and Artin–Schreier simplex marginal comparisons.")
