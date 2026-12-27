"""Exact sign certificates for the simultaneous parameter choices in the paper."""
from sympy import Poly, Rational, Symbol, binomial, cancel, expand, factor

x = Symbol("x")  # x=(2-gamma^2/2)/2, 0<x<1
b = 2*x
c = 2-b
zeta = lambda t: (2+c)*t-c*t**2
s = 1 + b/8
q = 1 + b/16
kappa = Rational(1, 32)
p = 1 + kappa*b**2/512
eta = kappa*b**2/1024
d2 = (kappa-eta)*c
tau = d2/8
pprime = 1+(s-1)*d2/8


def positive(name, value):
    """Strip endpoint zeros. Give a Bernstein certificate of strict positivity."""
    num, den = cancel(value).as_numer_denom()
    assert den.is_Integer and den > 0
    a = h = 0
    while not num.subs(x, 0):
        num = cancel(num/x)
        a += 1
    while not num.subs(x, 1):
        num = cancel(num/(1-x))
        h += 1
    poly = Poly(num, x)
    n = poly.degree()
    coeff = [sum(poly.nth(i)*binomial(k, i)/binomial(n, i)
                 for i in range(k+1)) for k in range(n+1)]
    # The actual Bernstein coefficients of num/den are coeff/den.
    assert min(coeff) > 0
    assert expand(sum(t*binomial(n, k)*x**k*(1-x)**(n-k)
                      for k, t in enumerate(coeff))-num) == 0
    print(name, "x^%d (1-x)^%d degree %d min %s" % (a, h, n, min(coeff)/den))


positive("moment range", 2-c*s)
positive("grid moment", zeta(s)-2)
positive("coupling", kappa/2-eta)
positive("conditional range", s-p*q)
positive("counts", kappa*(zeta(p*q)-2)-2*eta*(q-1)-q*(p-1))
positive("masses", kappa*(zeta(q)-2)-2*eta*(q-1))
positive("exception moment", s-pprime)
positive("exception", 1-(1+tau)*pprime+d2*(s-pprime)/(s-1))
positive("harmonic rank and trace", Rational(1, 8)-kappa-tau)
assert factor(zeta(1)-2) == 0
print("All displayed inequalities hold throughout 0 < gamma < 2.")
