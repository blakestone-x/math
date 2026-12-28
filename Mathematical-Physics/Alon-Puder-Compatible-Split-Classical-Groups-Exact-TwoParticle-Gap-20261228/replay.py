#!/usr/bin/env python3
"""Exact rational finite-matrix check for the compatible-split example.

Requires Python 3 and SymPy.  This verifies the displayed characteristic
polynomials and isolates the exact spectral gap using rational intervals.
"""
from itertools import combinations_with_replacement
from math import factorial
import sympy as s

n = 4
z = s.Symbol("z")
# zero-based actual update blocks; all rates 1
blocks = [tuple(j for j in range(n) if j != i) for i in range(n)]
blocks += [(2, 3), (0,)]
holes = [set(range(n)) - set(B) for B in blocks]
for A in holes:
    for C in holes:
        assert A <= C or C <= A or not A & C or A | C == set(range(n))

def generator(particle_count, theta):
    states = [tuple(c.count(i) for i in range(n))
              for c in combinations_with_replacement(range(n), particle_count)]
    L = s.zeros(len(states))
    for block in blocks:
        B = set(block)
        R = s.zeros(len(states))
        for i, a in enumerate(states):
            k = sum(a[j] for j in B)
            for j, b in enumerate(states):
                if any(a[h] != b[h] for h in range(n) if h not in B):
                    continue
                R[i, j] = (s.Integer(factorial(k)) *
                           s.prod(s.rf(theta, b[h])/factorial(b[h]) for h in B)
                           / s.rf(theta*len(B), k))
            assert sum(R[i, j] for j in range(len(states))) == 1
        assert R*R == R
        L += s.eye(len(states)) - R
    return L

base = z*(3*z-11)*(3*z-8)**2/27
assert s.expand(generator(1,s.Integer(1)).charpoly(z).as_expr()-base)==0

expected = {
    s.Rational(1,2): z*(z-5)*(3*z-11)*(3*z-8)**2*(5*z-21)*(5*z-16)*
        (25*z**3-265*z**2+912*z-1016)/16875,
    s.Integer(1): z*(z-5)*(3*z-11)*(3*z-8)**2*(6*z-25)*(6*z-19)*
        (36*z**3-384*z**2+1335*z-1510)/34992,
    s.Integer(2): z*(z-5)*(3*z-11)*(3*z-8)**2*(7*z-29)*(7*z-25)*(7*z-22)*
        (7*z**2-50*z+84)/64827,
}
for theta, polynomial in expected.items():
    L = generator(2,theta)
    actual = L.charpoly(z).as_expr()
    assert s.expand(actual-polynomial)==0
    # Remove only the constant eigenfunction; this example has simple zero.
    nonconstant = s.Poly(s.cancel(actual/z),z)
    assert nonconstant.eval(0)!=0
    roots = nonconstant.intervals(eps=s.Rational(1,100000))
    smallest = roots[0][0]
    if theta == s.Rational(1,2):
        assert s.Rational(2530,1000)<smallest[0]<=smallest[1]<s.Rational(2531,1000)
    elif theta == 1:
        assert s.Rational(2632,1000)<smallest[0]<=smallest[1]<s.Rational(2633,1000)
    else:
        assert smallest==(s.Rational(8,3),s.Rational(8,3))
    print("theta =",theta)
    print("  exact charpoly:",s.factor(actual))
    print("  least nonconstant root interval:",smallest)
print("All exact rational checks passed.")
