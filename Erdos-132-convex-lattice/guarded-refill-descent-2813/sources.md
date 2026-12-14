# 2813: inputs, scope and replay

Checked 2026-12-14. This is a conditional implication for [Erdős–Pach #132](https://www.erdosproblems.com/132), not a proof of the required starting circles. It uses no seed theorem and makes no historical priority, external review or formal verification claim.

## Proof inputs

* K. Vesztergombi, [On large distances in planar sets](https://doi.org/10.1016/0012-365X(87)90027-6), Discrete Mathematics 67 (1987). For a modern restatement of the second-distance bound, see [Clemen–Dumitrescu–Liu, On multiplicities of interpoint distances, §2.2, p. 5](https://arxiv.org/pdf/2505.04283v5#page=5). Only the bound by three halves times the size is needed here.
* [2483](https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md), theorem SHA-256 `1ddc981051b8614adb231719d7aff2af8d8af3b57ff2d4545b42ec957ace14fd`: common center for circles above its strict population threshold, applied in the whole set.
* [2737](https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md), theorem SHA-256 `21f4905f13d462953c015e0edf4db2538c80ab174c13174e41b5fdd081857a50`: §1 fan facts, §2 geometry and separate-class losses, §3 successive-match lag estimate, §§6–7 real lags and unrounded angular estimates. We use its geometric and unrounded counting inputs, not the five-million conclusion.
* [2744](https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md), theorem SHA-256 `606d9f97ef6a6c3300c78510a5cbaeac5a1f4409e972692f1c428ea0291bf7fd`: arbitrary-order regular-polygon subset, threshold population squared at least 48 times the original size, no restriction on other sites.

* [2759, corrected version](https://github.com/blakestone-x/math/blob/ebd9041cd8ee87ba21b8c12493fcd2f0b5e3ad28/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md), theorem SHA-256 `b8480c21586b4cdccd542cdc405330764815e33da388b5d1318362c87c646b37`: §§1–3 fan marking, order and pool losses; §4 adjacent profiles and distinct tags, including the exact pre-rounding inequality (8); §§6–7 full-pool estimates and diagonal bound. Only geometric statements or unrounded formulas are inherited. All size-dependent inequalities are recalculated here.

* [2777](https://github.com/blakestone-x/math/blob/36e34fe1b504f738dfa0fadf10bc50247672688c/Erdos-132-convex-lattice/symmetric-two-list-terminal-2777/theorem.md), theorem SHA-256 `e9daacacee23a21e36501394da12c6bb7446b7cb6caabfe3ff830149737c676f`: §1 unrounded fan accounting, §§2–3 symmetric mixed lag comparison, §§5–6 real-lag and mixture reductions. The two-list argument there was used with disjoint radii. Here §2 separately justifies the overlap modifications. The result at 1.5 million is not used as an assumption at a lower population.

* [2792](https://github.com/blakestone-x/math/blob/f616b7193137ad5c47ffe1858df8cc49b26efaa3/Erdos-132-convex-lattice/refilled-pin-shells-terminal-2792/theorem.md), theorem SHA-256 `addb1efc57f98bf46f9cadc24ce3775c78ed17e4b11d829ca0881ef52005ba47`: §§1–2 refilled shell counts and ordinary lag test with repeated and exchanged radii; §§4–6 terminal steps and certificate methods. We adapt these proof sections, not the one-million-site conclusion or its numerical witnesses.

## Changes and checks

* The guarded standard pool deletes the radius-one anchors as well as the diameter mates when the center is a site. The additional unit-radius cost after the caps is at most the next-shell fraction, not its full pre-cap size. This removes the quadratic incidence correction on this branch and permits unequal weights. The late, unguarded standard test uses weight one and keeps the extra correction and refund.
* The mixed test now takes twelve shells, then seven. Coincident first radius tags between twin groups cannot be charged by the distinct-tag estimate. They are excluded from the ordinary transition count and charged separately, along with all exchanged and repeated tags, in (7).
* The five-shell test blends a population bound on the two exceptional groups with their fan-count refund. The diagonal estimate in the final mixture is the one in 2759. The torsion cap is used on the original sites at fixed radius, with no assumption that the other sites are on the same circle.
* All prefix fits, side gates, simplex covers and error bounds use the new minimum population throughout. The checker is a certificate for the scalar inequalities only.

## Reproduction

```sh
sha256sum -c 2813.sha256
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

Use Python 3 with assertions enabled; no third-party libraries or data. All checks are over integers or rational numbers. There are 19 initial domains, 67 tensor Bernstein leaves, 12 five-shell endpoint/vertex tests, and 15 angular simplex leaves. The checker consumes every tree in full. Numerical optimization of witnesses is not needed to reproduce the certificate.

The finite inequalities do not substitute for checking the order, incidence, multiplicity and overlap arguments in [theorem.md](theorem.md).
