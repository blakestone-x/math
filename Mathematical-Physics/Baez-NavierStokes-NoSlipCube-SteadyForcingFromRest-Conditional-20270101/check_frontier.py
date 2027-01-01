"""Exact arithmetic and finite regression checks for M, H, and U.

Run in a directory containing the three papers' Lean sources and transcripts.
This script verifies powers and budgets, not the analytical PDE estimates.
"""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent


def eq(actual, expected, name):
    if actual != expected:
        raise ValueError(f"{name}: {actual!r} != {expected!r}")


def scaling():
    # Each power is a pair (number of modes, log of the number of modes).
    rho = (Q(-1, 3), 0)
    nu = (Q(1, 6), Q(1, 2))

    def pair(u, v, a, b):
        return tuple(a*x + b*y for x, y in zip(u, v))

    eq(pair(rho, nu, 2, -1), (Q(-5, 6), Q(-1, 2)), "time")
    eq(pair(rho, nu, Q(-1, 2), -1), (0, Q(-1, 2)), "launch")
    g = pair(rho, nu, Q(3, 2), -2)
    eq(g, (Q(-5, 6), -1), "scaled steady force")
    eq(pair(g, (1, 0), 1, Q(1, 2)), (Q(-1, 3), -1), "typical force norm")
    eq(pair(rho, nu, 1, 2), (0, 1), "quadratic cost at the threshold")
    # A full union bound uses O(N^27) tests or fewer.
    eq((6+Q(1, 3))*3 + 6 + Q(2, 3), Q(77, 3), "point tests exponent")
    print("PASS  Joint Gaussian rescaling, quadratic displacement and nets")


def exterior():
    # Time interval length has factor 4^-n. The spatial gap has 2^(-n/2).
    eq(-2*(1-Q(3, 8)-Q(1, 4))+Q(1, 2), Q(-1, 4), "inner sum")
    eq(-2*(1-Q(7, 8)), Q(-1, 4), "outer sum")
    eq(1-Q(7, 8)-Q(1, 8), 0, "current interval")
    eq(1/(1-Q(1, 4)), Q(4, 3), "radial constant")
    eq(1/(1-2*Q(1, 4)), 2, "radial loss")
    # Scaled supports occupy volume h^(3/2).
    for p, k, cost in [(2, 0, Q(-3, 4)), (2, 1, Q(-5, 4)), (Q(6, 5), 0, Q(-1, 4))]:
        eq(-Q(3, 2)-Q(k, 2)+Q(3, 2)/p, cost, "force cost")
    eq(Q(2, 3)*Q(3, 8), Q(1, 4), "low response")
    eq(-Q(2, 3)*(1-Q(3, 8)), Q(-5, 12), "high response")
    print("PASS  Exterior time and gap powers, force costs and spectral band")


def localization():
    # Equalities in x = 1/p are affine, so the endpoint checks are sufficient.
    for x in [Q(2, 3), Q(3, 4)]:
        inv_q = (4-3*x)/2
        alpha = 3*x-Q(3, 2)
        eq(2*(inv_q-Q(1, 2))+3*(x-Q(1, 2)), Q(3, 2), "energy interpolation")
        eq(1-3*(x-Q(1, 2)), 1-alpha, "pressure embedding")
        eq(-1+1-alpha+alpha, 0, "linear pressure flux")
        eq(3*x+2*(1-x)-2, x, "near surface gain")
        eq((3*x+1-2+2-2*x, -3+2), (1+x, -1), "far surface gain")
    # Shell estimates are powers (R, d) in the patch radius and the distance.
    # First factor d/R for the layer, second factor R^(5/2) d^(-3) d.
    eq((-1+Q(5, 2), 1-3+1), (Q(3, 2), -1), "layer shell")
    eq((-Q(3, 2)+Q(5, 2), Q(3, 2)-4+Q(3, 2)), (1, -1), "volume shell")
    eq(1+3*Q(2, 3)-Q(4, 3), Q(5, 3), "harmonic pressure")
    gamma = Q(3, 4)
    eq(2*(gamma+Q(2, 3))+Q(5, 3)-4, Q(1, 2), "stress potential")
    print("PASS  Energy and trace powers, pressure shells and local regularity")


