"""Floating-point demonstration of the 12-rotation directional realization.

Run with OPENBLAS_NUM_THREADS=1. Requires NumPy and SciPy. The printed
residuals are numerical diagnostics. No finite-order error bound is claimed.
"""
from itertools import combinations
from math import exp, log, pi
from pathlib import Path

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.optimize import brentq, least_squares
from scipy.special import expit

root = Path(__file__).resolve().parent.parent
stationary = root/'2026-12-19-directional-heat'/'stationary.txt'
v, a, b, d, e, A, B, C, D, l = map(float, stationary.read_text().split())
r, k = np.array([v, a, d, v]), np.array([.5, b, e, 1.])
p, s = np.array([v*(1-2*l), A, C, 0]), np.array([-l, B, D, 0.])
order = 'BCHA HCBA BCHA BAHC BCHA BHCA CHBA CABH CBAH CABH ACBH ACHB BCHA'.split()
mut = np.array([['HABC'.index(j) for j in word] for word in order])
pairs = [np.flatnonzero(i != j) for i, j in zip(mut[:-1], mut[1:])]
cuts = np.sort([(x[j]-x[i])/(y[i]-y[j]) for x, y in [(r, k), (p, s)]
                for i, j in combinations(range(4), 2)])
target = 1.520925068455434282
Pstar = .374284244561180441


def moment(x, j):
    return np.column_stack([j[:, 1], x*j[:, 1], j[:, 2], x*j[:, 2],
                            (2*v+x)*j[:, 0], v*j[:, 0]])


def choose():
    """Select five independent cut controls by the ideal shape derivative."""
    f = expit(-r-k*cuts[:, None])
    ix = np.arange(12)[:, None]
    J = moment(cuts, f[ix, mut[1:]]-f[ix, mut[:-1]])[:, :5].T
    return min(combinations(range(12), 5), key=lambda ix: np.linalg.cond(J[:, ix]))


def widths(t):
    scale = exp(-t/2)
    W = t*t
    T = log(W/scale)

    def rho(z):
        return (2*z+2*log(1+z))/pi**2

    def H(z):
        return (z*z+2*((z+1)*log(1+z)-z))/pi**2

    al = [scale*exp(brentq(lambda z: H(z)-j, 0, T))
          for j in range(1, int(H(T))+1)]
    return scale, np.array(al+[W]*int(np.ceil(rho(T)+2)))


def poles(al):
    return np.array([brentq(lambda h: 2*np.arctan(h/al).sum()-(i+.5)*pi,
                            0, 1e6, xtol=1e-18, rtol=1e-15)
                     for i in range(len(al))])


class Integral:
    """Gauss quadrature on a geometric subdivision around each ideal cut."""

    def __init__(self, t, nodes):
        scale, self.al = widths(t)
        self.heights = poles(self.al)
        edges = [-100., 100., 0.]
        for x in cuts:
            edges.append(x)
            for j in range(60):
                h = scale*2**j
                if h > 200:
                    break
                edges.extend([x+h, x-h])
        edges = np.unique(edges)
        edges = edges[abs(edges) <= 100]
        c, w = leggauss(nodes)
        self.x = ((edges[:-1, None]+edges[1:, None]+np.diff(edges)[:, None]*c)/2).ravel()
        self.w = (np.diff(edges)[:, None]*w/2).ravel()
        # Use the row sums to remove the common asymptote on the negative tail.
        self.f = np.where(self.x[:, None] >= 0,
                          expit(-r-k*self.x[:, None]), -expit(r+k*self.x[:, None]))

    def evaluate(self, centers):
        M = np.broadcast_to(np.eye(4)[mut[0]], (len(self.x), 4, 4)).astype(complex)
        for (i, j), center in zip(pairs, centers):
            q = self.x-center
            V = np.prod(q[:, None]-self.al, axis=1)
            U = np.prod(q[:, None]+self.al, axis=1)
            # Use the full stable spectral factor to retain interference phases.
            delta = np.sqrt(2)*np.prod(q[:, None]+1j*self.heights, axis=1)
            X, Y = (V/delta)[:, None], (U/delta)[:, None]
            u = M[:, i].copy()
            M[:, i] = X*u+Y*M[:, j]
            M[:, j] = X*M[:, j]-Y*u
        T = abs(M)**2
        assert max(abs(T.sum(axis=1)-1).max(), abs(T.sum(axis=2)-1).max()) < 1e-10
        J = self.f-np.einsum('ni,nji->nj', self.f, T)
        return self.w@moment(self.x, J)-np.array([0, 0, 0, 0, target, 0])


def main():
    chosen = list(choose())
    print('cut controls', np.array(chosen)+1, flush=True)

    def update(h):
        centers = cuts.copy()
        centers[chosen] += h
        return centers

    for t in (10, 12, 16):
        fine, coarse = Integral(t, 21), Integral(t, 12)
        result = least_squares(lambda h: coarse.evaluate(update(h))[:5],
                               np.zeros(5), gtol=1e-14, xtol=1e-14, ftol=1e-14,
                               max_nfev=30)
        z = update(result.x)
        j = fine.evaluate(z)
        assert result.success and np.diff(z).min() > 0
        assert abs(j[:5]).max() < 1e-11 and .37425 < j[-1] < Pstar
        print('ell', t, 'degree', 12*len(fine.al), 'power', format(j[-1], '.12f'),
              'loss', format(Pstar-j[-1], '.7g'), 'residual', format(abs(j[:5]).max(), '.3g'))
        print('shifts', *[format(y, '.16g') for y in result.x], flush=True)


if __name__ == '__main__':
    main()
