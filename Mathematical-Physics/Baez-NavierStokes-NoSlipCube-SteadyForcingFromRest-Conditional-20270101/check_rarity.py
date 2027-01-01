"""Finite checks for the probability and transfer papers. Python 3.

The algebraic tests below neither prove a PDE estimate nor invoke Lean.
See VERIFICATION.md for replay commands and the analytic assumptions.
"""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import re

here = Path(__file__).resolve().parent


def scales():
    # N powers at fixed d. Unit length rho=N^(-1/3), viscosity N^(1/6).
    rho, nu = -Q(1, 3), Q(1, 6)
    assert -rho / 2 - nu == 0
    assert 3 * rho / 2 - 2 * nu == -Q(5, 6)
    assert -Q(5, 6) - rho / 2 == 2 * rho  # Integrated force at T=L^2
    assert 2 * rho - nu == -Q(5, 6)
    # Wall error power vs number of matches, Section 2.
    assert (3 - Q(1, 20)) / 3 == 1 - Q(1, 60) < 1 - Q(1, 200)
    # Cost on a bounded field when a time derivative hits the kernel.
    assert -Q(5, 4) + Q(3, 4) - 1 == -Q(3, 2)
    # w = t/R^2 >= 1, h = m_R R^(-1) w^(-3/4).
    for a, b, j in [(2, Q(-3, 2), 1), (1, -1, 2)]:
        # Ratio R^a * t^b * m_R^j / h(t)
        assert a + 2 * b + 1 == 0
        assert b + Q(3, 4) <= 0 and j >= 1
    # In the sector estimate R_theta is of order theta^(-2).
    assert -1 - 2 * Q(3, 2) == -4
    print("Scaling, wall error, time decay and sector powers passed.")


def covering():
    count = 0
    for j in range(20):
        L = 2**j
        for k in range(j + 1):
            # Include the initial slab as a repeated h=1.
            balls = 0
            for h in [0] + list(range(j + 1)):
                balls += (L >> h)**3  # h-scale L^2 test sites
                balls += sum((L >> r)**3 for r in range(h, k + 1))
            assert balls <= 5 * L**3
            count += 1
    print(f"Dyadic test counts passed for {count} pairs of scale endpoints.")


def filters():
    # The dyadic inverse series telescopes for arbitrary cutoff values.
    count = 0
    for vals in product((Q(0), Q(1, 3), Q(1)), repeat=6):
        for x in [Q(1, 3), Q(5), Q(128)]:
            total = sum(Q(1, 2**j) * (vals[j+1] - vals[j]) / (x / 2**j)
                        for j in range(5))
            assert total == (vals[-1] - vals[0]) / x
            count += 1
    print(f"Inverse multiplier telescoping passed in {count} rational tests.")


def density():
    # A joint vector split in two parts. Only the low part moves.
    count = 0
    for x, y, p, q in product(range(-4, 5), repeat=4):
        delta = abs(p) + abs(q)
        B = abs(x) + abs(y)
        increase = (x+p)**2 + (y+q)**2 - x*x - y*y
        assert increase <= 2 * B * delta + delta**2
        count += 1
    assert Q(7, 20) + Q(1, 8) == Q(19, 40) < Q(1, 2)
    print(f"Density cost passed on {count} two-dimensional shifts. Return factor passed.")


def transcript():
    log = (here / "rarity-lean-run.txt").read_text(encoding="utf8")
    for ns, file, count in [("RareRegularity", "GaussianSlice", 5),
                            ("FreeContinuation", "FreeContinuation", 8)]:
        src = (here / (file+".lean")).read_text(encoding="utf8")
        names = re.findall(r"^#print axioms (\w+)", src, re.M)
        assert len(names) == count == len(set(names))
        for name in names:
            assert re.search(r"^theorem " + name + r"\b", src, re.M)
            assert ("'" + ns + "." + name +
                    "' depends on axioms: [propext, Classical.choice, Quot.sound]") in log
    assert "sorryAx" not in log and log.count("Exit 0") == 2
    print("Thirteen theorem names matched the stored Lean transcript.")


if __name__ == "__main__":
    scales()
    covering()
    filters()
    density()
    transcript()
