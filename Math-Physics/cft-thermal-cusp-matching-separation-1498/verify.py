"""Exact algebra and guard checks for the thermal separation proof."""
import sympy as S

z = S.Symbol("z")
i, q = S.I, S.Rational


def zero(expr):
    assert S.cancel(S.together(expr)) == 0, expr


def w(j):
    return -1 / (z - j)


# (6) and the sign after multiplication by i*w^3
for n in range(4):
    proj = 1 + i * i**n - (-1)**n - i * i**(-n)
    zero(proj - 4 * int(n == 3))
    assert (n * n) % 4 in (0, 1)
    for m in range(4):
        assert (n * n + m * m) % 4 != 3
assert sum(m*m + n*n == 4 for m in range(-2, 3) for n in range(-2, 3)) == 4
zero((-i*z)/(-1/z) - i*z**3/z)
print("PASS shell residues, vacuum bookkeeping at N=4, weight-three sign")

shifts = []
for j in range(4):
    h = w(j)
    zero(-1/h - (z-j))
    for s in (-1, 1):
        u = h + q(s, 2)
        v = 2*s - 1/u
        zero(v - 2*s*h/u)
        zero(v + 4/(z-j-2*s))
        zero(-1/v - (z-j-2*s)/4)
        zero(i*v**3 * i*u**3 + 8*s*h**3)
        # Coefficient of f(u_s) in (6) times i*h^3 is -s*h^3.
        zero(i*h**3 * (s*i) - q(1, 8)*(i*v**3*i*u**3))
        shifts.append(j+2*s)
    if j < 3:
        zero(1+w(j+1) - (2-1/(1+h)))
        zero(w(j+1) - h/(1+h))
        zero(i*w(j+1)**3 * i*(1+h)**3 - i*(i*h**3))
assert sorted(shifts) == list(range(-2, 6))
assert sum(i**j for j in range(4)) == 0
assert [sum(i**j for j in range(k)) for k in (3, 2, 1)] == [i, 1+i, 1]
assert 4 + q(1, 8)*4*2 == 5
print("PASS double inversion, cusp cancellation, four and eight tiled intervals")

# Strip checks from |x-j| <= 2, |x-j-2s| <= 4, Im z = 2.
assert q(2, 2**2+4) == q(1, 4) and q(2, 4) == q(1, 2)
assert q(8, 4**2+4) == q(2, 5) and q(8, 4) == 2
assert 2**2+4 < 3**2 and 4**2+4 < (4*2)**2
assert 3 + q(1, 2)**4 <= 4
assert 4 + 1**4 <= 5
assert 2 + 2**4 <= 18
assert 4 + q(3, 2)**4 <= 10
assert 4*q(1, 8)*10 == 5
assert 5 + 4*(4+2*q(8*5+18, 8)) == 79 < 80
print("PASS all height and defect guards; defect factor 79 < 80")

p, A = q(22, 7), q(1, 10000)
assert 16 < 2*3**2
assert 8*p*A < 1 and p/(1-8*p*A) < 4
a, h, b = S.symbols("a h b")
zero(2*(h**2+b)+72*a**2 - (h**2+2*b+12*a*h+36*a**2) - (h-6*a)**2)
zero(320*(2*(a/64-36*a**2)+72*a**2)-10*a)
assert q(1, 64)-36*A > q(1, 100)
assert 8100 + A < 91**2
print("PASS remainder, cost > a/100 and normalized RMS > sqrt(a)/91")
