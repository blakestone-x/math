"""Arithmetic regressions for outer.md. These do not test the limiting proof."""

import json
from fractions import Fraction as Q
from itertools import product


def check_moments():
    count = 0
    for a, q, u, w in product([Q(k, 8) for k in range(-2, 3)], repeat=4):
        b, p = 1 - q, 1 - a
        if abs(a) + abs(q) > Q(1, 4):
            continue
        for J, HB, AC, S, Y, Z in ((1, 2, 3, 4, 5, 6), (-3, 7, -2, 5, -1, 0)):
            HA, BC = J - HB, J - AC
            # S is the y moment of the four probe contacts, counted at one end.
            # Y, Z are the y moments on HB and AC respectively.
            D_HA = u * HA + a * (S - Y)
            D_HB = -w * HB + b * Y
            D_AC = -u * AC + p * Z
            D_BC = w * BC + q * (S - Z)
            assert D_HA == u * J - (u + a * w / b) * HB + a * (S - D_HB / b)
            assert D_BC == w * J - (w + q * u / p) * AC + q * (S - D_AC / p)
            count += 1
    return count


def check_slopes():
    count = 0
    for a, b in product([Q(k, 32) for k in range(-32, 65)], repeat=2):
        if a > b:
            continue
        l, n = abs(a), abs(1 - b)
        s = l + n
        if s >= 1:
            assert min(abs(a), abs(b)) + min(abs(1-a), abs(1-b)) >= 1
        else:
            assert min(abs(b)-(1-n), abs(1-a)-(1-l), b-a-(1-s)) >= 0
            if s >= Q(1, 4):
                # (sqrt(3s)+sqrt(1-s))^2 >= 3, squared after rearrangement.
                assert 3*s*(1-s) >= (1-s)**2
            else:
                assert min(b, 1-a, b-a) >= Q(3, 4)
                assert max(l / b, n / (1-a)) <= Q(1, 4)
        count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    assert 24**17 > 256 * 17**17
    assert Q(3, 4) * Q(27, 32) > Q(1, 2)
    print(json.dumps({"moments": check_moments(), "slopes": check_slopes(),
                      "constant_inequalities": 2}, sort_keys=True))
