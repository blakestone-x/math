"""Independent deterministic numerical probes of the differential formulas.

Uses Plackett interpolation in dimensions two and three. No stochastic CDF
routine. The output reports tolerances rather than binary float details.
Requires Python 3.10+, numpy and scipy. Numerical diagnostics, not proofs.
"""
import math
from itertools import combinations
from random import Random

import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.special import log_ndtr, ndtr

NORMALIZER = 0.5*math.log(2*math.pi)
EXAMPLE = np.array([[1, -0.25, 0.6], [-0.25, 1, 0.6], [0.6, 0.6, 1.0]])


def phi(x):
    return np.exp(-x*x/2-NORMALIZER)


def mills(x):
    return np.exp(-x*x/2-NORMALIZER-log_ndtr(x))


def inverse_mills(w):
    return np.array([brentq(lambda z: mills(z)-p, -50, 15,
                            xtol=2.e-13) for p in w])


def pair_density(a, b, c):
    return math.exp(-(a*a+b*b-2*c*a*b)/(2*(1-c*c))) \
           / (2*math.pi*math.sqrt(1-c*c))


def pair_cdf(a, b, c):
    return ndtr(a)*ndtr(b)+quad(lambda t: pair_density(a, b, t), 0, c,
                                epsabs=1.e-13, epsrel=1.e-12)[0]


def probability(C, h):
    # Integrate from the independent law to the given correlation.
    def derivative(t):
        total = 0.0
        for i, j in combinations(range(3), 2):
            k = 3-i-j
            p, q, r = C[i, j]*t, C[i, k]*t, C[j, k]*t
            a, b = (q-r*p)/(1-p*p), (r-q*p)/(1-p*p)
            v = 1-a*q-b*r
            assert v > 0
            z = (h[k]-a*h[i]-b*h[j])/math.sqrt(v)
            total += C[i, j]*pair_density(h[i], h[j], p)*ndtr(z)
        return total
    value = np.prod(ndtr(h))+quad(derivative, 0, 1, epsabs=5.e-14,
                                  epsrel=2.e-12)[0]
    assert 0 < value <= 1+1.e-12
    return value


def boundary(C, h, p):
    values = []
    for i in range(3):
        j, k = [x for x in range(3) if x != i]
        a, b = C[i, j], C[i, k]
        c, d = math.sqrt(1-a*a), math.sqrt(1-b*b)
        z = pair_cdf((h[j]-a*h[i])/c, (h[k]-b*h[i])/d,
                     (C[j, k]-a*b)/(c*d))
        values.append(phi(h[i])*z/p)
    return np.array(values)


def deficit(C, z0, b0, t, detail=False):
    # b0 is expressed in the basis of the normals.
    q = mills(z0)*math.exp(-t)
    b = b0*math.exp(-t)
    z = inverse_mills(q)
    v = z+q
    h = v-C@b
    p = probability(C, h)
    value = math.log(p)+b@C@b/2-np.sum(log_ndtr(z)+q*q/2)
    if not detail:
        return value
    w = boundary(C, h, p)
    u = inverse_mills(w)+w
    d1 = w*(u-h-C@w)
    d2 = q*v+(v+q-1/v)*(w-q)-w*u
    assert min(d1) >= -3.e-9 and min(d2) >= -3.e-9
    predicted = (w-b)@C@(w-b)+sum(d1)+sum(d2)
    return value, predicted


def main():
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    rng = Random(7041938)
    n = 0
    for trial in range(31):
        V = np.array([[rng.uniform(-1, 1) for i in range(5)] for j in range(3)])
        V /= np.linalg.norm(V, axis=1)[:, None]
        C = .85*(V@V.T)+.15*np.eye(3) if trial else EXAMPLE
        z0 = np.array([rng.uniform(-1, 1.7) for _ in range(3)])
        b0 = np.array([rng.uniform(-0.7, 0.7) for _ in range(3)])
        previous = float("inf")
        for t in [0., .1, .5, 1., 2., 4., 6.]:
            value, derivative = deficit(C, z0, b0, t, True)
            dt = 0.0001
            measured = (deficit(C, z0, b0, t-dt)
                        -deficit(C, z0, b0, t+dt))/(2*dt)
            assert -3.e-10 <= value <= previous+3.e-10
            assert derivative > -1.e-9
            assert abs(derivative-measured) < 2.e-6*max(1, derivative)
            n += 1
            previous = value
    print("Tilted paths:", n, "gradient comparisons within 2e-6 * max(1, slope)")
    m = 0
    for k in range(11):
        # b proportional to (4/3, 4/3, 0) certifies the nonnegative
        # quadratic test for q proportional to (1, 1, r), 1 <= r <= 1.5.
        ratios = np.array([1, 1, 1+k/20])
        previous = float("inf")
        for j in range(32):
            q = ratios*math.exp(-j/6)
            h = inverse_mills(q)
            p = probability(EXAMPLE, h)
            r = math.log(p)-np.sum(log_ndtr(h))
            w = boundary(EXAMPLE, h, p)
            assert -3.e-9 <= r <= previous+3.e-9
            assert np.sum((w-q)/(h+q)) < 3.e-9
            previous = r
            m += 1
    print("Copositive example:", m, "threshold triples, ratios decreasing within 3e-9")
    print("PASS numerical probes only")


if __name__ == "__main__":
    main()
