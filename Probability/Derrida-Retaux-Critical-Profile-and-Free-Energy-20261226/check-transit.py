"""Exact sign and interval certificate for m=2, d=1. Python 3 stdlib."""
from fractions import Fraction as Q


def check(condition):
    if not condition:
        raise ArithmeticError("failed certificate")


# Polynomials as ascending coefficient lists. No truncation.
X = [0, 1]
P = [0, 0, Q(1, 4), -Q(1, 16), Q(1, 128), Q(3, 512),
     -Q(41, 6144), Q(103, 24576), -Q(213, 131072)]
T = [0, -Q(1, 8), Q(1, 96), Q(5, 768), -Q(89, 10240), Q(2207, 307200)]
R = Q(1, 5000)


def add(*ps):
    return [sum(p[i] for p in ps if i < len(p))
            for i in range(max(map(len, ps)))]


def scale(a, p):
    return [a * c for c in p]


def mul(p, q):
    v = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            v[i+j] += a*b
    return v


def compose(p, q):
    v = [0]
    for a in reversed(p):
        v = add([a], mul(v, q))
    return v


def value(p, x):
    v = 0
    for a in reversed(p):
        v = a + x*v
    return v


def positive(p, order, end):
    # Strict positivity on (0,end] by the triangle inequality.
    check(all(c == 0 for c in p[:order]))
    check(p[order] > end * value(list(map(abs, p[order+1:])), end))


def barriers():
    for e in [-1, 1]:
        # Pair the upper graph with the lower time bound, and conversely.
        p = P + [e]
        t = T + [-4*e]
        positive(p, 2, 2*R)
        positive(add(X, scale(-1, p)), 1, 2*R)
        positive(add([0, 0, 1], scale(-1, p)), 2, 2*R)
        dp = [j*p[j] for j in range(1, len(p))]
        positive(add([1], scale(-1, dp)), 0, 2*R)
        positive(add(dp, [0, -Q(1, 2), 1]), 2, 2*R)
        dt = [j*t[j] for j in range(1, len(t))]
        positive(add([4, 2], [0, 0] + dt), 0, 2*R)

        z = add(X, p)
        graph = add(mul(add([2], z), compose(p, z)),
                    scale(-2, mul(add([1], z), p)))
        positive(scale(e, graph), 10, R)

        # Alternating log bounds at p/x: lower if e=-1, upper if e=1.
        degree = 8 if e < 0 else 7
        log_poly = [0] + [Q((-1)**(k+1), k) for k in range(1, degree+1)]
        rest = add([-1], scale(2, compose(log_poly, p[1:])),
                   compose(t, z), scale(-1, t))
        clock = add(scale(4, p[2:]), mul(add([1], p[1:]), rest))
        positive(scale(-e, clock), 7, R)


def log_bounds(y):
    # Natural logarithm on [1,2], by the positive series for 2 atanh(z).
    check(1 <= y <= 2)
    z = (y-1)/(y+1)
    n = 36
    lo = 2*sum(z**(2*k+1)/(2*k+1) for k in range(n))
    hi = lo + 2*z**(2*n+1)/((2*n+1)*(1-z*z))
    return lo, hi


def iterate(x, h, n, upper):
    # Values in units of 10^(-60), both operations monotone.
    scale = 10**60
    sign = -1 if upper else 1
    a = sign * ((sign*x*scale) // 1)
    b = sign * ((sign*h*scale) // 1)
    for _ in range(n):
        a += b
        b = sign * ((sign * 2*b*(scale+a)) // (2*scale+a))
    return Q(b, scale)


def certify(x, k, decimal_lower, decimal_upper):
    check(0 < x <= R)
    log2lo, log2hi = log_bounds(Q(2))
    lx, ux = log_bounds(x * 2**14)
    base = -4/x + value(T, x)
    time_lo = base + 2*(lx - 14*log2hi) - 4*x**6
    time_hi = base + 2*(ux - 14*log2lo) + 4*x**6

    n = 40150
    h = value(P, x)
    lo = iterate(x, h-x**9, n, False)
    hi = iterate(x, h+x**9, n, True)
    check(1 < lo <= hi)
    # 2^n f is between lo-1 and hi.
    lower_log = k - n + log_bounds((lo-1)/2**k)[0]/log2hi
    upper_log = k - n + log_bounds(hi/2**k)[1]/log2lo
    check(Q(decimal_lower) < time_lo-upper_log <= time_hi-lower_log < Q(decimal_upper))
    print(f"x = {x}: ({decimal_lower}, {decimal_upper})")


if __name__ == "__main__":
    barriers()
    certify(Q(1, 10000), 130, "1.0250759444746401769", "1.0250759444746401771")
    certify(Q(80001, 800000000), 131, "1.0250759444746399530", "1.0250759444746399532")
