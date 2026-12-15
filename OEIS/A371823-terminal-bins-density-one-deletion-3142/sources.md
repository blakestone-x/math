# Inputs and finite diagnostics

## Search and scope (checked 2026-12-15 UTC)

Thomas Scheuerle's [A371822](https://oeis.org/A371822) chooses a maximizing word by maximum insertion and optional cyclic shift. Its displayed row three, 312, differs from the ordinary tuple-lex minimum 132 obtained from 12. Both maximize, as the diagnostic checks directly. [A371823](https://oeis.org/A371823) asks for all two-deletion patterns to be distinct at **every** order above six. The theorem does not change that all-row status. It allows arbitrary maximizing ties from every fixed finite seed.

The conversion to deletion counts uses [Bevan, Homberger and Tenner, *Prolific permutations and permuted packings: downsets containing many large patterns*, Theorem 2.25, arXiv:1608.06931v3](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25). In particular, the relevant distance here is **linear in both coordinates**, not the auxiliary circular metric. [Albert, Coleman, Flynn and Leader](https://arxiv.org/abs/math/0609771) study the unrestricted maximum, not these forced greedy histories.

A targeted public check of both OEIS numbers, Scheuerle's wording, greedy maximum insertion, prolific permutations and maximal pattern counts found no independent all-row resolution. The [Left to Solve listing](https://lefttosolve.com/p/oeis-a371823) still displayed an open target. This search cannot establish originality or exclude unpublished work.

## Literal dependencies and context

* **Inputs:** 1346 and 1350 give bounded score variation and positive limiting density. The uniformity for fixed seeds, row-local comparison, one-bit discarded fraction and bounded-threshold estimate are used as in 2361 §§1–3. The terminal arc estimate from 2361 §4 is also proved in the text.
* **Method:** 2573 §§4–5 supplies the guard and sampled-omission method underlying §§3–4 here. Its supplementary marked sets are replaced by one source cut for each underfilled image block. The code now recovers a list of possible images jointly at a fixed source mask with polynomially many codes for linearly many omissions in a polynomial-sized region. The resulting prescription bound and the pressure and terminal-bin arguments are proved in the text.
* **Comparisons only:** 2349 notes the displayed tie issue. The fixed two-deletion results of 2461 and 2650 concern unconditional interval counts or nearby birth witnesses, not (1) with growing $M$. In particular this packet does not remove the exceptional set for arbitrary intervals. The obstructions of 3086, 3088 and 3100 concern one-step comparisons on arbitrary parents, not canonical-history counterexamples.

Each link below is pinned. Digests are SHA-256 of the literal UTF-8 files, not of rendered pages.

* [2361](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-uniform-deletion-radius-profile-2361/theorem.md) `c7ba3937da7aa41e569f894dac4476a0fdba5c4ee6f03098c5223a603fa27be1`
* [1346](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md) `758d668dcda5cc07da378140afdbd6b1993c32bfefc4795f1344006775f57963`
* [1350](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-positive-greedy-density-1350/theorem.md) `deff0c44db72a03214755051215258e9817d61d7dffdd999b80827d100ef7987`
* [2573](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-rank-score-profile-2573/theorem.md) `ab1775006636692df3dc6cd881426ec1c940a60c3852c0074948262eba4c2a9d`
* [2349](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-growing-prolific-radius-2349/theorem.md) `7520844d89d723811ea240d6d0b8d02edea5324302dd02f55c8e41f7672ceda1`
* [2650](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-two-sided-birth-windows-2650/theorem.md) `8ae3d7301d44913559040ed04cdcdb1f325adfe19637190b7359794d63d3500b`
* [2461](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-single-defect-forward-birth-2461/theorem.md) `38dd49877a93030e810244d2bd3e022d38802e5fcd471eca4eb5d15be0d8255c`
* [3086](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS-A371823/circular-breadth-four-infinite-obstruction-3086/theorem.md) `0461e8de20e4e2dead4bb5bb54159dbebe3ff24062f10cc74fd2b27ca5b8dbe3`
* [3088](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS-A371823/smallest-circular-breadth-obstruction-3088/theorem.md) `47d774e658f9d0469b12c08fd07f74b94fe5f93e6af6b60efb0ecf87bdbea203`
* [3100](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS-A371823/first-linear-density-threshold-obstruction-3100/theorem.md) `d3d7a111e85f31dfd1c654382f1b6f6f2a48b463b65d082d985a901196d2b8c2`
* [A371822](https://github.com/oeis/oeisdata/blob/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A371/A371822.seq) `f4c69a07486af8061c72ad4270554a35d23463829d6a2d0ffbc86e47ab2159f5`
* [A371823](https://github.com/oeis/oeisdata/blob/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A371/A371823.seq) `222755b389e7aea9cac4cd34e5365aab99fe657aad1c67fff78716eeb2df2796`

## Replay

Use Python 3.9+ with assertions enabled and no third-party packages:

```sh
set -eo pipefail
sha256sum -c 3142.sha256
python3 -IB verify.py | cmp - replay.txt
```

The calculations are finite diagnostics, not assumptions or a proof of an asymptotic cutoff. They test the third-row tie, the one-cut decoder on high-breadth modular hosts with deliberately sparse domains and tied source cuts, all terminal cut offsets modulo the bin size and both orientations in three synthetic anchor cases, and small host guards and rank reconstruction. The guard sweep visits every host of orders one through five and every nonempty site region, checking a reference-to-witness match for each retained witness and restoring every old bit vector there. Toy parameters test the actual structural implications; the synthetic histories are not asserted to be greedy.
