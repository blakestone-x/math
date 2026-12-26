"""Rational enclosures for a two-versus-three priority reversal at theta = 961/1000.

All expressions are rational.  Scale time by lambda, so that the rates are
z = r / lambda.  A is the mark (1,1), B the mark (0,2).
Run with Python 3, without -O.
"""

from fractions import Fraction as Q

eps = Q(39, 1000)
R = 1 + 2 * eps
N = 1050
S = 10**28


def log_interval(a, b):
    """Enclose log(b/a) by 2 atanh((b-a)/(b+a))."""
    v = (b - a) / (b + a)
    assert 0 <= v < 1
    n = 275
    lo = 2 * sum(v ** (2 * i + 1) / (2 * i + 1) for i in range(n))
    return lo, lo + 2 * v ** (2 * n + 1) / ((2 * n + 1) * (1 - v * v))


# On each support piece W_B(z) = c + b*z + a*z^2.
pieces = [
    (eps, 2 * eps, eps**2 / 2, -eps, Q(1, 2)),
    (2 * eps, 1 + eps, eps**2 / 2, 0, 0),
    (1 + eps, R, (eps**2 - (1 + eps) ** 2) / 2, 1 + eps, Q(-1, 2)),
]


def b_mass():
    """Interval for the integral of W_B(z)/z."""
    low = high = Q(0)
    for x, y, c, b, a in pieces:
        v, w = log_interval(x, y)
        common = b * (y - x) + a * (y * y - x * x) / 2
        low += common + min(c * v, c * w)
        high += common + max(c * v, c * w)
    return low, high


def poly_moments(parts):
    """Integral of (1-z/R)^k times a piecewise quadratic for k<N."""
    out = [Q(0)] * N
    for x, y, c, b, a in parts:
        # Substitute q=1-z/R.  antiderivatives at the two endpoints.
        for sign, v in ((1, 1 - x / R), (-1, 1 - y / R)):
            p = sign * R * v
            C = c + b * R + a * R**2
            B = -(b * R + 2 * a * R**2) * v
            A = a * R**2 * v**2
            for k in range(N):
                out[k] += p * (C / (k + 1) + B / (k + 2) + A / (k + 3))
                p *= v
    return out


def floor(q):
    return q.numerator // q.denominator


def ceil(q):
    return -floor(-q)


def starting_moments():
    """Intervals in units of 1/S for E[(1-a/R)^k] and E[b/R*(1-b/R)^k]."""
    L = poly_moments([(Q(0), 2 * eps, 1 - 2 * eps, 1, 0), (2 * eps, R, R, -1, 0)])
    B = poly_moments(pieces)
    lo, hi = b_mass()
    alo, ahi = L[0] - 2 * hi, L[0] - 2 * lo
    assert alo > 0 and lo > 0
    ma, mb = [], []
    t = Q(0)
    for k in range(N):
        # W_A(z)/z = (1-|z-2 eps|) - 2 W_B(z)/z.
        # The kth moment of W_B/z is its mass minus t.
        l, h = L[k] - 2 * (hi - t), L[k] - 2 * (lo - t)
        assert l >= 0 and B[k] >= 0
        ma.append((floor(S * l / ahi), ceil(S * h / alo)))
        mb.append((floor(S * B[k] / (R * hi)), ceil(S * B[k] / (R * lo))))
        t += B[k] / R
    return ma, mb


def mix(prev, ma, j):
    """Weighted moments of (j*old + new)/(j+1) by binomial convolution."""
    result = []
    for k in range(N):
        low = high = 0
        w = j**k
        for i in range(k + 1):
            p, q = prev[k - i]
            r, s = ma[i]
            low += w * p * r
            high += w * q * s
            if i < k:
                w, rem = divmod(w * (k - i), j * (i + 1))
                assert rem == 0
        den = S * (j + 1) ** k
        result.append((low // den, -((-high) // den)))
    return result


def fraction(m, j):
    """E[b/(b+a_1+...+a_j)].  The geometric remainder is at most rho**N."""
    den = (j + 1) * S
    rho = 1 - eps / ((j + 1) * R)
    return Q(sum(p for p, _ in m), den), Q(sum(q for _, q in m), den) + rho**N


def report(label, lo, hi):
    print(label, "[", floor(10**7 * lo), ",", ceil(10**7 * hi), "] / 10000000")


if __name__ == "__main__":
    ma, mb = starting_moments()
    one = mix(mb, ma, 1)
    two = mix(one, ma, 2)
    p, q = fraction(one, 1)
    u, v = fraction(two, 2)
    # Integrate the conditional chance B ends after each independent A.
    report("B wins against A", 1 - q, 1 - p)
    report("B wins against two A", 1 - 2 * q + u, 1 - 2 * p + v)
    assert 1 - q > Q(1, 2)
    assert 1 - 2 * p + v < Q(1, 3)
