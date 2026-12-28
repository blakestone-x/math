"""Deterministic quadrature for the Gaussian barrier formulas.

Requires numpy and scipy. Numerical stress tests with two resolutions.
The code makes no rigorous quadrature error claim.
"""
from functools import lru_cache
from itertools import product
from math import exp, log, pi, sqrt

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.optimize import brentq, root
from scipy.special import logsumexp


@lru_cache(maxsize=None)
def nodes(a, b, n):
    x, w = leggauss(n)
    return (a+b)/2+x*(b-a)/2, w*(b-a)/2


def eigen_stats(r, a, b, z, tilt, n):
    # Reversible AR(1) transfer kernel with the shifted barrier and
    # an exponential tilt split equally across adjacent edges.
    t, w = nodes(a, b, n)
    x = t-z
    X = x[:, None]
    energy = ((1+r*r)*(X*X+x*x)-4*r*X*x)/(4*(1-r*r))
    K = np.exp(-energy+tilt*(X+x)/2)*np.sqrt(w[:, None]*w/(2*pi*(1-r*r)))
    eigen, vectors = np.linalg.eigh(K)
    return -log(eigen[-1]), np.dot(vectors[:, -1]**2, x)


def ar_case(r, a, b, n):
    H, z = eigen_stats(r, a, b, 0, 0, n)
    m = (1+r)/(1-r)
    costs = []
    for s in [z, (z+a)/2, (z+b)/2, (3*z+a)/4, (3*z+b)/4]:
        # Obtain the tilt numerically by solving the centered-moment
        # equation instead of inserting the predicted tilt.
        beta = brentq(lambda t: eigen_stats(r, a, b, s, t, n)[1],
                      -80., 80., xtol=1e-12)
        C, mean = eigen_stats(r, a, b, s, beta, n)
        assert abs(mean) < 2e-10 and C >= -2e-10
        costs.append(s*s/(2*m)+C)
        if s == z:
            assert abs(beta+z/m) < 1e-9
        else:
            assert costs[-1] >= H+(z-s)**2/(2*m)-1e-9
    assert abs(costs[0]-H) < 1e-10
    return np.array([H, z]+costs)


def ar_probe():
    count = 0
    for r, (a, b) in product([-.78, -.4, 0., .36, .85],
                             [(-.3, 1.5), (.5, 1.7), (-1.2, 1.2), (-2., -.35)]):
        coarse = ar_case(r, a, b, 24)
        fine = ar_case(r, a, b, 48)
        assert np.max(np.abs(coarse-fine)) < 1e-8
        count += 1
    print("AR(1) barrier and empirical-mean cases:", count)
    print("Tilted interval optima checked at two resolutions:", count*5)
    print("Conditional optimizer tolerance 1e-9, rate tolerance 1e-10")


def centered_cost(base, noise, a, b, s, n):
    t, w = nodes(a, b, n)
    xy = np.stack([e.ravel() for e in np.meshgrid(t, t)], axis=1)
    weights = np.outer(w, w).ravel()
    C = base+s*noise
    A = np.linalg.inv(C)
    lp = np.log(weights)-log(2*pi)-np.linalg.slogdet(C)[1]/2
    lp -= np.sum((xy@A)*xy, axis=1)/2

    def stats(tilt):
        l = lp+xy@tilt
        norm = logsumexp(l)
        mass = np.exp(l-norm)
        mean = mass@xy
        cov = xy.T@(mass[:, None]*xy)-np.outer(mean, mean)
        return -norm, mean, cov

    opt = root(lambda tilt: stats(tilt)[1], [0., 0.],
               jac=lambda tilt: stats(tilt)[2], tol=1e-11)
    cost, mean, cov = stats(opt.x)
    assert np.max(np.abs(mean)) < 1e-9
    assert np.min(np.linalg.eigvalsh(C-cov)) >= -1e-10
    derivative = np.trace(noise@(A-A@cov@A))/2
    assert derivative > 0
    U = min(b, -a)
    # Unit diagonal noise, all comparisons here have 1/2 <= s <= 1.
    delta = exp(-32*U*U)/16
    assert derivative >= 2*delta/(2*s*np.linalg.eigvalsh(noise)[-1])
    return cost, derivative


def trace_probe():
    count = 0
    for r, t, (a, b), s in product([-.7, .25, .85], [-.85, 0., .65],
                                     [(-.12, .85), (-1., 1.), (-1.8, .4)],
                                     [.55, .8, .95]):
        base = np.array([[1., r], [r, 1.]])
        noise = np.array([[1., t], [t, 1.]])
        def test(ss, n):
            return centered_cost(base, noise, a, b, ss, n)
        h = 1e-5
        c, d = test(s, 40)
        c0, d0 = test(s, 24)
        approx = (test(s+h, 40)[0]-test(s-h, 40)[0])/(2*h)
        assert max(abs(c-c0), abs(d-d0)) < 1e-8
        assert abs(d-approx) < 2e-7
        count += 1
    print("Covariance-trace derivative probes:", count)
    print("Strict gains confirmed, centered difference tolerance 2e-7")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    ar_probe()
    trace_probe()
    print("PASS deterministic numerical checks only")
