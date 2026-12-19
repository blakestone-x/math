"""Numerically integrate the maximum over ten matchings."""
from itertools import product
from pathlib import Path
import numpy as np
from scipy.special import expit, roots_legendre
from scipy.stats import qmc

here = Path(__file__).resolve().parent
root = np.loadtxt(here.parent / '2026-12-19-local' / 'root.txt')
matrix = np.loadtxt(here / 'map10.txt')
P = .37038077406153
Q = 1.520925068455
left = np.array([0, 2, 0, 1, 0, 1])
right = np.array([1, 3, 2, 3, 3, 2])


def score(h, degree):
    v, a, b, d, e = root[:5] + h
    A, B, C, D, lam = root[5:10] + h @ matrix.T
    tau = 1 + 2*h[0]*(lam-root[9])/v
    z = np.array([v, v, a, d])
    beta = np.array([.5, 1., b, e])
    p = np.array([tau*v - 2*lam*v, 0., A, C])
    r = np.array([-lam, 0., B, D])

    def reward(x):
        f = expit(-z - np.asarray(x)[..., None]*beta)
        price = p + np.asarray(x)[..., None]*r
        g = (f[..., left]-f[..., right])*(price[..., left]-price[..., right])
        return np.maximum(g, 0).reshape((*g.shape[:-1], 3, 2)).sum(axis=-1)

    # Locate both changes in the winning pairing by bisection.
    lo = np.array([0., 7.])
    hi = np.array([.5, 23.])
    for _ in range(42):
        mid = (lo + hi)/2
        R = reward(mid)
        moves_right = (R[:, 2]-R[:, 0])*np.array([1., -1.]) > 0
        lo = np.where(moves_right, mid, lo)
        hi = np.where(moves_right, hi, mid)
    cuts = [(t[right]-t[left])/(s[left]-s[right])
            for t, s in [(z, beta), (p, r)]]
    x = np.sort(np.r_[cuts[0], cuts[1], mid, -120, -40, -16, -8, -4, 4, 8, 40, 120])
    u, w = rules[degree]
    half = np.diff(x)/2
    nodes = x[:-1,None] + half[:,None]*(u+1)
    value = half @ (reward(nodes).max(axis=-1) @ w)
    return (lam*Q + value)/tau, cuts[0][4] < cuts[1][4]


if __name__ == '__main__':
    rules = {k: roots_legendre(k) for k in (24, 40)}
    pts = np.vstack((list(product((-1, 1), repeat=5)),
                     2*qmc.Sobol(5, seed=20261219).random_base2(10)-1))*.010
    result = np.array([[*score(h, 40), score(h, 24)[0]] for h in pts])
    gap = (P-result[:,0])/(pts*pts).sum(axis=1)
    change = abs(result[:,0]-result[:,2]).max()
    print('states', len(pts), 'reversed hot gaps', int(result[:,1].sum()))
    print('minimum observed penalty per squared distance', round(gap.min(), 7))
    print('maximum quadrature change below 1e-10', bool(change < 1e-10))
    assert change < 1e-10 and gap.min() > .010 and 0 < result[:,1].sum() < len(pts)
