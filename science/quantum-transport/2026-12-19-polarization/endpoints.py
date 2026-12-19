"""Numerical evaluation of the fixed-ratio coefficient. Diagnostics, not a certificate.

Run python3 endpoints.py for the default checks, or pass specific positive
ratios in [1e-3, 1e6] as arguments. Uses only the Python standard library.
"""
import math as m
import sys
from functools import lru_cache

A, B = m.pi**2 / 2, m.log(2)
FLOOR = 3 / A


def logs(rho):
    """Log G and log J where J=-G'. G=rho/S(1/rho)."""
    if rho >= 4:
        # The neglected terms here are exponentially small. Checked against
        # the direct sum at and beyond the join in diagnostics().
        s = A*rho-B
        return m.log(rho/s), m.log(B)-2*m.log(s)
    u = .5/rho
    # S = 4 exp(-u) * a, -dS/du = 4 exp(-u) * b.
    # Expand f in positive odd exponentials. Each sum over sites is geometric.
    q2 = m.exp(-2*u)
    terms = []
    dterms = []
    y = 1.
    j = 1
    while y > 1e-21:
        w = y*y*q2
        terms.append(y/(j*(1-w)))
        dterms.append(y*(1+w)/(1-w)**2)
        j += 2
        y *= q2
    a, b = m.fsum(terms), m.fsum(dterms)
    lg = m.log(rho/(4*a)) + u
    lj = m.log((u*b-a)/(4*a*a)) + u
    return lg, lj


def direct(rho):
    """Independent sum over sites, differentiating log coth directly."""
    s, p = [], []
    for j in range(1 + int(50*rho)):
        x = (j+.5)/rho
        z = m.exp(-x)
        s.append(4*m.atanh(z))
        p.append(2*x/m.sinh(x))
    t = m.fsum(s)
    return m.log(rho/t), m.log((m.fsum(p)-t)/t**2)


@lru_cache(None)
def quadrature(n):
    """Gauss-Legendre nodes on [0,1] for even n, Newton iteration."""
    assert n > 0 and n % 2 == 0
    out = []
    for j in range(n//2):
        x = m.cos(m.pi*(j+.75)/(n+.5))
        for _ in range(20):
            p, q = 1., x
            for k in range(2, n+1):
                p, q = q, ((2*k-1)*x*q-(k-1)*p)/k
            dq = n*(p-x*q)/(1-x*x)
            h = q/dq
            if abs(h) < 2e-16:
                break
            x -= h
        else:
            raise ArithmeticError("Gauss-Legendre iteration")
        w = 1 / ((1-x*x)*dq*dq)
        out.extend([((1-x)/2, w), ((1+x)/2, w)])
    return out


def param(r, n):
    """Use (2), returning lambda, log C, log(C-floor), log J."""
    lg, lj = logs(r)
    # For small R the mass is at s close to 1. For larger R the
    # nonlinear region is nearer s=0.
    terms = []
    for x, w in quadrature(n):
        if r < .25:
            s, ds = 1-x**4, 4*x**3
        else:
            s, ds = x*x, 2*x
        terms.append(w*ds*m.exp(lj-logs(r*s)[1]))
    a = m.fsum(terms)
    lam = 6*r*(1-a)
    lc = m.log(3) + lg + m.log1p((r*a)*m.exp(lj-lg))
    if r >= 4:
        excess = 3*(B/(A*(A*r-B))+r*a*m.exp(lj))
        lex = m.log(excess)
    else:
        lex = lc + m.log1p(-FLOOR*m.exp(-lc))
    return lam, lc, lex, lj


def solve(lam, n=128):
    """Use monotonicity of lambda(R) and a bracketed secant iteration."""
    if not 1e-3 <= lam <= 1e6:
        raise ValueError("supported numerical range is [1e-3, 1e6]")
    low, high = lam/6, lam/3
    a = param(low, n)[0]
    b = param(high, n)[0]
    while b < lam:
        high *= 2
        b = param(high, n)[0]
    assert a <= lam <= b
    for i in range(75):
        r = (low+high)/2 if i % 4 == 3 else low+(high-low)*(lam-a)/(b-a)
        val = param(r, n)
        if abs(val[0]-lam) < 2e-15*lam:
            return r, val
        if val[0] < lam:
            low, a = r, val[0]
        else:
            high, b = r, val[0]
    raise ArithmeticError("lambda(R) inversion")


def diagnostics():
    gap = max(abs(a-b) for r in (.03, .1, .25, .5, 1., 2., 3.99, 4., 5., 10., 20.)
              for a, b in zip(logs(r), direct(r)))
    print("max log discrepancy against independent site sums %.2e" % gap)
    assert gap < 3e-12


def report(lams):
    print("lambda    rho(1)          C(lambda)         log C       sparse ratio   dense ratio")
    errors = [0., 0., 0.]
    for lam in lams:
        r, (back, lc, lex, lj) = solve(lam)
        _, (_, c0, ex0, _) = solve(lam, 64)
        h = 1e-5
        up = param(r*(1+h), 128)
        dn = param(r*(1-h), 128)
        # Differentiate log excess to retain accuracy in the dense regime.
        slope = (dn[2]-up[2])/(up[0]-dn[0])
        errors[0] = max(errors[0], abs(lc-c0), abs(lex-ex0))
        errors[1] = max(errors[1], abs(back/lam-1))
        errors[2] = max(errors[2], abs(slope/m.exp(lj-lex)-1))
        sparse = m.exp(lc+1+m.log(4/lam)-3/lam)
        dense_log = lex + m.log(lam*m.pi**4/(64*B))
        val = "%.11g" % m.exp(lc) if lc < 700 else "see log"
        dense = "%.8g" % m.exp(dense_log) if dense_log < 700 else ">1e300"
        print(f"{lam:7g} {r:12.7g} {val:>18s} {lc:13.8g} {sparse:14.8g} {dense:>14s}")
    print("max change in log cost or log excess, orders 64 and 128: %.2e" % errors[0])
    print("max relative lambda inversion residual: %.2e" % errors[1])
    print("max relative discrepancy, slope identity vs central difference: %.2e" % errors[2])
    assert errors[0] < 5e-8 and errors[1] < 3e-15 and errors[2] < 3e-6


if __name__ == '__main__':
    diagnostics()
    report(list(map(float, sys.argv[1:])) or
           [.001, .01, .1, .5, 1., 2., 4., 6., 12., 30., 60., 600., 6000., 1e6])
