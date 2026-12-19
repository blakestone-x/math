"""Sparse integer polynomial system for the scalar switch optimum."""
from collections import defaultdict
from itertools import product

def system(n):
    # Polynomials are dictionaries {power: variable index}.
    # Index -1 denotes the constant one. All other indices are variables.
    count = 0
    def part(start,end):
        nonlocal count
        v = {}
        for j in range(start,end,2):
            v[j] = count
            count += 1
        return v
    odd = n%2
    P,Q,D,E,G,J = [part(i,n-i0) for i,i0 in
                   ((odd,0),(0,odd+1),(odd,0),(1-odd,0),(odd,0),(1-odd,0))]
    P[n]=D[n]=-1
    c=count
    count+=1
    rows=[]
    def block(powers,terms):
        eq = defaultdict(lambda:defaultdict(int))
        for weight,shift,*polys in terms:
            for factors in product(*(p.items() for p in polys)):
                exponent=shift+sum(j for j,k in factors)
                indices=tuple(sorted(k for j,k in factors if k!=-1))
                eq[exponent][indices]+=weight
        for degree in powers:
            rows.append([(v,m) for m,v in eq.pop(degree).items() if v])
        assert all(not any(r.values()) for r in eq.values())
    block(range(0,2*n,2),[(1,0,P,P),(1,0,Q,Q),(-1,0,D,D),(-1,0,E,E)])
    h={0:c}
    rhs=[(-2,0,h,D,E)] if odd else [(-1,0,h,D,D),(1,0,h,E,E)]
    block(range(odd,2*n+1,2),[(1,2,P,Q),(-1,0,P,Q)]+rhs)
    block(range(0,2*n,2),[(1,0,Q,Q),(-2,0,G,D),(-2,0,J,E)])
    assert len(rows)==count
    return rows,(P,Q,D,E,G,J),c
