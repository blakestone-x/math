# 2759: scope, sources and reproducibility

Checked 2026-12-14. The [question of Erdős and Pach](https://www.erdosproblems.com/132) asks for two different positive distances of multiplicity at most the full set size. This proof is conditional on a supported-circle lower bound and covers the explicit threshold rows of [theorem.md](theorem.md) only. It uses neither a conjectural seed nor a full resolution. No priority, external peer review or formal verification is claimed.

## Proof inputs

* K. Vesztergombi, [On large distances in planar sets](https://doi.org/10.1016/0012-365X(87)90027-6), Discrete Mathematics 67 (1987). For a modern restatement of the second-distance bound, see [Clemen–Dumitrescu–Liu, On multiplicities of interpoint distances, §2.2, p. 5](https://arxiv.org/pdf/2505.04283v5#page=5). Only the bound by three halves times the size is needed here.
* [2483](https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md), theorem SHA-256 `1ddc981051b8614adb231719d7aff2af8d8af3b57ff2d4545b42ec957ace14fd`: common center for circles above its strict population threshold, applied in the whole set.
* [2737](https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md), theorem SHA-256 `21f4905f13d462953c015e0edf4db2538c80ab174c13174e41b5fdd081857a50`: §1 fan facts, §2 geometry and separate-class losses, §3 successive-match lag estimate, §§6–7 real lags and unrounded angular estimates. The proof above uses the elementary order and counting lemmas, **not** the five-million conclusion or its numerical estimates. In particular we spell out the altered deletion policy; a low unit degree is permissible for an anchor of the diameter class.
* [2744](https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md), theorem SHA-256 `606d9f97ef6a6c3300c78510a5cbaeac5a1f4409e972692f1c428ea0291bf7fd`: arbitrary-order regular-polygon subset, threshold population squared at least 48 times the original size, no restriction on other sites.
* For comparison, [2752](https://github.com/blakestone-x/math/blob/942dc8b7a88d8e7e6da3ccef5cfda04c6da6c70f/Erdos-132-convex-lattice/all-pairs-lag-seed-2752/theorem.md) gives lower bounds for supported circles using the *original* supported fraction, not the retained fraction. No conclusion of that note is an input to 2759.

The related asymptotic question is a different scope. See [Dwij Mehta's Lean project](https://github.com/dwijm12/erdos-132) on divergence of the number of rare distances and [the power-bound note at Solved Conjectures](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/). These are background, not proof dependencies; we do not claim an independent audit of those projects.

## Exact certificate

From this directory run:

```sh
sha256sum -c 2759.sha256
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

Use ordinary Python 3 with assertions enabled. No external packages, numerical root finder, files read by the script, or network calls are required. All certificate calculations use integers and rational numbers. Approximate searches for witnesses are unnecessary for replay. The script checks:

1. Center and torsion constants, all chain transitions and final cap intervals, including label-order cutoffs. Each subinterval has a depth followed by the five integer witness entries described in §5. A terminal zero in the plan array denotes the star, not a zero endpoint. The final key -1 covers the four intervals in §6.
2. The five-shell contradiction at the endpoints of the affine variable and every ordered-population vertex. Cube-root upper bounds are checked by cubing.
3. The eight ordered-simplex cells in §7 with separate positive parameters for each tag. All vertex comparisons are exact.

Two final controls, enumerating short cyclic words and checking a line coincidence, are not proof steps. For the latter, two rays with anchor vectors $a,2a$ and first-anchor radii one and two, paired with pin radii squared seven and thirteen respectively, give identical supporting lines. Their segment interiors overlap at first squared coordinate eight. This is an algebraic control on the image argument, not a claim that those data can be embedded as actual twins of a counterexample. The geometric, ordering, and coverage arguments are in the written proof, not inferred from the controls.
