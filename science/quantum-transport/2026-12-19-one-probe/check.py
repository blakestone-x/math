"""Rational checks of local support prices and capacity accounting."""

from fractions import Fraction as F
from itertools import product, combinations_with_replacement


def affine_prices():
    # Sample f_H - f_A and f_A - f_C with arbitrary magnitudes and correct signs.
    values = [F(-2), F(-1, 2), F(0), F(1, 2), F(2)]
    count = 0
    for a,b,k,l,g1,g2 in product(values,values,values,values,[F(1,3),F(4)],[F(1,5),F(3)]):
        p = k*a+l*b
        if k <= 0 and l <= 0:
            w = k*a
        elif k >= 0 and l >= 0:
            w = l*b
        elif k >= 0:
            w = 0
        else:
            w = p
        u,v = a*g1,b*g2
        assert max(0,w*u)+max(0,(p-w)*v) <= max(0,p*(u+v))
        count += 1
    return count


def capacity_cases():
    count = 0
    for m in range(5):
        for budgets in combinations_with_replacement([1,2,3],m):
            allocations = [[(a,b) for a in range(n+1) for b in range(n+1-a)]
                           for n in budgets]
            options = set((sum(a for a,b in pairs),sum(b for a,b in pairs),
                           sum(max(a,b) for a,b in pairs))
                          for pairs in product(*allocations))
            for h,c in product(range(1,5), repeat=2):
                direct = range(min(h,c)+1)
                observed = max(d+z for u,v,z in options for d in direct
                               if d+u <= h and d+v <= c)
                wanted = max(d+min(h-d,n)+min(c-d,sum(budgets)-n)
                             for d in direct for mask in product((0,1),repeat=m)
                             for n in [sum(i*j for i,j in zip(budgets,mask))])
                compact = max(min(h+c,h+sum(budgets)-n,c+n)
                              for mask in product((0,1),repeat=m)
                              for n in [sum(i*j for i,j in zip(budgets,mask))])
                assert observed == wanted == compact
                if h == c == 1:
                    assert wanted == (1 if m < 2 else 2)
                count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Use Python without -O")
    print("PASS", affine_prices(), "affine price cases")
    print("PASS", capacity_cases(), "capacity allocations")
