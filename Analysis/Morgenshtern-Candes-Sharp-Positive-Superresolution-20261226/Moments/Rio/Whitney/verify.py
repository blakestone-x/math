"""Exact finite checks for the Whitney manuscript. Run with python3 -B."""
from fractions import Fraction as F
from math import factorial, prod
from random import Random


def envelope_check():
    # U is the minimum of three penalized polynomials, with a very large
    # common quartic. All terms are sampled at x=i/64. We take step
    # lengths 1/64, 2/64. The grid shrinks after each application.
    offsets = (-1, 0, 1)
    steps = (1, 2)
    sites = range(-112, 113)
    lam = 32
    k = 128
    x = {i: F(i, 64) for i in sites}

    def ref(a, i):
        y = x[i]
        return 10**9 * (1 + y + 3*y**2 - 8*y**4) + a*y + a*a*y*y/4

    def weight(a, i):
        return 2 * (1 + (x[i]-a)**2)

    def t(v):
        return lam * F(v, 64)**2

    def avg(y, i, v):
        return (y[i-v]+y[i+v])/2

    def gap(y, i, v):
        return avg(y, i, v)-y[i]

    def inside(s, z=2):
        return range(s.start+z, s.stop-z)

    p = {a: {i: ref(a, i) for i in sites} for a in offsets}
    w = {a: {i: weight(a, i) for i in sites} for a in offsets}
    stop = {i: min(p[a][i]+2*w[a][i] for a in offsets) for i in sites}
    h = {v: {i: min(-gap(p[a], i, v)+6*F(v, 64)**2*w[a][i]
                   for a in offsets) for i in inside(sites)} for v in steps}
    tests = changes = 0
    for a in offsets:
        u = {i: stop[i]-p[a][i] for i in sites}
        for v in steps:
            j = {i: h[v][i]+gap(p[a], i, v) for i in inside(sites)}
            for i in inside(sites):
                assert avg(w[a], i, v) <= (1+t(v)/4)*w[a][i]
                assert abs(u[i]) <= k*w[a][i]
                assert abs(j[i]) <= k*t(v)*w[a][i]
                for z in steps:
                    assert gap(u, i, z) <= k*F(z, 64)**2*w[a][i]
                    if i in inside(sites, 4):
                        assert gap(j, i, z) <= k*t(v)*F(z, 64)**2*w[a][i]
                tests += 1
    f = stop.copy()
    for _ in range(20):
        sites = inside(sites)
        new = {}
        for i in sites:
            candidates = {v: t(v)*stop[i]+(1-t(v))*(avg(f, i, v)+h[v][i])
                          for v in steps}
            new[i] = min(stop[i], *candidates.values())
            assert new[i] <= f[i]
            changes += int(new[i] != f[i])
            for a in offsets:
                for v in steps:
                    assert candidates[v]-p[a][i] == (
                        t(v)*(stop[i]-p[a][i])+(1-t(v))*(
                            avg(f, i, v)-avg(p[a], i, v)
                            +h[v][i]+gap(p[a], i, v)))
                    tests += 1
                assert abs(new[i]-p[a][i]) <= 4*k*w[a][i]
        for a in offsets:
            for z in steps:
                for i in inside(sites):
                    assert gap(new, i, z)-gap(p[a], i, z) <= (
                        4*k*F(z, 64)**2*w[a][i])
                    tests += 1
        f = new
    assert changes > 0
    print("Envelope, shift, cancellation and invariant cases", tests)
    print("Strict decreases in 20 iterations", changes)


def tail_check():
    rng = Random(591)
    tests = 0
    for d in (3, 15, 64, 256):
        for _ in range(100):
            # Fixed unit-scale test on tails, possibly starting above one.
            x = [F(rng.randrange(-20, 21), 32) for _ in range(d)]
            v = [F(rng.randrange(-20, 21), 20*d) for _ in range(d)]
            a = b = c = 0
            values = [(a, b, c)]
            for i in reversed(range(1, d)):
                a += x[i]**2
                b += x[i]*v[i]
                c += v[i]**2
                if a <= 1:
                    values.append((a, b, c))
            for row in zip(*values):
                assert sum(abs(y-z) for y, z in zip(row[1:], row)) <= 1
                tests += 1
    print("Tail variation inequalities", tests)


def kernel_check():
    count = 0
    for m in range(2, 41):
        nodes = [F(m+i, 2*m) for i in range(m+1)]
        weights = [prod(y/(y-x) for y in nodes if y != x) for x in nodes]
        for j in range(m+1):
            assert sum(w*x**j for w, x in zip(weights, nodes)) == (j == 0)
            count += 1
        assert sum(map(abs, weights)) <= F((4*m)**m, factorial(m))
    print("Signed kernel moment identities", count)


if __name__ == "__main__":
    envelope_check()
    tail_check()
    kernel_check()
