"""Rational envelope checks, not a proof of the modular identities."""
from fractions import Fraction as F
from math import factorial, gcd

pi0, pi1 = 3, F(22,7)
N = 100
assert sum(F(12,5)**j/factorial(j) for j in range(8)) > 10
assert sum(F(1,factorial(j)) for j in range(11)) + F(2,factorial(11)) < 3
assert F(8,N) < 2*F(36,100)   # monotonicity j/N < alpha log(10)
a = F(1,10**100)
d = F(2,10**50)
U = 10
Lmax = U**2
Emin, Emax = N**2, N**2*U**4
Rmax = N*Lmax
assert d*d == 4*a
assert 100*Lmax*N*d <= 1     # NLd <= .01
assert F(51,100) < 1-F(51,100*N)
assert 2*a*5*Lmax**2*N <= F(1,10)
assert 4*pi1*a*40*Emax < 1
assert 2*pi0*F(9,10)*39/5 > 40
assert 16*F(12,5) < 40
assert F(40*Emax,10**(16*N)) < F(1,2)
assert 4*pi1*U*d + pi1*d*d < 1
assert pi1*d*d*10*Emax < 1
assert F(9,10)*pi1/N**2 < 1
assert 8*pi1*9 < 230 and 2*pi1*2*3 < 40
assert 2*pi1/10 < 1
assert 2*pi0*F(9,5) > 4*F(12,5)
assert 2*pi0*F(100,5) > 4*F(12,5)
ratio1 = 192*200000*241*N**8*F(1,10**36)
ratio2 = 192*9*pi1*100/(2*10**6)
ratio3 = 192*2410*N**6*F(1,10**390)
assert ratio1+ratio2+ratio3 < F(28,100)
assert F(2,5*N) > F(1,4*N*N)
print("PASS: uniform thermal, shift and tail estimates; squared grid error / delta^2 < 0.28.")
assert pi1*(2*d*d+2*Rmax*d) < 1
assert 2-4*a/Emin > F(14,10)**2
assert F(4,5)-F(2,N) >= F(78,100)
assert 2*F(78,100)-1-7*F(2,100) == F(42,100)
assert 4-1-7*F(2,100) == F(286,100)
ratio4 = 5*3**5*N**7*(15*723*F(1,10**42)+120*240*F(1,10**286))
assert ratio4 < F(1,10**19)
print("PASS: combined non-origin bound / origin lower bound < 10^-19.")
def example(p,q):
    b = gcd(abs(p),q)
    L = (q*q-p*p)//b
    return F(b*(q-abs(p)),1000*q*L**2*N**3), F(1,5*L**2*N)
assert example(0,2) == (F(5,10**10),F(1,2000))
assert example(1,2) == (F(1,18000*N**3),F(1,45*N))
print("PASS: examples at N=100, (p,q)=(0,2) and (1,2).")
