"""Exact star certificate, followed by deterministic floating-point regression tests."""
from fractions import Fraction as Q
from itertools import combinations
import numpy as np

TOL = 1e-9


def require(ok, label):
    if not ok:
        raise AssertionError(label)


def exact_star():
    I = np.array([[Q(i == j) for j in range(5)] for i in range(5)], dtype=object)
    B = np.array([[Q((i == 0) != (j == 0), 2) for j in range(5)] for i in range(5)], dtype=object)
    require(np.array_equal(B @ B @ B, B), "B^3=B")
    # Interpolate exp(-log(2)(1-x)) on the spectrum of B.
    for x in (-1, 0, 1):
        require(Q(1, 2) + Q(3, 8) * x + Q(1, 8) * x*x == Q(2) ** (x-1), "interpolation")
    H = I * Q(1, 2) + B * Q(3, 8) + (B @ B) * Q(1, 8)
    require(list(H.sum(axis=1)) == [Q(11, 8)] + [Q(13, 16)] * 4, "exact row sums")
    require(H.sum() == Q(37, 8), "exact heat content")
    print("Exact star at log(2) | center 11/8 | leaf 13/16 | total 37/8")


def simple_graphs(n):
    pairs = list(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        a = np.zeros((n, n))
        for k, (i, j) in enumerate(pairs):
            if mask & (1 << k):
                a[i, j] = a[j, i] = 1.
        if np.all(a.sum(axis=0) > 0):
            yield a


def star(n, eps=1.0):
    a = np.zeros((n, n))
    a[0, 1:] = a[1:, 0] = eps
    a[0, 1] = a[1, 0] = 1.
    return a


def check(a, simple=False):
    n = len(a)
    m = n - 1
    d = a.sum(axis=1)
    B = a / np.sqrt(np.outer(d, d))
    L = np.eye(n) - B
    vals, U = np.linalg.eigh(L)
    i, j = np.nonzero(a)
    regular = np.all(d[i] == d[j])
    require(abs(vals.sum() - n) < TOL, "fixed spectral sum")
    for t in (0.1, np.log(2), 4.0):
        for f in (lambda x: np.exp(-t*x), lambda x: 1/(1 + t*x), lambda x: 1-x):
            F = (U * f(vals)) @ U.T
            c, s = (f(0)+f(2))/2, (f(0)-f(2))/2
            delta = (c + s*np.sqrt(m) - F.sum(axis=1))/s
            require(np.min(delta) >= -TOL, "upper endpoint")
            distance = np.linalg.norm(B - (1-np.eye(n))/np.sqrt(m), axis=0)
            require(np.all(distance**2 <= 2*np.maximum(delta, 0)*(1+m**-0.25)**2 + TOL), "stability")
            if simple:
                is_center = (d == m) & (d.sum() == 2*m)
                require(np.array_equal(abs(delta) < TOL, is_center), "equality classification")
        H = (U * np.exp(-t*vals)) @ U.T
        rows = H.sum(axis=1)
        require(np.min(rows) > np.exp(-t), "strict row lower bound")
        require(np.max(abs(H @ np.sqrt(d) - np.sqrt(d))) < TOL, "conserved direction")
        require((np.max(abs(rows-1)) < TOL) == regular, "stochasticity criterion")
        require(H.sum() <= n + TOL, "heat content upper")
        if n > 2:
            require(H.sum() > 2+(n-2)*np.exp(-t), "heat content lower")
        if vals[1] > TOL:
            error = H - np.exp(-t*vals[1])*np.outer(U[:, 1], U[:, 1])
            require(abs(np.linalg.norm(error, 2) - 1) < TOL, "omitted equilibrium")
    return rows[-1], H.sum()  # last t = 4


def main():
    exact_star()
    counts = []
    for n in range(2, 6):
        count = 0
        for a in simple_graphs(n):
            check(a, simple=True)
            count += 1
        counts.append(count)
    require(counts == [1, 4, 41, 768], "enumeration counts")
    print("Labeled simple graphs without isolates, orders 2 to 5", counts)
    rng = np.random.default_rng(312018)
    for n in range(3, 13):
        for _ in range(10):
            x = np.triu(rng.uniform(0.1, 2.0, (n, n)), 1)
            check(x+x.T)
    print("100 weighted complete graphs passed")
    for n in (3, 5, 17, 64):
        check(star(n), simple=True)
        target = np.array([np.exp(-4), 2 + (n-2)*np.exp(-4)])
        previous = np.full(2, np.inf)
        for eps in (1e-2, 1e-6, 1e-10, 1e-16):
            error = np.array(check(star(n, eps))) - target
            require(np.all((error > 0) & (error < previous)), "approach to lower endpoints")
            previous = error
        require(np.max(previous) < 1e-5, "lower endpoints")
    print("Sharp star cases and both infima passed at orders 3, 5, 17, 64")


if __name__ == "__main__":
    main()
