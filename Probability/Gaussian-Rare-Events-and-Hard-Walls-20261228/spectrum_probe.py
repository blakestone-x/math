"""Deterministic tests for the spectral cutoff and optimal powers.

Uses numpy and scipy. These are finite numerical diagnostics.
"""
import math
from itertools import product

import numpy as np
from scipy.integrate import quad
from scipy.special import log_ndtr


def singular_power():
    # Three distinct unit normals (c,+s), (c,-s), (1,0) span a plane.
    # The nearest point of their convex hull to zero is (c,0).
    # Condition on the absolute second coordinate to integrate in 1D.
    n = 0
    for c in [.25, .45, .56, 1/math.sqrt(3), .6, .78, .96]:
        p = max(3., 1/(c*c))
        s = math.sqrt(1-c*c)
        prev = math.inf
        for u in np.linspace(-6., 4., 51):
            peak = log_ndtr(min(u, u/c))
            def density(y):
                x = min(u, (u-s*y)/c)
                return math.exp(log_ndtr(x)-peak-y*y/2)
            split = min(15., max(0., u*(1-c)/s))
            raw = quad(density, 0, 15, points=[split],
                       epsabs=1e-13, epsrel=1e-12)[0]
            logp = math.log(raw*math.sqrt(2/math.pi))+peak
            diff = logp-p*log_ndtr(u)
            assert -1e-10 <= diff <= prev+1e-10
            prev = diff
            n += 1
    print("Rank-two singular maximum ratios:", n, "monotone within 1e-10")


def determinant_test():
    # Toeplitz covariance of a flat band plus two atoms. Compare its
    # log determinant to the shifted Fourier-basis upper bound.
    count = 0
    for N, half_width, atom, tilt in product(
            [3, 8, 21, 48], [.05, .19, .4], [0., .5, 1.], [.1, 10., 250.]):
        t = np.arange(N)
        lag = t[:, None]-t
        C = (1-atom)*np.sinc(2*half_width*lag)+atom*np.cos(2*math.pi*.411*lag)
        lam = np.linalg.eigvalsh(C)
        assert lam[0] > -1e-10
        exact = np.log1p(tilt*lam).sum()
        for shift in [0., .01, .21, .41, .75]:
            U = np.exp(2j*math.pi*np.outer(t, t+shift)/N)/math.sqrt(N)
            diag = np.real(np.sum(U.conj()*(C@U), axis=0))
            assert abs(diag.sum()-N) < 1.e-10
            assert np.log1p(tilt*diag).sum() >= exact-1e-8
            count += 1
        # Independent spectral computation of the damped covariance.
        damp = np.linalg.solve(np.eye(N)+tilt*C, C)
        assert np.linalg.eigvalsh(damp)[-1] <= 1/tilt+1e-10
        if atom == 1.:
            assert exact <= 2*math.log1p(tilt*N/2)+1e-8
    print("Shifted Fourier-basis bounds:", count, "within 1e-8")
    print("Damped covariance comparisons:", count//5)


def tail_and_window():
    # For the constant logarithmic tail example, B(exp(x))=A/x.
    # Evaluate the scalar Gaussian tail factor in log space. The
    # additive error of -A is O_A(u^-2) for each fixed A.
    n = 0
    for A in [.125, .5, 1., 2., 8.]:
        errors = []
        for u in [12., 24., 48., 96., 192., 384.]:
            B = 2*A/(u*u)
            h = u/math.sqrt(1-B)
            error = abs(log_ndtr(-h)-log_ndtr(-u)+A)
            errors.append(error)
            assert error < (4*A*A+2*A)/(u*u)
            n += 1
        assert max(x/y for x, y in zip(errors[1:], errors)) < .27

    probes = 0
    for alpha, beta, L in product([.25, 1., 2., 4.],
                                   [-2., 0., 1., 10.], [100., 400., 1600.]):
        u = math.sqrt(2*alpha*L+math.log(L))
        h = math.sqrt(u*u+2*beta)
        actual = log_ndtr(-h)+alpha*L+math.log(L)
        pred = -.5*math.log(4*math.pi*alpha)+math.log(u/h)-beta
        # Mills inequalities give an explicit log-error bracket.
        centering = .5*math.log1p(math.log(L)/(2*alpha*L))
        assert -math.log1p(1/(h*h))-1e-9 < actual-pred+centering < 1e-9
        probes += 1
    print("Logarithmic tail normalizations:", n)
    print("Moving-wall Mills brackets:", probes)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    singular_power()
    determinant_test()
    tail_and_window()
    print("PASS numerical probes only")
