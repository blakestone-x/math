# Dependencies, stress tests and reproduction

## Scope and sources

The finite bound is proved in [theorem.md](theorem.md). It does not assume any preceding asymptotic statement. The fixed common baseline for the large-square selection test matters; the comparison witnesses and radii are allowed to vary. No result here asserts that every pivot satisfies one of the stated criteria. This is not a priority or external-review claim.

These links use commit `0cb944c3065cf89875358c0bc211a51baa0b023d` of the math repository. Hashes refer to the exact theorem files.

* [2567: multiscale pivot geometry](https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/OEIS/A371823-multiscale-pivot-geometry-2567/theorem.md)

SHA-256: `a5e14a04e89a7820051bc0420f394201495f5a933d9f0b3ce3cdf4f92f154f70`.

The proof reuses the idea of testing membership on deterministic sets and charging coarse value ranks to position ranks. Both transfer inequalities are included. The packing-number drop selects a scale with enough short adjacencies to pay for its own charge.

* [2592: cubic slot estimate](https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/OEIS/A371823-cubic-slot-pivot-bound-2592/theorem.md)

SHA-256: `107c8e0485aad8409e5115fe6125f13c683dfab05ae265137d1d1d67374ee488`.

This provides the context of the cubic weighting and empty-neighborhood case. The only use as an input is the optional removal of the high-occupancy regime in the actual-row discussion. The new unweighted estimate (1) does not require the cubic bound.

* [2573: rank score profile](https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/OEIS/A371823-rank-score-profile-2573/theorem.md)

SHA-256: `ab1775006636692df3dc6cd881426ec1c940a60c3852c0074948262eba4c2a9d`.

The actual-row application imports §1, greedy consequence (3), with the same $W_x$ and $L$. The set $H$ in that consequence is also the one in the corollary of 2592. Its exceptional set is controlled in the stated weighted sense.

## Why common strip width matters

A toy example obstructs combining variable comparison radii **and** variable strip widths by the smallest-radius argument alone. Use zero-based site coordinates on the host $(0,1,3,2)$ and eligibility $|K_h|\le3$. Take radii $(2,1,2,2)$ and widths $(4,1,4,16)$. At radius one all sites are eligible; at radius two only sites 0, 2 and 3 are eligible. Every center is eligible at its chosen radius and has fewer than four eligible sites in its own strip. Yet all four charge the same coordinate 1 even at one quarter width. This is a census model, not an example of the theorem's large numerical parameters. The proof fixes the packing scale in §4, and in §5 first fixes a dyadic rank scale for the narrow census before testing a union of menus.

## Finite diagnostics

Use Python 3.10 or newer, with assertions enabled. From this directory run:

```
python3 -IB verify.py
```

Compare standard output to [replay.txt](replay.txt). The program uses the standard library and integer arithmetic only.

* `fibers` enumerates all host permutations of lengths 2 through 6 and every mask. It checks matched counts, cross-site slot uniqueness, preceding-gap ambiguity, elementary costs, and short-range transfer on windows meeting the coverage condition at test scale $L=1$. On actual pivot families it checks nearby slot capacity at radius one and the possible selected ranks for each comparison witness at its least sufficient displacement radius.
* `packing` checks every subset of a 14-point rank interval with at least four ranks. Its scaled thresholds are $4b,2b$ in place of $4096B,256B$. It checks the drop criterion, short adjacencies, a deletion bound and the gap potential after alternating perturbations and insertion of intermediate points. Some rank sets require moving beyond the first scale.
* `census` tests variable matching radii in the common-width argument for all hosts through size six at scaled parameters. It also reproduces the four-site warning above.
* `covering` exercises the decreasing-radius rule over every radius vector from zero through $m-1$ on all permutations of sizes two through five. An additional four-quadrant model attains multiplicity four.
* `arithmetic` checks a weaker one-sided binomial tail bound through size 400, and integer inequalities for list entropy, exceptional types and threshold arithmetic at $m=2^e$ for $1\le e\le500$.

The scaled models check proof mechanisms and guards, not the asymptotic conclusion by enumeration. The full deterministic menu and union bound are analytic.
