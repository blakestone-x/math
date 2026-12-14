# Scope, context and diagnostics

## Inputs

The [finite proof](theorem.md) is self-contained. These repository links pin the theorem files at commit `d0db0da429a5600a1a7873c27151e0fae09bff1e`.

* [2573: rank score profile](https://github.com/blakestone-x/math/blob/d0db0da429a5600a1a7873c27151e0fae09bff1e/OEIS/A371823-rank-score-profile-2573/theorem.md)

  SHA-256: `ab1775006636692df3dc6cd881426ec1c940a60c3852c0074948262eba4c2a9d`.

  Section 1, greedy consequence (3), is the input for the actual-row corollary only. The row sequence and prefix-rank cost refer to the chosen linear word. The complementary weighted sum uses the logarithmic factors as stated there.

* [2592: cubic slot estimate](https://github.com/blakestone-x/math/blob/d0db0da429a5600a1a7873c27151e0fae09bff1e/OEIS/A371823-cubic-slot-pivot-bound-2592/theorem.md)

  SHA-256: `107c8e0485aad8409e5115fe6125f13c683dfab05ae265137d1d1d67374ee488`.

  Context for slot injectivity, small diameters and the distinction between an occupancy-weighted estimate and an unweighted regime. No occupancy hypothesis is needed for a separated tile.

* [2600: sparse comparisons](https://github.com/blakestone-x/math/blob/d0db0da429a5600a1a7873c27151e0fae09bff1e/OEIS/A371823-sparse-comparison-pivots-2600/theorem.md)

  SHA-256: `cfea226cd3a0b6df9c2c4bf5527133e339e0cb3719a75b4ee260525b6738394c`.

  Context for transfer between the two orders and deterministic test menus. The present criterion neither assumes a sparse neighborhood nor permits throwing away tests chosen after a mask has been observed.

## Related arguments

The literature check on 2026-12-14 included the following sources. The proof uses no black-box sampling or constraint-satisfaction theorem.

* David R. Karger, [Random Sampling and Greedy Sparsification for Matroid Optimization Problems](https://people.csail.mit.edu/karger/Papers/matroid.pdf). Basis packing and random sampling are established tools. Here the sampled objects are whole groups of rows associated to disjoint host tiles. Their spans can decline from one round to the next. Section 2 gives the short conditional rank calculation for this setting.
* Joshua Brakensiek, Venkatesan Guruswami, Bart M. P. Jansen, Victor Lagerkvist and Magnus Wahlström, [The Richness of CSP Non-redundancy, Theorem 4.7 and proof](https://arxiv.org/pdf/2507.07942v3#page=26). In the binary constraint setting, the distinction between disconnected vertices and a finite alternating path already figures in conditional non-redundancy. Here each tile has its own finite graph derived from an order-preserving transport test. The component condition yields linear equations in band-state indicators, not a proof that the missing edges inside a component may be treated the same way.

The contribution being tested here is the combination of the tile transport relation, simultaneous implication of unextracted equations for all comparisons of good witnesses, and localization to charged active bands in this permutation problem. These references are not a claim of novelty, external review or closure of the conjecture.

## Exact finite diagnostics

Use Python 3.10 or later, with assertions enabled. No external packages are needed.

```bash
python3 -IB verify.py
```

Compare with [replay.txt](replay.txt). These are stress tests of ingredients of the argument. The tiny models deliberately use shorter bands, fewer extraction rounds and smaller diameters than in the asymptotic theorem; they are not numerics at its very large sufficient thresholds.

* The rounding test includes negative half-integers. State offsets, graph tests, binary elimination and the conditional expectation comparisons use exact integers.
* The three sampling models use all 512 masks of a nine-site host. Each output gives the host length, reciprocal minimum activation probability, remaining span dimensions, counts of tiles taken in each round followed by the remainder, numbers of conditioning histories at successive rounds, mask counts passing and failing the final span test, and the count of checked separated incidences with just one nonzero assigned endpoint. Each conditioning history is checked, not just the average across all masks. The active-band restriction on independent representatives is checked on every band subset. The first two models also enumerate all state assignments for the masks passing the span test; the third omits this enumeration.
* On the identity of length two with unit blocks and resolution one, the state pair (2,−1) at the first tile has a three-edge path but no direct edge. On the zero-based permutation (1,0,2) with block size and resolution two, state (2,2) at the first tile allows singleton destinations but not a joint two-site injection. Neither example is claimed to be a large-diameter witness pair.
* The crossing-star model has one band joined to 40 others by equality relations on five states. Its first extraction takes all 40 groups despite a possible assignment with just the center active. It illustrates why a count only of representatives supported inside the active bands cannot handle the boundary. It is a model of equations, not a permutation construction.
* The fiber test enumerates all permutations on two through five sites and all their masks. It checks collision-free pivot slots across sites. For every ordered witness pair it computes the exact signed increments and separately flags pairs where the toy scale is too fine for the actual displacements. On pairs passing that displacement check, activation has to give a direct edge. It also tracks indirect and disconnected state pairs, verifying that under the sampled span condition every disconnected pair is charged. The flagged pairs are not included in these implications.
