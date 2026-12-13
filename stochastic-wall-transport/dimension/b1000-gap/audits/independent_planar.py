"""Independent shell-accounting audit for the proposed planar dual.

The exact local form evaluator is the published one, but the traversal is
reimplemented here and every unresolved integer is classified by direct
search for x^2+y^2 rather than by the factorization predicate used in
dim3_dual_probe.py.  Thus the script checks the delicate dimension-specific
filter independently while preserving the exact rational form tests.
"""

import json
import os
import sys
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(ROOT))
os.chdir(ROOT)
import verify_core as verifier  # noqa: E402


def represented_by_two_squares(t):
    for x in range(isqrt(t) + 1):
        y2 = t - x * x
        y = isqrt(y2)
        if y * y == y2:
            return (x, y)
    return None


def main():
    candidate = ROOT / "dim3-1000.json"
    original_open = open

    def redirected(name, *args, **kwargs):
        path = candidate if name == "dim3-1000.json" else name
        return original_open(path, *args, **kwargs)

    verifier.open = redirected
    cells = verifier.build(1000, 10, 999992, 3)
    cutoff = max(g for _, g in cells) ** 2 // verifier.G**2
    certified_blocks = []
    leaves = []

    def test(t, p=1, q=1):
        return verifier.check(cells, 10, t, p, q)

    def block(a, b):
        if b < a:
            return
        if b - a >= 3:
            p, q = 4 * a * b, (a + b) ** 2
            if test(a, p, q) and test(b, p, q):
                certified_blocks.append((a, b))
                return
            m = (a + b) // 2
            block(a, m)
            block(m + 1, b)
            return
        leaves.extend(range(a, b + 1))

    a = 1
    while a <= cutoff:
        b = min(cutoff, a + max(1, a // 8))
        block(a, b)
        a = b + 1

    reps = {}
    forbidden = []
    for t in leaves:
        rep = represented_by_two_squares(t)
        if rep is None:
            forbidden.append(t)
        else:
            reps[t] = rep
            assert test(t)

    # Check the primal support vectors are genuinely planar lattice vectors.
    _, vectors, _, _ = json.loads(candidate.read_text())
    support = [sum(x * x for x in v) for v in vectors]
    assert all(len(v) <= 2 and any(v) for v in vectors)
    assert all(represented_by_two_squares(t) is not None for t in support)

    I = sum(2 * d * g for d, g in cells)
    J = sum(2 * d * g * g for d, g in cells)
    b = 1000**2 // 2
    upper = Q((J + b * verifier.Z * 10 * verifier.G**2) * verifier.Z * 10,
              I * I)
    print("cutoff", cutoff)
    print("certified blocks", len(certified_blocks), "unresolved integers", len(leaves))
    print("directly represented leaves", sorted(reps.items()))
    print("forbidden leaves", forbidden)
    print("support", support)
    print("upper exact", upper.numerator, upper.denominator)
    print("upper decimal", float(upper))
    assert upper < Q(271726725, 10**6)


if __name__ == "__main__":
    main()
