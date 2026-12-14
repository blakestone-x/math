# 2777: dependencies, scope and exact replay

Checked 2026-12-14. This is a conditional terminal for [Erdős–Pach #132](https://www.erdosproblems.com/132); it contains no lower-bound argument for the starting circle. It neither relies on nor proves any seed threshold. All counts use the full original population. No claim of priority, external review or formal certification is made.

## Proof inputs

* K. Vesztergombi, [On large distances in planar sets](https://doi.org/10.1016/0012-365X(87)90027-6), Discrete Mathematics 67 (1987). For a modern restatement of the second-distance bound, see [Clemen–Dumitrescu–Liu, On multiplicities of interpoint distances, §2.2, p. 5](https://arxiv.org/pdf/2505.04283v5#page=5). Only the bound by three halves times the size is needed here.
* [2483](https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md), theorem SHA-256 `1ddc981051b8614adb231719d7aff2af8d8af3b57ff2d4545b42ec957ace14fd`: common center for circles above its strict population threshold, applied in the whole set.
* [2737](https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md), theorem SHA-256 `21f4905f13d462953c015e0edf4db2538c80ab174c13174e41b5fdd081857a50`: §1 fan facts, §2 geometry and separate-class losses, §3 successive-match lag estimate, §§6–7 real lags and unrounded angular estimates. The proof above uses the elementary order and counting lemmas, **not** the five-million conclusion or its numerical estimates. In particular we spell out the altered deletion policy; a low unit degree is permissible for an anchor of the diameter class.
* [2744](https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md), theorem SHA-256 `606d9f97ef6a6c3300c78510a5cbaeac5a1f4409e972692f1c428ea0291bf7fd`: arbitrary-order regular-polygon subset, threshold population squared at least 48 times the original size, no restriction on other sites.

* [2759, corrected version](https://github.com/blakestone-x/math/blob/ebd9041cd8ee87ba21b8c12493fcd2f0b5e3ad28/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md), theorem SHA-256 `b8480c21586b4cdccd542cdc405330764815e33da388b5d1318362c87c646b37`: §§1–3 fan marking, order and pool losses; §4 adjacent profiles and distinct tags, including the exact pre-rounding inequality (8); §§6–7 full-pool estimates and diagonal bound. Only geometric statements or unrounded formulas are inherited. All size-dependent inequalities and the two-sided mixed comparison at different pin radii are justified here. No conclusion at two million is used at a smaller size.

## Distinguishing the new transition estimate

The projection of a monotone matching can skip arbitrarily many anchor blocks. A chord between two arbitrary vertices is not necessarily a side and may pass through the center. The thinning in §2 is performed for one list pair at a time, on consecutive entries of that matching. It keeps only disjoint block pairs with mutual end protection throughout the retained endpoints. Only *then* are they consecutive sides of the restricted convex polygon. This is separate from the ordinary adjacent-slot profile estimate.

Nor can all collinear twin pairs be charged by finite intersection. For example, ordered anchor vectors of the form a,2a, with first-anchor radii 1 and 2 on the two sides and pin radii squared 7 and 13 respectively, give coincident supporting lines with overlapping segment interiors near first squared coordinate 8. This is a control for the image calculation, not an assertion that these are actual twins in a counterexample. That is why distinct-tag estimates are needed in addition to the ordinary finite-intersection count.

## Reproduction

From this directory run:

```sh
sha256sum -c 2777.sha256
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

Ordinary Python 3, assertions enabled; no third-party libraries, network or external inputs. All arithmetic in the verifier uses integers or rational numbers.

1. The checker tests the common-center, low-density, small-deletion and torsion constants. It reconstructs each affine upper envelope for the next population, splits at its possible switches and consumes the ordered dyadic witnesses. A zero final entry encodes the terminal star. Positive keys are lower endpoints in thousandths for mixed anchors; nonpositive keys in the chain table are standard estimates.
2. It tests 367 prefix subintervals, including 49 profile applications. Key −3 gives 14 additional small-tail pieces, for 381 intervals altogether. In each case the five exact Bernstein coefficients are checked over the entire relevant twin fraction, including its endpoints. A witness has depth followed by the seven integers in §4. Numerical search for candidate witnesses is not part of the replay.
3. It checks twelve five-shell endpoint/vertex inequalities by integer cubing and the radial-tag mixture tests on 46 simplex cells. The small populations used in the simplex bounds are numerical relaxations, not newly chosen subsets of sites.

The checker validates the finite numerical implications; it cannot replace verification of the geometric and combinatorial reductions in [theorem.md](theorem.md).
