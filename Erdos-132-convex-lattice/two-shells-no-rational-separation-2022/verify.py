"""Residual odd-order certificate. Exact arithmetic; Python 3.10+, SymPy 1.14."""
from itertools import permutations
from collections import Counter
from sympy import symbols, Poly, QQ, prod, factor

z = symbols("z")
def poly(p):
    return Poly(p, z, domain=QQ)

C = [2, z]
for _ in range(2,5):
    C.append((z*C[-1]-C[-2]).expand())
F = [poly(2-c).exquo(poly(2-z)).as_expr() for c in C]
torsion = poly((z+1)**2*(z**2+z-1))
for m in (2,3,4):
    stats = Counter()
    for i,j in permutations(range(1,m+1),2):
        chi = F[j]-F[i]
        for ell in range(2,m+1):
            R = F[ell]
            g = poly((2-z)*F[i]-1+chi-R).gcd(poly(chi**2-(2+z)*R))
            for r in range(2,m):
                g = g.gcd(poly(prod(R*F[r]-F[k] for k in range(1,m+1))))
            assert not g.is_zero and torsion.rem(g).is_zero
            stats[str(factor(g.monic().as_expr()))] += 1
    assert sum(stats.values()) == m*(m-1)**2
    print("m =",m,"monic gcd counts:",sorted(stats.items()))
