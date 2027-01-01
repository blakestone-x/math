"""Exact auxiliary audits for targets.tex and probability.tex. Standard library."""
from fractions import Fraction as Q
from pathlib import Path
import re


def verify(i, expected, label):
    if i != expected:
        raise ValueError(f"{label} produced {i} instead of {expected}")


def time_powers():
    # Oseen in 3D. Convolution input is a product of two L^p fields.
    # Use reciprocal output exponent qinv, with qinv = 0 for infinity.
    def loss(p, qinv):
        return Q(1, 2) + Q(3, 2)*(Q(2, p) - qinv)

    base = loss(4, Q(1, 4))
    moment = base - Q(1, 2)
    beta = Q(1, 32)
    verify((moment+Q(1, 4), base+2*beta), (Q(5, 8), Q(15, 16)), "localization")
    verify((loss(4, Q(1, 5)), loss(5, Q(1, 8)), loss(8, 0)),
           (Q(19, 20), Q(73, 80), Q(7, 8)), "interior iteration")
    verify(base + Q(1, 8) + beta > 1 and base < 1, True, "weighted convolution")
    verify(Q(3, 4)/(1-Q(1, 4)**2), Q(4, 5), "time tail")
    verify(16*Q(1, 4) > 3, True, "spatial Gaussian continuity")
    print("PASS  Interior kernel, weighted estimate, bootstrap and time budgets")


def scale_powers():
    # Entries are exponents of 2^k and L respectively in the density proof.
    evaluation = (Q(3, 2)-1, Q(3, 2))
    pointwise = tuple(2*x for x in evaluation)
    # The gradient trace costs L^5, divided by (2^k L)^2 on the high band.
    integrated = (-2, 5-2)
    fourth_root = tuple((x+y)/4 for x, y in zip(pointwise, integrated))
    verify(fourth_root, (Q(-1, 4), Q(3, 2)), "density summability")
    verify(-Q(1, 2)*fourth_root[1], -Q(3, 4), "smoothed force")
    verify(Q(1, 3)*fourth_root[1], Q(1, 2), "raw initial data")
    forcing_power = (3-Q(3, 2))/2
    time_kernel = 1-Q(3, 8)
    trial = Q(1, 8)+time_kernel
    verify(trial, forcing_power, "shift amplitude")
    verify(trial - (4-Q(3, 2))/2, -Q(1, 2), "projection error in s")
    verify(-Q(1, 3)*Q(3, 2), -Q(1, 2), "threshold dimension")
    verify(2*(Q(1, 8)+1) - 2*trial, Q(3, 4), "low cutoff penalty in s")
    verify(4-2*trial, Q(5, 2), "viscosity in logarithmic cost")
    verify(Q(1, 8)*Q(2, 3)-Q(1, 2), -Q(5, 12), "initial small ball")
    print("PASS  Density, projection and Gaussian exponents including viscosity")


def dependency_reports():
    root = Path(__file__).resolve().parent
    reports = (root/"addenda-lean-run.txt").read_text(encoding="utf-8")
    names = set()
    for file, namespace in (("Events.lean", "SteadyTargets"), ("Gaussian.lean", "ShiftBound")):
        source = (root/file).read_text(encoding="utf-8")
        if re.search(r"\b(sorry|admit|axiom)\b", source):
            raise ValueError(f"placeholder or new axiom in {file}")
        for n in re.findall(r"^#print axioms (\w+)", source, re.M):
            names.add(f"{namespace}.{n}")
    verify(len(names), 7, "declaration count")
    verify(reports.splitlines().count("Exit 0"), 2, "Lean exits")
    for n in names:
        line = f"'{n}' depends on axioms: [propext, Classical.choice, Quot.sound]"
        verify(line in reports.splitlines(), True, n)
    print("PASS  Seven dependency reports and two exits in the addenda transcript")


if __name__ == "__main__":
    time_powers()
    scale_powers()
    dependency_reports()
    print("Scope: arithmetic and transcript checks only. Replay Lean separately.")
