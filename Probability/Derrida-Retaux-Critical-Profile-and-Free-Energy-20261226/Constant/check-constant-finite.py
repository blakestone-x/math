"""Rigorous finite coefficient check for the continuous flow example.

Run with Python 3.12 and python-flint 0.9.0.  Arguments are the last
degree (default 2048) and working precision in bits (default 384).
The algebraic reduction and Newton identity are in constant-finite.tex.
"""
import sys

import flint
from flint import arb, arb_series, ctx


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def primitive(y):
    return 1 / (1 - y) + (1 - y).log()


def forward_origin(y0, half_time):
    """Certify the positive branch by bracketing an increasing function."""
    target = primitive(y0) + half_time
    v = arb(7) / 10
    for _ in range(ctx.prec.bit_length() + 1):
        v = (v - (primitive(v) - target) * (1 - v)**2 / v).mid()
    eps = arb(2)**(12 - ctx.prec)
    left, right = v - eps, v + eps
    check(y0 < left and right < 1, "forward origin outside (y0,1)")
    check(primitive(left) < target and target < primitive(right),
          "failed to bracket the forward origin")
    return left.union(right)


def flow(y, y0, target_origin):
    """Enclose V=(Y-y)/(1-y)^2 by doubling Taylor precision."""
    n = y.prec
    t = 1 - y
    coeff = [(target_origin - y0) / (1 - y0)**2]
    while len(coeff) < n:
        k = len(coeff)
        k2 = min(2*k, n)
        ctx.cap = k2
        tk = arb_series(t, k2)
        v = arb_series(coeff, k2)
        h = 1 - tk*v
        # The constant and other terms below k of the true residual
        # are zero. Only degrees k through k2-1 enter the correction.
        check(h[0] > 0, "logarithm at nonpositive constant")
        raw = -(v/h + h.log())
        check(raw.prec == k2, "lost precision in the implicit residual")
        high = arb_series([raw[i] for i in range(k, k2)], k2-k)
        denom = 1 - tk*h
        check(denom[0] > 0, "nonpositive derivative factor")
        correction = high*h*h/denom
        check(correction.prec == k2-k, "lost precision in the correction")
        coeff.extend(correction[i] for i in range(k2-k))
    ctx.cap = n
    v = arb_series(coeff, n)
    return v, y + t*t*v


def verify(last, bits):
    check(last >= 2 and bits >= 64, "invalid degree or precision")
    ctx.prec = bits
    ctx.cap = last + 1
    y0 = arb(3)/5
    ym0 = arb(3)/10
    alpha = ym0*ym0
    w = y0*y0 - alpha
    beta = (arb(3)/5)*w*w
    c, d = w - beta/w, w/4
    half_time = arb(15)/14 + (arb(4)/7).log()
    m = (2*half_time).exp()
    yp0 = forward_origin(y0, half_time)

    z = arb_series([0, 1])
    b = c + d*z/(1-z)
    x = (b + (b*b + 4*beta).sqrt())/2
    y = (x + alpha).sqrt()
    check(x[0].overlaps(w) and y[0].overlaps(y0), "wrong inverse branch")
    plus, yp = flow(y, y0, yp0)
    minus, ym = flow(y, y0, ym0)
    xp, xm = yp*yp - alpha, ym*ym - alpha
    check(xm[0].contains(0), "backward origin mismatch")
    xm[0] = 0  # exact by the prescribed flow time
    numerator = plus*(yp+y)*(xp*x+beta)*xm
    denominator = -m*minus*(ym+y)*(x*xm+beta)*xp
    check(denominator[0] > 0, "bad denominator")
    q = numerator/denominator
    check(q.prec == last+1 and q[0].is_zero(), "wrong length or constant")
    bound = arb(4)/25
    for i in range(1, last+1):
        check(q[i].is_finite() and q[i]*i*arb(i).sqrt() > bound,
              "unproved coefficient at degree %d" % i)

    print("Python", sys.version.split()[0], "python-flint", flint.__version__,
          "FLINT", flint.__FLINT_VERSION__)
    print("degree", last, "bits", bits)
    print("m", m.str(36))
    print("Y_plus(0)", yp0.str(36))
    print("q_0 = 0, n^(3/2) q_n > 4/25 for 1 <= n <=", last)
    print("minimum coefficient relative accuracy in bits",
          min(q[i].rel_accuracy_bits() for i in range(1, last+1)))
    for i in sorted(set([1, 2, last])):
        print("n", i, "n^(3/2) q_n", (q[i]*i*arb(i).sqrt()).str(22))


if __name__ == "__main__":
    verify(int(sys.argv[1]) if len(sys.argv) > 1 else 2048,
           int(sys.argv[2]) if len(sys.argv) > 2 else 384)