def dependence_test():
    # Four orthonormal coefficient vectors, mixed by a normalized Hadamard
    # matrix. Patches observe two disjoint pairs of coordinates of the same
    # vector. Use a nonsymmetric target and a norm of each pair. Replace
    # Euclidean local distance by max distance (still 1-Lipschitz).
    H = [(1, 1, 1, 1), (1, -1, 1, -1), (1, 1, -1, -1), (1, -1, -1, 1)]
    for i in range(4):
        for j in range(4):
            eq(sum(x*y for x, y in zip(H[i], H[j])), 4*(i == j), "orthogonality")
    # Use only three input coordinates, giving genuinely dependent patches.
    L, sigma = Q(3, 2), Q(1, 3)
    target = (Q(1, 5), Q(-1, 4), Q(1, 7), Q(1, 9))

    def scores(x):
        v = [sigma*sum(a*b for a, b in zip(row, x))/2 - t for row, t in zip(H, target)]
        return [max(1-L*max(map(abs, v[i:i+2])), Q(0)) for i in (0, 2)]

    inputs = list(product(range(-2, 3), repeat=3))
    data = [(x, scores(x)) for x in inputs]
    for x, u in data:
        for y, v in data:
            s = sum((a-b)**2 for a, b in zip(u, v))
            bound = L**2 * sigma**2 * sum((a-b)**2 for a, b in zip(x, y))
            if s > bound:
                raise ValueError("disjoint Lipschitz inequality")
            # Square the reverse triangle comparison only when both sides
            # of A+B-bound <= 2 sqrt(AB) are nonnegative.
            A, B = sum(a*a for a in u), sum(b*b for b in v)
            if max(A+B-bound, 0)**2 > 4*A*B:
                raise ValueError("Euclidean score inequality")
    eq(Q(1, 2)*Q(1, 2)**2, 2*Q(1, 16), "second moment")
    eq(Q(1, 16)/4**2, Q(1, 256), "match count")
    print(f"PASS  {len(data)**2} pairs in a dependent, overlapping-coefficient example")


def time_budgets():
    # Put r=x^2, R=y^2. Check the sharp comparison of all three large-patch
    # terms after the late time integration. Early integrals in the mixed
    # and square rows use integrability and the logarithmic bound in U.
    count = 0
    for x in range(1, 21):
        for y in range(x, 32):
            r, R = Q(x*x), Q(y*y)
            for ell in (Q(0), Q(1, 1024), Q(1, 3), Q(1)):
                mr, mR = 1/r+ell, 1/R+ell
                rows = [ell/r**3+1/Q((x*y)**3), mR/Q(x**5), mr*mR/r**2]
                for term, c in zip(rows, (1, 1, 2)):
                    if r*term > c*mR/r:
                        raise ValueError("late-time patch")
                for term in [1/r**3, mr/Q(x**5), mr**2/r**2]:
                    if r*term > 2*mr/r:
                        raise ValueError("late-time maximum")
                if Q(x, y**3) > 1/R:
                    raise ValueError("early fourth moment")
                count += 1
    print(f"PASS  {count} exact diffusion radius and moment budgets")


def transcripts():
    cases = [
        ("Patterns", "PatternTests", 8, "estimates-lean-run.txt"),
        ("GlobalBounds", "GlobalBounds", 5, "estimates-lean-run.txt"),
        ("Simultaneous", "Simultaneous", 4, "simultaneous-lean-run.txt"),
    ]
    total = 0
    for name, namespace, number, transcript in cases:
        file = (HERE/f"{name}.lean").read_text(encoding="utf-8")
        if re.search(r"\b(sorry|admit|axiom)\b", file):
            raise ValueError(f"placeholder or additional axiom in {name}")
        declarations = set(re.findall(r"^#print axioms (\w+)", file, re.M))
        eq(len(declarations), number, name)
        reports = (HERE/transcript).read_text(encoding="utf-8").splitlines()
        for d in declarations:
            rec = f"'{namespace}.{d}' depends on axioms: [propext, Classical.choice, Quot.sound]"
            eq(reports.count(rec), 1, d)
        total += number
    print(f"PASS  {total} dependency reports across three formal sources")


if __name__ == "__main__":
    scaling()
    exterior()
    localization()
    dependence_test()
    time_budgets()
    transcripts()
    print("Scope limited to arithmetic, finite examples and log consistency. Replay Lean separately.")
