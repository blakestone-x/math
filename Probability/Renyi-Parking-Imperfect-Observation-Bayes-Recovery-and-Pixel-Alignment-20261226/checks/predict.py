"""Predictions in the limiting experiment, written before street simulation."""

import math
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.special import gammainc

xstar = brentq(lambda x: math.expm1(x * x / 2) - x * x, 1, 2)


def g(m):
    return -math.expm1(-m) / m if m else 1.0


def integral_values(lam, ell):
    # y inverse winning time. Conditional winning rate r=y*z,
    # z has density z exp(-z). The vacancy factor for the earliest
    # observable class has mass (ell-r/lam)_+.
    def terms(y):
        if y == 0:
            return (0.0, 0.0)
        a = lam * ell / y
        target = ell * gammainc(2, a) - 2 * y / lam * gammainc(3, a)
        later = ell * y * gammainc(1, a) - y * y / lam * gammainc(2, a)
        remain = lam * ell**2 / 2 - later
        return (target * math.exp(-y), target * math.exp(-y) * g(remain))

    return [quad(lambda y: terms(y)[i], 0, 60, epsabs=1e-12)[0] for i in range(2)]


if __name__ == "__main__":
    print(f"optimizer {xstar:.12f} envelope {xstar*g(xstar*xstar/2):.12f}")
    print("lambda theta mean_count nonempty win_in_class credited_success")
    for lam, mode in [
        (1, "a"),
        (4, "a"),
        (4, "t"),
        (25, "a"),
        (25, "t"),
        (100, "a"),
        (100, "t"),
        (100, "h"),
    ]:
        ell = 1.0 if mode == "a" else xstar / math.sqrt(lam)
        theta = (1 - ell) / 2 + (0.5 if mode == "h" else 0.0)
        m = lam * ell**2 / 2
        print(
            lam,
            *(
                f"{v:.9f}"
                for v in (theta, m, -math.expm1(-m), *integral_values(lam, ell))
            ),
        )
