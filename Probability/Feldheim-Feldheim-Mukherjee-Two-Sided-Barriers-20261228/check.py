"""Rational checks of periodization, Gaussian completion and power bounds.

The sampled profiles and convex functions test finite steps only.
No probability limit is inferred from the output.
"""
from fractions import Fraction as F
from itertools import product
from random import Random


def mean(v):
    return sum(v, F(0))/len(v)


def phase_check():
    # Exact phase averages on rectangular tori including partial copies.
    rng = Random(193581)
    outputs = 0
    for d, lengths in [(1, range(1, 9)), (2, range(1, 5)), (3, range(1, 4))]:
        for t in lengths:
            sites = list(product(range(t), repeat=d))
            f = {s: F(rng.randint(-17, 22), 13) for s in sites}
            z = mean(list(f.values()))
            for k in [1, 2, 3]:
                step = list(product(range(k*t), repeat=d))
                # A single common phase is used at all test sites.
                point_sum = [F(0)]*len(step)
                squared = 0
                for phase in sites:
                    loc = [tuple(x+y for x, y in zip(s, phase)) for s in step]
                    cells = {tuple(x//t for x in u) for u in loc}
                    assert len(cells) <= (k+1)**d
                    vals = [f[tuple(x % t for x in u)] for u in loc]
                    point_sum = [x+y for x, y in zip(point_sum, vals)]
                    # Convex coupling of coordinates, not a site-by-site cost.
                    squared += sum((i % 5 - 2)*v for i, v in enumerate(vals))**2
                    outputs += len(vals)
                assert all(v == z*t**d for v in point_sum)
                assert squared >= len(sites)*(z*sum(i % 5-2 for i in range(len(step))))**2
    print("Periodic profile evaluations and cell bounds:", outputs)


def scalar_check():
    count = 0
    for h, k, l in product(range(-7, 8), range(-7, 8), range(1, 5)):
        x, z, v = F(h, 3), F(k, 4), F(l, 2)
        assert -(x+z)**2/(2*v) == -x*x/(2*v)-x*z/v-z*z/(2*v)
        count += 1
    print("Independent Gaussian square completions:", count)


def ar_check():
    # Symmetrized AR(1) transfer density, up to the constant factor.
    count = 0
    for j in range(-9, 10):
        r = F(j, 10)
        m = (1+r)/(1-r)  # mass at frequency zero in cycle convention
        def energy(x, y):
            return ((1+r*r)*(x*x+y*y)-4*r*x*y)/(4*(1-r*r))
        for i, k, l in product(range(-2, 3), range(-2, 3), range(-3, 4)):
            x, y, z = F(i, 3), F(k, 2), F(l, 7)
            assert energy(x-z, y-z)+z*(x+y-2*z)/(2*m) == energy(x, y)-z*z/(2*m)
            count += 1
    print("Shifted AR(1) kernel conjugacies:", count)


def deficit_check():
    # For t=8U/a^2, confirm the exact constant after squaring the
    # transport inequality and eliminating the common exponential.
    count = 0
    for i, j, k in product(range(1, 9), range(1, 8), range(1, 6)):
        U, a = F(i, 3), F(j, 4)
        S = a+F(k, 3)
        t = 8*U/a**2
        assert (t*a/2)**2 == 2*t*U
        assert (t*a/2)**2/(t*S)**2 == a**2/(4*S**2)
        assert 2*t*U == 16*U**2/a**2
        count += 1
    print("Directional deficit constant and entropy scalings:", count)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    phase_check()
    scalar_check()
    ar_check()
    deficit_check()
    print("PASS finite exact checks only")
