"""Finite independent checks for dipole.md. No exact PDE or inverse certification."""
from fractions import Fraction as F
from math import comb, pi
import numpy as np
from scipy.special import hyp0f1
from scipy.integrate import quad
from scipy.optimize import brentq
from numpy.polynomial.legendre import leggauss, legvander


def certificates():
    low = F(1)
    for n in range(2, 7):
        c = [F(1)]
        for j in range(1, 6):
            c.append(-c[-1]*n*(n-2)/(2*j*(n+2*j-2)))
        coeff = [sum(c[j]*F(comb(i, j), comb(5, j)) for j in range(i+1))
                 for i in range(6)]
        low = min(low, min(coeff))
    assert low == F(17, 700)
    print('30 exact Bernstein coefficients, minimum', low)


def response(K):
    # n=3, Q=0, P=2k, K=kR². Dimensionless R times the log derivative in (4).
    z = pi*pi - 2*K
    return 2 - z/5*hyp0f1(3.5, -z/4)/hyp0f1(2.5, -z/4)


def root(K, eps, nmode=9):
    # Axisymmetric boundary collocation in a regular basis of exact solutions.
    # The common factor 1/w cancels from the physical boundary condition.
    # The spectral root nearest pi² continues the simple ground branch for small eps.
    x, weight = leggauss(32)
    s = (1+np.sqrt(3)*eps*x)[:, None]
    basis = legvander(x, nmode-1)
    j = np.arange(nmode)
    angular = j*(j+1)
    prefactor = basis*s**j
    projection = (basis*weight[:, None]).T

    def residual(E):
        values = prefactor*hyp0f1(j+1.5, -(E-angular*K)*s**2/4)
        mat = projection @ values
        amps = np.linalg.solve(mat[1:, 1:], -mat[1:, 0])
        return mat[0, 0] + mat[0, 1:] @ amps
    return brentq(residual, pi*pi-.05, pi*pi+.05, xtol=1e-14)


def compare():
    print('kR², scaled Hessian by (4), boundary collocation, abs discrepancy')
    for K in [-.25, 0, .2, 1., 3., 6.]:
        # For K<0 the physical extension past radius 1 stays regular at these eps.
        def dd(e):
            return (root(K, e)-2*root(K, 0)+root(K, -e))/e**2
        exact = 4*pi*pi*response(K)
        approx = (4*dd(.001)-dd(.002))/3
        err = abs(exact-approx)
        assert err < 2.e-6
        print(f'{K:5.2f} {exact:15.8f} {approx:15.8f} {err:.2e}')
    K = 1.e-4
    c = (response(K)-response(-K))/(2*K)
    assert abs(c-1) < 1.e-7
    print('Center coefficient for n=3 and a=k, expected 1, recovered', f'{c:.7f}')


def high_frequency():
    # At R=1 the first eigenvalue variation for delta Q = x^6 sin(x/h)
    # is the integral against twice the squared sine. At h=1/(2pi m)
    # the scaled leading boundary term divided by h³ is 4pi².
    print('Oscillatory first variation. m, first variation / (4pi² h³)')
    errors = []
    for m in (8, 16, 32, 64):
        w = 2*pi*m
        y = quad(lambda x: 2*x**6*np.sin(pi*x)**2, 0., 1.,
                 weight='sin', wvar=w, epsabs=1.e-14)[0]
        ratio = w**3*y/(4*pi*pi)
        print(m, f'{ratio:.8f}')
        errors.append(abs(1-ratio))
    assert errors[-1] < .002
    assert all(3.5 < u/v < 4.5 for u, v in zip(errors, errors[1:]))
    print('First variation only. No numerical validation of nonlinear tuning.')


if __name__ == '__main__':
    certificates()
    compare()
    high_frequency()
