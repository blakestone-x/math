"""Floating-point stress tests for the scalar lemma (Python 3.10+, SciPy).

The signed product identities in check.py are exact. This optional sweep
only probes the scalar integral numerically, with two ways to rescale it.
"""
from math import exp, expm1, log, log1p, pi, sqrt
from scipy.integrate import quad
from scipy.optimize import minimize_scalar


def cost(s, r):
    # q_s(2 sqrt(r)), using the four moments and avoiding 1-small.
    a, b, c, d = [(2**(k/2)/sqrt(1+k*s))*exp(-2*k*r/(1+k*s))
                  for k in (1, 2, 3, 4)]
    return -log1p(-4*a+6*b-4*c+d)/4


def integrate(fun, ends):
    x = sorted(set(ends))
    return sum(quad(fun, a, b, epsabs=1e-13, epsrel=1e-11, limit=150)[0]
               for a, b in zip(x, x[1:]) if b > a)


def scalar(rho, s, ell):
    # ell = p u. Evaluate -log H / ell, whose comparison is rho+1+o(1).
    def angle(t):
        return exp(rho)*cost(s, t*t)

    def potential(t):
        return t*t+angle(t)

    cut = sqrt(6*rho+100)
    a = minimize_scalar(potential, method="bounded", bounds=(0, cut),
                        options={"xatol": 1e-12})
    assert a.success
    x, v = a.x, a.fun
    size = 2*sqrt(ell/pi)
    if ell*v < 0.5:
        def missing(t):
            return exp(-ell*t*t)*(-expm1(-ell*angle(t)))
        # Here 1-H is the small quantity.
        q = size*integrate(missing, [0, x/2, x, cut])
        assert 0 < q < 1
        return v, -log1p(-q)/ell

    def scaled(t):
        return exp(-ell*(potential(t)-v))

    upper = sqrt(v+60/ell)
    ends = [0, x, upper]
    for mult in (.1, 1, 5, 25):
        width = mult/sqrt(ell*v)
        ends.extend([max(0, x-width), min(upper, x+width)])
    scaled_mass = size*integrate(scaled, ends)
    assert scaled_mass > 0
    return v, v-log(scaled_mass)/ell


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled")
    count = 0
    print("rho | lowest potential | lowest normalized cost | rho+1")
    for rho in (6, 9, 12, 18, 24, 36, 54, 80, 120):
        values = []
        for s in (1, 1.001, 1.02, 1.25, 2, 3.5, 4):
            for ell in (exp(-rho), exp(-rho/2), max(exp(-rho), rho**-3),
                        1/rho**2, 0.2/rho, 1/rho, 2/rho, 10/rho, 1, 10, 1000):
                assert ell >= exp(-rho)
                v, h = scalar(rho, s, ell)
                bound = rho+1-4*exp(-rho/3)
                assert min(v, h) >= bound-1e-8, (rho, s, ell, v, h, bound)
                values.append((v, h))
                count += 1
        print(f"{rho:3} | {min(x[0] for x in values):16.8f} | "
              f"{min(x[1] for x in values):22.8f} | {rho+1:5}")
    print(f"PASS {count} numerical probes only; the sampled constant is not a theorem")
