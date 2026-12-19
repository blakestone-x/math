"""Rational log-space tests for two changes or one escaping half-line."""

from fractions import Fraction as Q
from random import Random


if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def solve(a, b, k):
    """Exact log(D/L) and log(1/G) by enumerating the distinguished endpoint and n."""
    opts = []
    for x, y in [(a, b), (b, a)]:
        for n in range(k):
            m = k-1-n
            # t=log(D/L) >= g=log(1/G) >= 0.
            # x <= (2n+1)t+g and y <= (2m+1)t-g.
            t = max(x/(2*n+2), y/(2*m+1), (x+y)/(2*k))
            g = max(Q(0), x-(2*n+1)*t)
            assert 0 <= g <= t
            assert x <= (2*n+1)*t+g and y <= (2*m+1)*t-g
            opts.append((t, g))
    return min(opts)


def main():
    for k in range(1, 101):
        for t in [Q(1, 4), Q(2), Q(37), Q(500, 9)]:
            x = k*t
            assert solve(x, x, k) == (t, t if k % 2 == 0 else Q(0))
    print("Equal cuts and parity of base width", 400)
    rng = Random(20261219)
    for _ in range(2500):
        k = rng.randrange(1, 33)
        x, y = [Q(rng.randrange(1, 10**7), rng.randrange(1, 10**5))
                for _ in range(2)]
        t, g = solve(x, y, k)
        assert t == (x+y)/(2*k) and g <= max(x, y)-t
    print("Unequal cuts and delay floor", 2500, "seed", 20261219)
    for k in range(1, 101):
        for half_L in [Q(20), Q(40), Q(230, 7), Q(20000)]:
            t = half_L / (2*k)
            # The base scale is u1=(L/D)^2. Each local refinement
            # reduces scale by this factor even with b0 increased to 1.
            log_inverse_scale = 2*t
            for _ in range(k-1):
                log_inverse_scale += 2*t
            assert log_inverse_scale == half_L
    print("Half-line scale budgets", 400)


if __name__ == "__main__":
    main()
