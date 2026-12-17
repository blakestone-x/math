# A stable free planar bubble cluster with negative pressure

![Two staggered rings of bubbles surround a negative-pressure chamber](figure.svg)

[Theorem and proof](theorem.md) · [Python integer checker](verify.py) · [Exact replay](replay.txt) · [Independent audit](independent-audit.md) · [Cold replay and review](root-audit.md)

This explicit 17-bubble cluster has a central chamber of pressure −1/5, with the unbounded exterior normalized to zero. All faces are connected, and there are no walls or pins. At fixed areas the full second variation is strictly positive after removing the usual rigid motions, contradicting [Wichiramala’s Conjecture 7.4](https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=98). The exact checker uses outward-rounded rational intervals and integer elimination. It tests all compatible area-preserving modes, not just rotationally symmetric perturbations.

Run `python3 -IB verify.py` without optimization flags. The figure illustrates the configuration; it is not used by the proof. This is a result about constrained second variation, not global minimum or historical priority. The reviews are internal, not outside peer review or formal verification.
