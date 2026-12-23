# Exact probabilistic metric dimensions of rectangular grids

**Status:** candidate theorem, independently mathematically audited; no external peer review or Lean verification claimed.

Answers all three notions in Geneson–Lu–Worley Question 8.3, arXiv:2612.35538v1. Exact polynomial profiles of every resolving subset, not just inclusion-minimal sets. Standard and edge families coincide. Mixed resolution has an extra four-boundary requirement. Explicit square asymptotic means are 11/12 times the side length (standard/edge) and 25/12 times the side length (mixed); the entire scaled stopping-time distribution and all positive moments converge for any comparable rectangular aspect ratio.

The global cycle-minimization Conjecture 8.1 is not claimed solved. Earlier standard local geometry and minimal-set counts, and the source coupon conversion, are credited.

- [Paper](paper.pdf), [LaTeX](paper.tex)
- [Audit 1](audit-1.md), [Audit 2](audit-2.md), [Prior-art note](prior-art.md)
- Reproduce the exhaustive 70,480 subset checks (integer arithmetic, exact rational expectation outputs): `python3 check.py`.
- Check exact release payloads: `sha256sum -c SHA256SUMS`.
