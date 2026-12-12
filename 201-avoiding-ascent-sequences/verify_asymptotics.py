"""Exact algebra for the A202062 asymptotic (Python 3 + SymPy).

The proof of analytic continuation, the branch choice, and transfer is in
asymptotics.md. Printed decimals are illustrative; all assertions are exact.
"""
import sympy as s

z, w, T, S, m = s.symbols("z w T S m")
t = 1 - z
D = 1 - 8*z + 5*z**2 + z**3
A = (1-z+z**2)*(1+229*z+270*z**2-1695*z**3+1430*z**4-235*z**5+z**6)
B = (1-522*z-8955*z**2+37950*z**3-70998*z**4+131562*z**5
     -253239*z**6+316290*z**7-218058*z**8+80090*z**9
     -14631*z**10+510*z**11+z**12)

# Recheck the cubic normalization of the batch-35 closed form.
P = w**3-(2+z-2*z**2)*w**2+t**2*(1+z**2)*w-t**4*z
M = (2+26*z-115*z**2+166*z**3-111*z**4+42*z**5-10*z**6
     +(6-36*z+72*z**2+12*z**3-54*z**4+12*z**5)*w
     +(-9+30*z-45*z**2+12*z**3)*w**2)
assert s.rem(M**3-3*A*t**4*M-2*B*t**6, P, w) == 0
assert (P.subs({w: 0, z: 0}), s.diff(P, w).subs({w: 0, z: 0}),
        M.subs({w: 0, z: 0}), A.subs(z, 0), B.subs(z, 0)) == (0, 1, 2, 1, 1)
assert s.expand(A**3-B**2-1728*z*t*D**7) == 0
print("Cubic normalization and discriminant: exact")

lo, hi = (s.Rational(a, 10**8) for a in (13706333, 13706335))
for a, b in [(-7, -6), (lo, hi), (1, 2)]:
    assert D.subs(z, a)*D.subs(z, b) < 0

def bounds(poly):
    """Monomial-wise exact interval enclosure on the positive [lo, hi]."""
    terms = [(c*lo**i, c*hi**i) for (i,), c in s.Poly(poly, z).terms()]
    return sum(min(x) for x in terms), sum(max(x) for x in terms)

a0, a1 = bounds(A)
b0, b1 = bounds(B)
h = -z*s.diff(D, z)
h0, h1 = bounds(h)
assert s.Rational("29.615") < a0 <= a1 < s.Rational("29.616")
assert s.Rational("-161.172") < b0 <= b1 < s.Rational("-161.170")
assert 0 < h0 <= h1
print("Three root brackets, A > 0, B < 0 and D' < 0 at rho: exact")

# T is the square of the leading singular amplitude of G, not of its coefficients.
N = s.rem(h**7, D, z)
Q = s.rem(t*z**5*A**2, D, z)
F = T**3-1369*T**2+17839*T+1
assert s.rem(N**3-1369*N**2*Q+17839*N*Q**2+Q**3, D, z) == 0
assert s.expand(s.resultant(D, Q*T-N, z)-459986536544739960976801*F) == 0
s0 = 9*h0**7/((1-lo)*hi**5*a1**2)
s1 = 9*h1**7/((1-hi)*lo**5*a0**2)
assert 118 < s0 <= s1 < 119
g = s.expand(729*F.subs(T, S/9))
for a, b in [(-1, 0), (100, 150), (12000, 13000)]:
    assert g.subs(S, a)*g.subs(S, b) < 0
assert s.expand(g.subs(S, 4107-m)) == -m**3+49157388*m-132614778744
p2 = s.Rational(255709**2*9289, 24653006**2)
assert 0 < p2 < 1
assert 3*84**2*9289 == 4*49157388
assert s.Rational(255709*84**3*9289**2, 24653006) == 4*132614778744
mu = s.symbols("mu")
assert s.expand(mu**3*D.subs(z, 1/mu)) == mu**3-8*mu**2+5*mu+1
assert s.expand((mu**3-8*mu**2+5*mu+1).subs(mu, T+s.Rational(8, 3))) == (
    T**3-s.Rational(49, 3)*T-s.Rational(637, 27))
print("Amplitude polynomial, middle root and cosine constants: exact")

rho = next(r for r in s.nroots(D, n=55) if r.is_real and lo < r < hi)
amplitude = s.sqrt((h**7/(t*z**5*A**2)).subs(z, rho))
print("rho =", rho.evalf(18))
print("mu  =", (1/rho).evalf(18))
print("C   =", (105*amplitude/(16*s.sqrt(s.pi))).evalf(18))
