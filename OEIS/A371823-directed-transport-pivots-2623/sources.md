# Scope, antecedents and exact diagnostics

## Mathematical inputs

The finite argument in [theorem.md](theorem.md) is self-contained. The following links are pinned at repository commit `d07f63b0a7256cf1cd27b1017f08220943ad2d96`.

* [2573: rank score profile](https://github.com/blakestone-x/math/blob/d07f63b0a7256cf1cd27b1017f08220943ad2d96/OEIS/A371823-rank-score-profile-2573/theorem.md)

  SHA-256: `ab1775006636692df3dc6cd881426ec1c940a60c3852c0074948262eba4c2a9d`.

  The application only uses §1, greedy consequence (3), on the same actual linear rows and with the same normalization. The simultaneous ranges come from summing the finite estimates, not from assuming a rate on all rows.

* [2617: sampled transport constraints](https://github.com/blakestone-x/math/blob/d07f63b0a7256cf1cd27b1017f08220943ad2d96/OEIS/A371823-sampled-transport-pivots-2617/theorem.md)

  SHA-256: `a99e8978c2b27be8fa85ac3b4ff642aaf9a4569d195456b893b788e2e8453055`.

  This provides the tiles, bands, displacement argument and original undirected separation regime. Here two independently chosen tests give a directed graph. The two signs can also agree. The earlier graph is recovered for separation purposes by using a single larger subset in both directions, as explained in §1. Comparison is between regimes, not a claim of a strict improvement for every parameter or host.

## Prior methods

Literature check: 2026-12-14.

* Sanjeev Khanna, Aaron (Louie) Putterman and Madhu Sudan, [Code Sparsification and its Applications, §§2.2–2.3, especially Theorem 2.1](https://arxiv.org/pdf/2311.00788v1#page=8). Their Karger-style low-weight codeword counting method is an antecedent to §2. Here the rows are rational, only the outputs considered need a bounded integer alphabet, and the support units are **whole groups** of possibly many rows. The contracted dimension can fall by more than one per step. We include the needed argument rather than assuming the scalar statement covers these changes.
* David R. Karger, [Random Sampling and Greedy Sparsification for Matroid Optimization Problems](https://people.csail.mit.edu/karger/Papers/matroid.pdf), for background on sampling and rank.
* Joshua Brakensiek, Venkatesan Guruswami, Bart M. P. Jansen, Victor Lagerkvist and Magnus Wahlström, [The Richness of CSP Non-redundancy, Theorem 4.7 and proof](https://arxiv.org/pdf/2507.07942v3#page=26), for the distinction between disconnected states and alternating paths in the binary constraint setting.

The application here uses signed topological measurements to route each failure to one of two masks. Counting possible measurement words rather than all subset choices keeps the probability estimate at the scale of the number of tiles. This is not a claim to have originated code contraction or the use of component tests, or a priority or external-review claim. Mutual reachability need not certify the desired direct transport. No unrestricted pivot estimate or resolution of the original deletion question follows.

## Reproduction

Use Python 3.10 or later with assertions enabled. No external packages are required.

```bash
python3 -IB verify.py
```

Compare stdout with [replay.txt](replay.txt). The small stress models deliberately use toy scales and parameters. Their checks supplement the proof; they do not run at its large sufficient thresholds.

* **Core.** A synthetic signed system has 13 tiles with two measurements per tile and dependencies across tiles. The maximum objective selects 12 tiles of total rank six. The code checks the objective, outside rank bound, all 4,096 subsets of the core and the projected nonzero counts. The 224 nonzero words made from the binary test inputs have tile weights 4, 8 and 12. The program enumerates the possible contraction outcomes and checks the exact survival lower product and residual alphabet count. Contractions can drop two dimensions. A weight-four support survives with probability 2/3 in the displayed example. The count 384 is of tile incidences with opposite nonzero row signs, **not** additional support.
* **Routing.** The eight-site permutation in the source has four tiles, each with two sites and 64 ordered test pairs, including overlapping subsets. All 625 state assignments give 81 distinct output words. For each of the 80 nonzero words the program checks the sign-determined designations and the exact failure probability over all 256 fair masks. It also checks the one-band list implication on all masks and local active-band choices.
* **Direction.** The program tests a connected relation whose signed graph splits, a relation where reversing arcs rejoins components, a host example with an indirect three-edge path, and half-integer rounding. The first two relations are abstract graph models. A reversed matching uses the negative of the original rounded state, not a new independent rounding.
* **Fibers.** Every permutation of two through five sites and every mask is included. Of 16,052 ordered comparison pairs, 5,246 do not meet the toy displacement test in both directions, so no transport implication is applied to them. On the rest the program tests the routing of every nonzero measurement to the correct omitted subset. The counters `first` and `second` are row incidences; `separated`, `new_only` and `strict` count comparison-tile incidences. The last two require, respectively, connectivity in the old forward-only graph and connectivity in both uniform-sign graphs built by intersecting all the relevant one-direction tests. These counts illustrate distinctions between local tests at toy scales, not lower bounds for the asymptotic theorem. Where the whole tile fits the subset budget, every original separation is also checked to be retained.
