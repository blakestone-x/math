# A stable free planar bubble cluster with negative pressure

![Two staggered rings of bubbles surround a negative-pressure chamber](figure.svg)

[Theorem and proof](theorem.md) · [Python integer checker](verify.py) · [Exact replay](replay.txt) · [Independent audit](independent-audit.md) · [Cold replay and review](root-audit.md)

This explicit 17-bubble cluster has a central chamber of pressure −1/5, with the unbounded exterior normalized to zero. All faces are connected, and there are no walls or pins. At fixed areas the full second variation is strictly positive after removing the usual rigid motions, contradicting [Wichiramala’s Conjecture 7.4](https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=98). The exact checker uses outward-rounded rational intervals and integer elimination. It tests all compatible area-preserving modes, not just rotationally symmetric perturbations.

Run `python3 -IB verify.py` without optimization flags. The figure illustrates the configuration; it is not used by the proof. This is a result about constrained second variation, not global minimum or historical priority. The reviews are internal, not outside peer review or formal verification.

**Earlier numerical evidence.** [Fortes, Vaz, Cox and Teixeira (2007), introduction and §3.1](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf#page=3) report Surface Evolver Hessian calculations for free multi-shell flowers that remain stable after the central pressure becomes negative, including a two-shell example attributed to Ken Brakke. The phenomenon predates this packet. The result here is a separate explicit 17-bubble configuration with an exact proof for the full area-constrained second variation, not the first observation of the phenomenon.
