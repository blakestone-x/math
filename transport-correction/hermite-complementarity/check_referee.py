#!/usr/bin/env python3
"""Independent exact checks for the universal Hermite continuation lemma.

This file deliberately does not import the theory-agent checker.  It derives
all integrals from polynomial definitions and, as a separate final test,
compares those independently derived matrices with the production routines.
"""

from fractions import Fraction
import importlib.util
from pathlib import Path

import sympy as sp


z = sp.symbols("z", real=True)
PI0 = sp.Rational(314159, 100000)


def integ(poly, h):
    return sp.integrate(sp.expand(poly), (z, 0, h))


def q_interior(w, h, t, C):
    return integ(sp.diff(w, z, 2) ** 2 + 2 * t * sp.diff(w, z) ** 2 + C * w ** 2, h)


def q_wall(w, h, t, m, pot):
    return integ(
        sp.diff(w, z, 2) ** 2
        + 2 * t * sp.diff(w, z) ** 2
        + m * w ** 2
        - 8 * pot * sp.cancel(w ** 2 / z ** 2),
        h,
    )


def hermite_shapes(h):
    q = z / h
    return sp.Matrix(
        [
            1 - 3 * q ** 2 + 2 * q ** 3,
            h * (q - 2 * q ** 2 + q ** 3),
            3 * q ** 2 - 2 * q ** 3,
            h * (-q ** 2 + q ** 3),
        ]
    )


def gram(functions):
    return sp.Matrix(
        [[integ(sp.cancel(fi * fj), H_CURRENT) for fj in functions] for fi in functions]
    )


def as_fraction(x):
    x = sp.Rational(x)
    return Fraction(int(x.p), int(x.q))


def as_fraction_matrix(A):
    return [[as_fraction(A[i, j]) for j in range(A.cols)] for i in range(A.rows)]


def assert_positive_exact(x, label):
    x = sp.factor(x)
    assert x.is_Rational and x > 0, (label, x)


# 1. Exact expansion identities and completed lower bounds, including the
# negative-mass branch absent from the original symbolic checker's assumptions.
interior_cases = [
    (sp.Rational(1, 5), sp.Rational(3), sp.Rational(7)),
    (sp.Rational(1, 4), sp.Rational(11), sp.Rational(-40)),
    (sp.Rational(1, 10), sp.Rational(100), sp.Rational(-5000)),
]
for h, t, C in interior_cases:
    p = 2 - 3 * z + 5 * z ** 2 - 7 * z ** 3
    v = z ** 2 * (h - z) ** 2 * (3 + 2 * z - z ** 2)
    f = -4 * t * sp.diff(p, z, 2) + 2 * C * p
    expansion_error = sp.simplify(
        q_interior(p + v, h, t, C)
        - q_interior(p, h, t, C)
        - q_interior(v, h, t, C)
        - integ(f * v, h)
    )
    assert expansion_error == 0, ("interior expansion", h, t, C, expansion_error)

    eta = h ** 2 / PI0 ** 2
    gamma = 1 + min(C, 0) * eta ** 2
    assert gamma > 0
    lower = q_interior(p, h, t, C) - eta ** 2 * integ(f ** 2, h) / (4 * gamma)
    assert_positive_exact(q_interior(p + v, h, t, C) - lower, "interior lower bound")


wall_cases = [
    (sp.Rational(1, 10), sp.Rational(5), sp.Rational(2), sp.Rational(5)),
    (sp.Rational(1, 100), sp.Rational(657), sp.Rational(-1000), sp.Rational(657)),
]
for h, t, m, pot in wall_cases:
    # Every active wall cubic has a z^2 factor.
    p = z ** 2 * (3 - 5 * z)
    v = z ** 2 * (h - z) ** 2 * (2 + z)
    f = -4 * t * sp.diff(p, z, 2) + 2 * m * p - 16 * pot * sp.cancel(p / z ** 2)
    expansion_error = sp.simplify(
        q_wall(p + v, h, t, m, pot)
        - q_wall(p, h, t, m, pot)
        - q_wall(v, h, t, m, pot)
        - integ(f * v, h)
    )
    assert expansion_error == 0, ("wall expansion", h, t, m, expansion_error)

    eta = h ** 2 / PI0 ** 2
    gamma = 1 - sp.Rational(4, 3) * pot * h ** 2 + min(m, 0) * eta ** 2
    assert gamma > 0
    lower = q_wall(p, h, t, m, pot) - eta ** 2 * integ(f ** 2, h) / (4 * gamma)
    assert_positive_exact(q_wall(p + v, h, t, m, pot) - lower, "wall lower bound")

    # Directly check the elementary singular remainder estimate on this v.
    singular = integ(sp.cancel(v ** 2 / z ** 2), h)
    rhs = h ** 2 * integ(sp.diff(v, z, 2) ** 2, h) / 6
    assert_positive_exact(rhs - singular, "wall h^2/6 estimate")


