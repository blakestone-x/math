# Exact absolute-height interference width: weighted chord and finite rank-one theorem

This Lean package formalizes mathematical content from Sections 2–3 of [the parent proof](https://github.com/blakestone-x/math/blob/3ce974382af64ba1373460b64de676c6ee292c6e/Mathematical-Physics/Wildfeuer-Interference-ExactAbsoluteHeightWidthAndRigidity-20261231/paper.md), Git blob 5b5cd4ddab098f054b8b27037a9b1a8a5aa360f6, SHA-256 8cd4f160612c72c146e587ee0a2ee4b2e730b1970563139e773f8016bca643e6. The paper credits C. F. Wildfeuer arXiv:2612.49108v1 for the source context and full-contrast bound.

* Chord.lean proves strict chord inequality using Cauchy's mean value theorem and the derivative of the slope, avoiding a singular square-root derivative at the origin.
* Disk.lean proves the actual complex weighted chord disk inclusion and strict interior, using the literal exponential K(u,v), for all |u|≤π, |v|≤1.
* Tradeoff.lean proves nested disks, literal weighted exponentials, exact scalar width inequality and crossing arithmetic.
* Finite.lean proves the exact bandwidth lower bound for arbitrary finite complex Fourier sums with sum of coefficient norms at most 1. No stationarity is necessary: any two bracketing crossings suffice.
* Attain.lean proves the actual finite rank-one probability theorem for arbitrary normalized complex vectors and arbitrary phase of their initial overlap, with generator diagonal entries in [−Δ/2,Δ/2], prescribed raw height P. The exact three-state pure model has normalized probe and accept vectors; for each 0<P≤1 and 0<β<1 it attains the same lower bound at its first fractional crossings and is a strict local maximum.

The strongest finite formal theorem is `finite_rank_one_width_phase_free` together with `exact_attaining_model` and `strict_local_peak`. The result is
`4/Δ * arccos(1−2√P(1−√β)/(1+√P)) ≤ s+t`,
with equality achieved for the literal three-component state/projection vectors using a=√P.

This package does not claim formalization of general effects, mixed states, infinite-dimensional spectral calculus, the full equality rigidity classification, asymptotic expansions or optical implementation.

## Reproduce

Lean 4.30.0-rc1, Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2, with required dependencies built.
```bash
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
The exact pinned Mathlib trigonometric derivative source (Git blob 6642d8173ff07b192351d0220dba69a0c7c4bac7) is built in a temporary overlay. Local sources are checked from recorded hashes and rebuilt from scratch; a separate fresh import reports the same declaration axioms.
