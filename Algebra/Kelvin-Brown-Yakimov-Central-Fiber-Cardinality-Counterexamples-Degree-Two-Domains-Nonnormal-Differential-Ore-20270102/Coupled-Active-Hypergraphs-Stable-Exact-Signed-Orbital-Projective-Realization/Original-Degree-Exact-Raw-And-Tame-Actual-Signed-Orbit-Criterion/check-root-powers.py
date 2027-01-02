"""Finite integer checks for the reflexive root-power formulas.
No claim of formal verification of the general lattice/descent theorem.
"""
from itertools import product
checks=0
for e in range(2,13):
    base=[[int(a<b) for b in range(e)] for a in range(e)]
    radical=[[int(a<=b) for b in range(e)] for a in range(e)]
    def power(r):
        return [[-(-(r+b-a)//e) for b in range(e)] for a in range(e)]
    cur=base
    assert cur==power(0)
    for r in range(1,3*e+1):
        cur=[[min(cur[a][j]+radical[j][b] for j in range(e))
               for b in range(e)] for a in range(e)]
        assert cur==power(r)
        checks+=e*e
    for j,k in product(range(e),repeat=2):
        u,v=power(j),power(k)
        carry,l=divmod(j+k,e)
        z=power(l)
        for a,b in product(range(e),repeat=2):
            assert min(u[a][h]+v[h][b] for h in range(e))==carry+z[a][b]
            checks+=1
    for a,b in product(range(e),repeat=2):
        assert min(e*power(j)[a][b]-j for j in range(e))==b-a
        checks+=1
# Two occupied diagonal cells (0,0) and (1,1), two quadratic axes.
# For the first crossed radical the diagonal products have exponents
# (2,0) from staying and (1,1) from crossing and returning;
# neither monomial divides x_1, so ordinary I_1^2 != x_1 B.
cells=((0,0),(1,1))
def exp(a,b):
    return (int(a[0]<=b[0]),int(a[1]<b[1]))
for a in cells:
    products={tuple(x+y for x,y in zip(exp(a,z),exp(z,a))) for z in cells}
    assert products=={(2,0),(1,1)}
    assert not any(all(x<=y for x,y in zip(u,(1,0))) for u in products)
# The divisorial localizations separately pick min x_1 and min x_2,
# recovering the principal exponent (1,0).
    assert tuple(min(u[i] for u in products) for i in range(2))==(1,0)
print(f"PASS {checks:,} exact radical path, carry and root-minimum checks; missing-cell counterexample verified.")