# 2. Independent matrix derivation and comparison with production arithmetic.
production_path = Path(__file__).resolve().parent.parent / "two-interior-gap/prototype_hermite_complementarity.py"
spec = importlib.util.spec_from_file_location("production_hermite", production_path)
production = importlib.util.module_from_spec(spec)
assert spec.loader is not None
spec.loader.exec_module(production)


def independent_interior_matrix(h, t, C):
    global H_CURRENT
    H_CURRENT = h
    B = hermite_shapes(h)
    Qshape = [
        sp.diff(b, z, 2) ** 2 + 2 * t * sp.diff(b, z) ** 2 + C * b ** 2 for b in B
    ]
    # Build bilinear matrices directly; Qshape above is intentionally unused in
    # the bilinear loop to avoid hiding a factor-of-two error.
    Q = sp.Matrix(
        [
            [
                integ(
                    sp.diff(B[i], z, 2) * sp.diff(B[j], z, 2)
                    + 2 * t * sp.diff(B[i], z) * sp.diff(B[j], z)
                    + C * B[i] * B[j],
                    h,
                )
                for j in range(4)
            ]
            for i in range(4)
        ]
    )
    F = sp.Matrix([-4 * t * sp.diff(b, z, 2) + 2 * C * b for b in B])
    FF = sp.Matrix([[integ(F[i] * F[j], h) for j in range(4)] for i in range(4)])
    eta = h ** 2 / PI0 ** 2
    gamma = 1 + min(C, 0) * eta ** 2
    return sp.simplify(Q - eta ** 2 * FF / (4 * gamma))


def independent_wall_matrix(h, t, m, pot):
    B = hermite_shapes(h)[2:4, :]
    Q = sp.Matrix(
        [
            [
                integ(
                    sp.diff(B[i], z, 2) * sp.diff(B[j], z, 2)
                    + 2 * t * sp.diff(B[i], z) * sp.diff(B[j], z)
                    + m * B[i] * B[j]
                    - 8 * pot * sp.cancel(B[i] * B[j] / z ** 2),
                    h,
                )
                for j in range(2)
            ]
            for i in range(2)
        ]
    )
    F = sp.Matrix(
        [
            -4 * t * sp.diff(b, z, 2)
            + 2 * m * b
            - 16 * pot * sp.cancel(b / z ** 2)
            for b in B
        ]
    )
    assert all(not sp.denom(sp.cancel(fi)).has(z) for fi in F)
    FF = sp.Matrix([[integ(F[i] * F[j], h) for j in range(2)] for i in range(2)])
    eta = h ** 2 / PI0 ** 2
    gamma = 1 - sp.Rational(4, 3) * pot * h ** 2 + min(m, 0) * eta ** 2
    return sp.simplify(Q - eta ** 2 * FF / (4 * gamma))


for h, t, C in [
    (sp.Rational(1, 7), sp.Rational(5), sp.Rational(3)),
    (sp.Rational(1, 11), sp.Rational(17), sp.Rational(-20)),
]:
    expected = as_fraction_matrix(independent_interior_matrix(h, t, C))
    observed = production.constant_cell_coeff(
        as_fraction(h), as_fraction(t), as_fraction(C), as_fraction(PI0)
    )
    assert observed == expected, ("production interior mismatch", h, t, C)


for h, t, m, pot in [
    (sp.Rational(1, 100), sp.Rational(657), sp.Rational(500), sp.Rational(657)),
    (sp.Rational(1, 50), sp.Rational(100), sp.Rational(-40), sp.Rational(100)),
]:
    expected = as_fraction_matrix(independent_wall_matrix(h, t, m, pot))
    observed = production.boundary_active_cell_coeff(
        as_fraction(h), as_fraction(t), as_fraction(m), as_fraction(pot), as_fraction(PI0)
    )
    assert observed == expected, ("production wall mismatch", h, t, m, pot)


# 3. Scalar concavity branches behind the fixed-space Loewner argument.
# min(affine,0) is concave, including a sign crossing.  Test exact midpoint
# inequalities for both interior and wall gamma normalizations.
for A, B, h in [
    (sp.Rational(-10), sp.Rational(6), sp.Rational(1, 5)),
    (sp.Rational(2), sp.Rational(-7), sp.Rational(1, 8)),
]:
    eta = h ** 2 / PI0 ** 2
    ga = 1 + min(A, 0) * eta ** 2
    gb = 1 + min(B, 0) * eta ** 2
    gm = 1 + min((A + B) / 2, 0) * eta ** 2
    assert gm >= (ga + gb) / 2


print("PASS exact interior and singular-wall expansion signs")
print("PASS negative-mass and wall h^2/6 remainder branches")
print("PASS independent local matrices equal production exact arithmetic")
print("PASS fixed-space gamma concavity across zero crossings")
