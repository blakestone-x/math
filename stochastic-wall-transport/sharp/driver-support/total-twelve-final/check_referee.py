#!/usr/bin/env python3
"""Fresh exact checks for the final rank-six (4,4,2,1,1) role.

This checker deliberately imports nothing from run14/private/verification.
It tests the finite premises behind the coefficient-space, shell-shift, and
distinct-shell sum-of-squares arguments.  The algebraic implications are
reconstructed in REPORT.md.
"""

from collections import Counter
from itertools import product
from math import isqrt


P = ((0, 4, 4),)
Q = ((0, 21, 45),)
D = ((1, -4, -4), (1, 4, 4))
A = ((11, -16, 8), (11, -8, 16), (11, 8, -16), (11, 16, -8))
B = ((1, -45, -21), (1, -21, -45), (1, 21, 45), (1, 45, 21))
FIELDS = {"P": P, "Q": Q, "D": D, "A": A, "B": B}
SHELL = {"P": 32, "Q": 2466, "D": 33, "A": 441, "B": 2467}


def add(x, y):
    return tuple(a + b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a - b for a, b in zip(x, y))


def neg(x):
    return tuple(-a for a in x)


def norm2(x):
    return sum(a * a for a in x)


def signed(lines):
    return tuple(lines) + tuple(neg(p) for p in lines)


def differences(lines):
    s = signed(lines)
    return {sub(x, y) for x in s for y in s if x != y}


def cross_sums(left, right):
    return Counter(add(x, y) for x, y in product(signed(left), signed(right)))


def admissible_real_factor_modes(p, target):
    """Modes u for which both p+u and p-u occur in target's signed support.

    In a complex coordinate on the single plane, H is a monomial z^p and
    proj(G)=i*alpha*z^p.  Reality of alpha pairs u with -u, so these are the
    only modes that can survive without leaving the target support.
    """
    shifted = {sub(q, p) for q in signed(target)}
    return shifted & {neg(u) for u in shifted}


def integer_shell(n):
    radius = isqrt(n)
    return {
        (x, y, z)
        for x in range(-radius, radius + 1)
        for y in range(-radius, radius + 1)
        for z in range(-radius, radius + 1)
        if x * x + y * y + z * z == n
    }


def main():
    # Exact role transcription.
    for name, lines in FIELDS.items():
        assert all(norm2(p) == SHELL[name] for p in lines)
        assert len(set(signed(lines))) == 2 * len(lines)

    # Include P-Q explicitly: it is needed to place P inside D=Q^perp.
    forced = (("Q", "D"), ("Q", "A"), ("P", "B"), ("P", "Q"))
    for left, right in forced:
        overlap = differences(FIELDS[left]) & differences(FIELDS[right])
        counts = cross_sums(FIELDS[left], FIELDS[right])
        assert not overlap
        assert max(counts.values()) == 1
        assert len(counts) == len(signed(FIELDS[left])) * len(signed(FIELDS[right]))
        print(
            "UNIQUE_CROSS_SUMS",
            left,
            right,
            len(counts),
            "difference_overlap=0",
        )

    # The exact two-pair support has isolated 2p, 2q, p+q and p-q modes.
    p, q = D
    special = (add(p, p), add(q, q), add(p, q), sub(p, q))
    assert len(set(special + tuple(neg(x) for x in special))) == 8
    print("DOUBLE_SPECIAL_FREQUENCIES", special)

    # Exhaust the possible real scalar factor modes in each single-plane
    # projection.  This directly seeks a counterexample to the shell shift.
    factor_cases = (
        ("d", P[0], D, 1),
        ("a", P[0], A, 409),
        ("b", Q[0], B, 1),
    )
    for name, single, target, expected in factor_cases:
        modes = admissible_real_factor_modes(single, target)
        assert modes
        assert {norm2(u) for u in modes} == {expected}
        print("FACTOR_MODES", name, sorted(modes), "shell", expected)

    # Exhaust every integer frequency on the two scalar shells used in the
    # final sum-of-squares identity.  At 2q for a top-shell mode q, q+q is the
    # sole top-shell decomposition and no shell-1 square can contribute.
    low = integer_shell(1)
    high = integer_shell(409)
    assert len(low) == 6 and len(high) == 192
    for q in high:
        two_q = add(q, q)
        top_decomp = [
            (r, s) for r, s in product(high, repeat=2) if add(r, s) == two_q
        ]
        low_decomp = [
            (r, s) for r, s in product(low, repeat=2) if add(r, s) == two_q
        ]
        assert top_decomp == [(q, q)]
        assert not low_decomp
    print("TOP_SHELL_DOUBLE_MODES_ISOLATED", len(high))
    print("PASS finite premises for final-role proof")


if __name__ == "__main__":
    main()
