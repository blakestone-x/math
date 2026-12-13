# Sharp area spread in stationary planar bubble clusters

[Read the paper](spread.pdf) · [LaTeX source](spread.tex) · [Bibliography](references.bib)

Consider finite planar bubble networks at equilibrium with positive bounded-face pressures, pressure zero on the exterior, and unit-tension films. Compare the largest and smallest **individual face areas**, in units normalized by the least bounded pressure. Exclude the four basic incidence types that can already have equal pressures and equal areas, and their disjoint repetitions of a single type.

- **Exactly equal pressures.** The least normalized area spread is $\pi/6-1/(4\sqrt3)$. The connected exceptions attaining it have precisely $4$ cells or $16+9a+11b+14c$ cells for nonnegative integers $a,b,c$. This includes every size from $52$ onward, but not $51$.
- **A sufficiently small positive contrast.** Impose $p_+/p_-\le1+\tau$. The exact minimum is the analytic function $\Phi(\tau)$ given in Section 19. For all sufficiently small positive $\tau$, the only connected optimizer has four cells: both triangular cells at maximum allowed pressure and both quadrangular cells at minimum pressure. All disconnected optimizers are disjoint congruent copies of that one.

This is an **area-range problem among stationary networks**, not perimeter minimization. No stability or connectedness is assumed. We prove existence of an absolute small-contrast interval but give no numerical endpoint. The paper does not continue the profile to a putative equal-area threshold.

## Proof map and arithmetic checks

- Pages 1–3 state the two theorems and compare them with existing work.
- Pages 4–12 reconstruct the [sharp common-pressure bound](https://github.com/blakestone-x/math/blob/bd74ea507336db40a5743bdae5e2de905aab68f1/Square-Partitions/sharp-common-pressure-area-spread-1904/theorem.md), the [complete list of equality sizes](https://github.com/blakestone-x/math/blob/c0f31117b843b8712a27104f57349cc9836e8644/Square-Partitions/sharp-common-pressure-equality-sizes-1914/theorem.md) and the [embedded construction](https://github.com/blakestone-x/math/blob/c0f31117b843b8712a27104f57349cc9836e8644/Square-Partitions/sharp-common-pressure-equality-sizes-1914/construction.md). In particular the projected steps on the initial path and its axial extension are different.
- Pages 13–18 give the [structural argument](https://github.com/blakestone-x/math/blob/514fcb9b7461225c8e308d8d4b598d1c450da8ce/Square-Partitions/sharp-small-pressure-contrast-profile-1916/structure.md) for near-threshold configurations, using the [geometric compactness lemmas](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/geometry.md).
- Pages 19–23 derive the [exact small-contrast profile](https://github.com/blakestone-x/math/blob/514fcb9b7461225c8e308d8d4b598d1c450da8ce/Square-Partitions/sharp-small-pressure-contrast-profile-1916/theorem.md) and [strict first-order comparison](https://github.com/blakestone-x/math/blob/514fcb9b7461225c8e308d8d4b598d1c450da8ce/Square-Partitions/sharp-small-pressure-contrast-profile-1916/slopes.md). Page 24 records dependencies and references.

For independent reproduction with the Python standard library, download each linked checker and its corresponding reference output in a separate directory. Run Python with assertions enabled:

- [Placement verifier](https://github.com/blakestone-x/math/blob/c0f31117b843b8712a27104f57349cc9836e8644/Square-Partitions/sharp-common-pressure-equality-sizes-1914/verify.py) and [output](https://github.com/blakestone-x/math/blob/c0f31117b843b8712a27104f57349cc9836e8644/Square-Partitions/sharp-common-pressure-equality-sizes-1914/replay.txt): `python3 -IB verify.py | cmp - replay.txt`.
- [Profile verifier](https://github.com/blakestone-x/math/blob/514fcb9b7461225c8e308d8d4b598d1c450da8ce/Square-Partitions/sharp-small-pressure-contrast-profile-1916/check.py) and [output](https://github.com/blakestone-x/math/blob/514fcb9b7461225c8e308d8d4b598d1c450da8ce/Square-Partitions/sharp-small-pressure-contrast-profile-1916/replay.txt): `python3 -IB check.py | cmp - replay.txt`.

**Status.** AI-assisted research draft for mathematical review. Internal checks are not external peer review or formal proof verification. No claim of historical priority.

## Build

Use TeX Live with pdfLaTeX, BibTeX, Palatino/Pazo and Courier fonts, and TikZ. The seven figures are vector drawings in the source. In a clean directory containing the two source files:

```sh
export TZ=UTC SOURCE_DATE_EPOCH=1797120000 FORCE_SOURCE_DATE=1
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape spread.tex
bibtex spread
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape spread.tex
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape spread.tex
```

This PDF used pdfTeX 1.40.26. Fonts and package versions can affect line breaks and binary hashes.

