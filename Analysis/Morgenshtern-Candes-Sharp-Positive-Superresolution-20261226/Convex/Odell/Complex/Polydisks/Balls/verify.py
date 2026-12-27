"""Check actual one-patch lifts in Proposition 3 over Gaussian rationals."""
from fractions import Fraction as F
from itertools import product
from random import Random

rho = F(1, 8)
c = rho / 16
mu = F(1, 2) - c
e = c / mu
phases = ((1, 0), (-1, 0), (0, 1), (0, -1), (F(3,5), F(4,5)),
          (F(-12,13), F(5,13)), (F(8,17), F(-15,17)))
assert all(x*x + y*y == 1 for x, y in phases)


def scale(t, z):
    return (t*z[0], t*z[1])


def mul(z, y):
    return (z[0]*y[0] - z[1]*y[1], z[1]*y[0] + z[0]*y[1])


def total(zs):
    return tuple(map(sum, zip(*zs)))


def square(z):
    return z[0]**2 + z[1]**2


def one(r, a, s, rng):
    # s=sqrt(d), r and a are unscaled absolute values.
    d = s*s
    assert len(a) == d
    assert r >= 0 and min(a) >= 0 and r*r + sum(x*x for x in a) <= 1
    z = [scale(x, rng.choice(phases)) for x in a]
    direction = rng.choice(phases)
    q = F(1) if 1-r <= 2*c else r
    w = [zj if s*x > 2*c else (0, 0) for x, zj in zip(a, z)]
    v = [scale(2*(r-q), direction)] + [
        scale(2*s, total([zj, scale(-1, wj)])) for zj, wj in zip(z, w)]
    assert all(square(vj) <= rho**2 for vj in v)
    u = [1 - square(vj)*F(1, 2) for vj in v]
    t = 1 - (e/s)*sum(x for x in a if s*x > 2*c)
    assert 0 <= t <= 1
    spend = u[0]/4 + sum(u[1:])/(4*d) + mu*t
    assert c*q <= r <= c*q + spend
    k = (r - c*q) / spend
    up = [scale(k*y, direction) for y in u]
    tp = scale(k*t, direction)
    assert all(square(y) <= (1-square(vj)*F(1, 2))**2 for y, vj in zip(up, v))
    assert total([scale(F(1,4), up[0]), scale(F(1,4*d), total(up[1:])),
                  scale(c*q, direction), scale(mu, tp)]) == scale(r, direction)
    rows = 0
    # All signed phase tests at d=1,4. A deterministic sample for d=9,16.
    tests = (product(phases[:4], repeat=d) if d <= 4 else
             (tuple(rng.choice(phases[:4]) for _ in a) for _ in range(12)))
    for theta in tests:
        correction = total([mul(b, x) for b, x in zip(theta, w)])
        assert square(total([tp, scale(e/s, correction)])) <= 1
        rows += 1
    exact = (r >= 1-c and all(2*s*x <= c for x in a)
             and r*r + sum(x*x for x in a) == 1)
    if exact:
        assert k == 1 and all(x == (0, 0) for x in w) and q == 1
    return rows, int(exact)


def run():
    rng = Random(171228)
    for s in range(1, 5):
        d = s*s
        count = rows = hits = 0
        trials = [(F(1), [F(0)]*d), (F(0), [F(0)]*d),
                  (F(0), [F(1, s)]*d), (1-2*c, [2*c/s]*d)]
        for i in range(64):
            denom = (10000 if i % 2 else 16) * s
            b = [F(rng.randint(0, 14), denom) for _ in range(d)]
            p = sum(x*x for x in b)
            factor = F(1) if i % 3 else F(rng.randrange(101), 100)
            trials.append((factor*(1-p)/(1+p), [factor*2*x/(1+p) for x in b]))
        for r, a in trials:
            nr, nh = one(r, a, s, rng)
            rows += nr
            hits += nh
            count += 1
        print(f"d={d}  lifts={count}  phase inequalities={rows}  exact patch contacts={hits}")


if __name__ == "__main__":
    run()
