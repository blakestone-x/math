# 2727: dependencies, limits and reproduction

Checked 2026-12-14. This is a conditional implication for [Erdős problem 132](https://www.erdosproblems.com/132), not a proof that every counterexample of the indicated size has the required circle. It makes no priority claim. It concerns the full-set unordered-pair multiplicities even when samples are restricted to just a few circles.

## Inputs

- K. Vesztergombi, [*On large distances in planar sets*](https://doi.org/10.1016/0012-365X(87)90027-6), Discrete Mathematics 67 (1987), 191–198. We use the bound of three halves times the site count on the multiplicity of the second largest distance. See also [Clemen–Dumitrescu–Liu, §2.2, page 5](https://arxiv.org/pdf/2505.04283v5#page=5). When a restricted subset has unit distance as its diameter, the elementary diameter bound suffices.
- [2483](https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md) (theorem SHA-256 `1ddc981051b8614adb231719d7aff2af8d8af3b57ff2d4545b42ec957ace14fd`): only the common-center assertion for circles containing more than $2+(162L^2)^{1/3}$ sites of the whole set with $L$ distinct positive lengths. We do not assume that a shell with $.0113n$ supported sites meets that threshold.
- [2690](https://github.com/blakestone-x/math/blob/bc48af137f4dd53a3a5c35feadc1f82ce986c8f3/Erdos-132-convex-lattice/sparse-regular-polygon-2690/theorem.md) (theorem SHA-256 `d09c4169455f04d3596f0a7dd89103d5a88a0e1b98f2b40ba8cbc9f883cc4944`): the arbitrary-order criterion $u^2\ge352n$, applied to a regular polygon containing a single torsion coset of one shell among its vertices. Cosets on distinct shells are not combined.

## Method and comparison

- [2255](https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) (theorem SHA-256 `bc4baf428d5705f45a1ec4b6d8b673f678ad67ee1925b51f0c49f3bd080bc191`): §2 gives the diameter crossing, fan and intermediate-leaf facts. The proof here includes those steps and also accounts for unit incidences lost in deleting assigned groups of anchors.
- [2710](https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md) (theorem SHA-256 `9f58dd9f854eedd8856a08178756fca9e91073408cd1a17bd0e7e298fa9b257b`): §§1, 3, 5 supply the monotone-list geometry and successive-match method; the counting details needed here are given in the proof. The unconditional theorem there is for $n\ge10^8$. We do not invoke its initial-circle result at $10^7$ or assume any extension of it. We use a single trimmed pool, grouped lag choices, a full six-shell test retaining exchanged radii, and a mixed angular energy estimate. The [two-shell population profile](https://github.com/blakestone-x/math/blob/720a36a67d3ce0215166eb481c08eb6f23cd7aea/Erdos-132-convex-lattice/two-shell-population-profile-2704/theorem.md) for sets contained in two concentric shells, with optional center, is not an input here.

## Reproduce

Use Python 3.10 or later with the standard library, assertions enabled. In this directory:

```
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

The script uses exact rationals, integers and cubing of positive quantities to check the displayed constants. It checks coverage and the 22 endpoint tests for the growth table, an optional 18-endpoint control for the larger required shell .012, the 16 small-next-shell endpoints, the six-shell reduction and the 14 simplex vertices from the last table. The reported minima are rounded down in billionths. Its finite checks of tent sums and 51,173 ordered mixed-energy instances in small product groups, including unequal sizes, are diagnostics only. They do not replace the proofs of the geometric or additive statements.
