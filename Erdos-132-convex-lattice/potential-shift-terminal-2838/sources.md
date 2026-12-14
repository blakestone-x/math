# 2838: inputs, scope and replay

Checked 2026-12-14. This is a conditional implication for [Erdős–Pach #132](https://www.erdosproblems.com/132), not a proof of the required starting circles. It uses no seed theorem and makes no historical priority, external review or formal verification claim.

## Proof inputs

* K. Vesztergombi, [On large distances in planar sets](https://doi.org/10.1016/0012-365X(87)90027-6), Discrete Mathematics 67 (1987). For a modern restatement of the second-distance bound, see [Clemen–Dumitrescu–Liu, On multiplicities of interpoint distances, §2.2, p. 5](https://arxiv.org/pdf/2505.04283v5#page=5). Only the bound by three halves times the size is needed here.
* [2483](https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md), theorem SHA-256 `1ddc981051b8614adb231719d7aff2af8d8af3b57ff2d4545b42ec957ace14fd`: common center for circles above its strict population threshold, applied in the whole set.
* [2737](https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md), theorem SHA-256 `21f4905f13d462953c015e0edf4db2538c80ab174c13174e41b5fdd081857a50`: §1 fan facts, §2 geometry and separate-class losses, §3 successive-match lag estimate, §7 unrounded angular estimates. We use its geometric and unrounded counting inputs, not the five-million conclusion.
* [2744](https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md), theorem SHA-256 `606d9f97ef6a6c3300c78510a5cbaeac5a1f4409e972692f1c428ea0291bf7fd`: arbitrary-order regular-polygon subset, threshold population squared at least 48 times the original size, no restriction on other sites.

* [2759, corrected version](https://github.com/blakestone-x/math/blob/ebd9041cd8ee87ba21b8c12493fcd2f0b5e3ad28/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md), theorem SHA-256 `b8480c21586b4cdccd542cdc405330764815e33da388b5d1318362c87c646b37`: §§1–3 fan marking, order and pool losses; §4 adjacent profiles and distinct tags, including the exact pre-rounding inequality (8); §§6–7 full-pool estimates and mixture method. Only geometric statements or unrounded formulas are inherited. All size-dependent inequalities are recalculated here.

* [2777](https://github.com/blakestone-x/math/blob/36e34fe1b504f738dfa0fadf10bc50247672688c/Erdos-132-convex-lattice/symmetric-two-list-terminal-2777/theorem.md), theorem SHA-256 `e9daacacee23a21e36501394da12c6bb7446b7cb6caabfe3ff830149737c676f`: §1 unrounded fan accounting, §§2–3 symmetric mixed lag comparison, §§5–6 real-lag and mixture reductions. The two-list argument there was used with disjoint radii. Here §2 uses an all-matches version with a potential. The result at 1.5 million is not used as an assumption at a lower population.

* [2792](https://github.com/blakestone-x/math/blob/f616b7193137ad5c47ffe1858df8cc49b26efaa3/Erdos-132-convex-lattice/refilled-pin-shells-terminal-2792/theorem.md), theorem SHA-256 `addb1efc57f98bf46f9cadc24ce3775c78ed17e4b11d829ca0881ef52005ba47`: §§1–2 refilled shell counts and ordinary lag test with repeated and exchanged radii; §§4–6 terminal steps and certificate methods. We adapt these proof sections, not the one-million-site conclusion or its numerical witnesses.

* [2790](https://github.com/blakestone-x/math/blob/26b762606e5462cfc5bf2e42218831f236ac7585/Erdos-132-convex-lattice/ordered-fiber-angular-energy-2790/theorem.md), theorem SHA-256 `7ba46b5fb6d4e56cae7bf597719dd46e891980288282539a536716c5e9c2ee39`: (1) for signed angular differences under an input fiber cap; we then combine opposite signs with a factor of at most two for distances.

* [2813](https://github.com/blakestone-x/math/blob/1759928b98eea577ce527f269adc41fc3ae93121/Erdos-132-convex-lattice/guarded-refill-descent-2813/theorem.md), theorem SHA-256 `540cf93b7aeee72b860d74a88407f5bc42bc2cf45329c66323d9f0ff6bf7830e`: §1 pool, guards and refunds; §§2–6 prior lag, five-shell and mixture methods. Its size-specific conclusion is not used. The 2838 proof restates the pool argument with revised constants and replaces the lag inequality and scalar checks.

## Changes and checks

* The certificate uses tensor degree (4,3). In particular the refill charge −Qz can have a cubic in the cap multiplier. A lower-degree interpolation would not certify the full polynomial. The checker reconstructs all 20 coefficients per leaf and also tests each tensor at a separate rational point.

* The two-list order uses the entire original diameter and unit fan data. A marked-site deletion or shell cap can destroy, but cannot manufacture, a twin. The low-twin parameter is measured before extra restrictions or per-pin deletions.
* The matching now includes all usable equal-length pairs. In a coincident internal transition, distinct tags require distinct pin radii and give the potential cancellation; exchanged tags on one comparison necessarily mean exchanged tags on the other. Potential increases are charged only on interblock transitions, where the first uncontracted slot beyond the starting twin is 3/2 from its midpoint in a fixed direction.
* The repeated-tag discount is used both in prefix tests and in the full five-shell test. The latter uses two fixed lag values and a truncated ordered simplex. The mixture employs variable coefficients on each simplex, not a single uniform rule in the populations.
* The checker handles the scalar inequalities; the tests do not substitute for the geometric proofs. No seed theorem is imported. The threshold table uses the original denominator throughout.

**Algebraic control for the exceptional lines.** This tests the squared-distance image argument only, not realizability as a counterexample. From the origin take anchors $(2,0),(4,0)$ on one side, $(1,0),(2,0)$ on the other, in the indicated orders. The two pin radii are $\sqrt7,1$. The slope in (7) is two and $7-1=2(4-1)$, even though the first tags differ. At pins $(9/4,\sqrt{31}/4)$ and $(0,1)$ the two squared profiles both read $(2,5)$. This is precisely the kind of line coincidence not excluded by unequal tags alone.

## Reproduction

```sh
sha256sum -c 2838.sha256
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

Use Python 3 with assertions enabled; no third-party libraries, optimization, floating point or external data. There are 31 initial scalar domains, 122 tensor Bernstein leaves (2,440 coefficients), 40 five-shell tests and 32 angular simplex leaves. Every tree is consumed in full. The minimum Bernstein coefficient exceeds one millionth and the five-shell margin exceeds .003. See [theorem.md](theorem.md) for the proof and [replay.txt](replay.txt) for the exact output.
