"""Boundary certificate for the square-root flow of constant.tex.

Run python slit.py with python-flint 0.9.0. Validity uses only enclosing
Arb operations and strict comparisons, checked without Python assertions.
Adaptive choices and approximate centers need not be accurate themselves.
"""

import flint
from flint import acb, arb, ctx
import sys

ctx.prec = 80
al = arb("0.09")
beta = arb("0.6") * arb("0.27") ** 2
d = arb("0.0675")
g = arb("0.0405")
E = arb(15) / 14 + (arb(4) / 7).log()
m = (2 * E).exp()
R = arb("1.02")
i = acb(0, 1)


class Retry(Exception):
    pass


def check(cond, why):
    if not cond:
        raise Retry(why)


def make_vr(interval, lip):
    # Work directly with v, r, A on the straight lip.
    if lip:
        v = i * interval * (R - 1).sqrt()
    else:
        # Homogeneous rescaling v = 1 on the outer semicircle.
        # Use a first derivative enclosure to bound x over the arc.
        def fn(th):
            z = R * (-i * arb.pi() * th).exp()
            u = g + d / (1 - z)
            x = u / 2 * (1 + (1 + 4 * beta / (u * u)).sqrt())
            return z, u, x

        z, u, x = fn(interval)
        X = fn(interval.mid())[2]
        dx = -i * arb.pi() * d * z / (1 - z) ** 2 * x / (2 * x - u)
        A = X + dx * arb(0, interval.rad())
        # The lower boundary value of the square root at theta=0.
        r = -i * (-A - al).sqrt() if interval < arb("0.03") else (A + al).sqrt()
        check(abs(r) > 0, "init")
        return acb(1), r, A
    A0 = d + g * v * v
    A = A0 / 2 * (1 + (1 + 4 * beta * (v * v / A0) ** 2).sqrt())
    r = (A + al * v * v).sqrt()
    check(r.real > 0, "init")
    return v, r, A


def path(v, r, A, sgn, n):
    p = r - v
    J = beta * v**4

    def deriv(h):
        b = 1 + p * h
        return (r + p * p * h) / (b * b)

    prev = acb(0)
    prev_rad = arb(0)
    for k in range(n):
        L = sgn * E * k * (2 * n - k) / (n * n)
        H = sgn * E * (k + 1) * (2 * n - k - 1) / (n * n)
        # Untested predictors. The interval D is used only here.
        D = L.union(H)
        center = prev
        for _ in range(3):
            b = 1 + p * center
            center = (center - ((b.log() + v * center / b - D) / deriv(center))).mid()
        # Test the contraction on a complex disk centered here.
        B = 1 + p * center
        dg = (1 / deriv(center)).mid()
        val = B.log() + v * center / B
        e = abs(dg) * (abs(val - (H + L) / 2) + abs(H - L) / 2)
        old = abs(center - prev) + prev_rad
        radius = (e.upper().max(old.upper()) * arb("1.45")).upper()
        check(old < radius and radius > 0, "old")
        disk = acb(arb(0, radius), arb(0, radius))
        allh = center + disk
        b = 1 + p * allh
        check(b.real > 0, "b")
        q = abs(1 - dg * deriv(center)) + radius * abs(dg) * abs(
            p * (p * b + 2 * v) / b**3
        )
        check(q < 1 and abs(dg) > 0 and e + q * radius < radius, "contract")
        # Verify nonvanishing at all intermediate times.
        rt = r + p * p * allh
        check(abs(rt) > 0, "rt")
        At = rt * rt - al * v * v
        if sgn == 1:
            check(abs(At) > 0, "A+")
        else:
            check(abs(rt + r) > 0, "r-+r")
            check(abs(At * A + J) > 0, "A-A+J")
        # Enclose the root at the right endpoint of this time step.
        prev = (center - dg * (val - H)).mid()
        w = 1 + p * prev
        err = abs(dg * (w.log() + v * prev / w - H))
        check(abs(center - prev) < radius, "predict")
        prev_rad = (err / (1 - q)).upper()
        check(prev_rad.is_finite() and prev_rad >= 0, "error")
    return prev + acb(arb(0, prev_rad), arb(0, prev_rad))


def test(x, lip, n):
    v, r, A = make_vr(x, lip)
    hp = path(v, r, A, 1, n)
    hm = path(v, r, A, -1, n)
    p = r - v
    rp = r + p * p * hp
    rm = r + p * p * hm
    Ap = rp * rp - al * v * v
    Am = rm * rm - al * v * v
    J = beta * v**4
    Q = -hp * (rp + r) * (Ap * A + J) * Am / (m * hm * (rm + r) * (Am * A + J) * Ap)
    check(abs(Q) < 10, "Q")
    if not lip:
        return
    # Ordinary complex derivatives with respect to v on the lip.
    dA = (2 * g * v * A + 4 * beta * v**3) / (2 * A - g * v * v - d)
    dr = (dA + 2 * al * v) / (2 * r)

    def dy(h, b1):
        b = 1 + p * h
        dh = -h * ((dr - 1) * (b - v * h) + b) / b1
        return dh, dr + 2 * p * (dr - 1) * h + p * p * dh

    dhp, drp = dy(hp, rp)
    dhm, drm = dy(hm, rm)
    dAp = 2 * rp * drp - 2 * al * v
    dAm = 2 * rm * drm - 2 * al * v
    dJ = 4 * beta * v**3
    dQ = Q * (
        dhp / hp
        + (drp + dr) / (rp + r)
        + (dAp * A + Ap * dA + dJ) / (Ap * A + J)
        + dAm / Am
        - dhm / hm
        - (drm + dr) / (rm + r)
        - (dAm * A + Am * dA + dJ) / (Am * A + J)
        - dAp / Ap
    )
    check(dQ.real < -1, "dQ")


if __name__ == "__main__":
    from collections import Counter

    print(
        "Python",
        sys.version.split()[0],
        "python-flint",
        flint.__version__,
        "FLINT",
        flint.__FLINT_VERSION__,
        "bits",
        ctx.prec,
    )
    for lip in (False, True):
        c = Counter()

        def visit(k, N):
            x = arb(2 * k + 1, 1) / (2 * N)
            n = 48 if not lip and 50 * k < 3 * N else 24
            try:
                test(x, lip, n)
            except Retry as e:
                if N >= 262144:
                    print(x, n, e)
                    raise
                visit(2 * k, N * 2)
                visit(2 * k + 1, N * 2)
            else:
                c[N] += 1

        visit(0, 1)
        print(
            "straight lip" if lip else "outer arc",
            sorted(c.items()),
            "pieces",
            sum(c.values()),
            flush=True,
        )
    print(
        "Verified contraction and nonvanishing for both signs and all intermediate times."
    )
    print("Verified |P| < 10 on both pieces and Re(dP/dv) < -1 on the straight lip.")
