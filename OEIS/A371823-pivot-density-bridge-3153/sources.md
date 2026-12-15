# Sources, scope and replay

## Mathematical inputs

* 1346 and 1350 prove convergence and positivity of the limiting density of distinct pattern types. The unrotated insertion comparisons hold even with arbitrary recuts allowed.
* 2361 §§2–3 and 3142 §2 give the local gap and one-bit estimates, used before their final choice of bandwidth. Section 3 here checks the present parameters separately. No stronger radius estimate is used.
* 2573 §5 gives the small-region partial-symmetry bound; §1 (3) and §6 supply the weighted subsequence with small total positional rank excess.
* 2592, 2600 and 2623 give the finite upper bounds for the removed portions of the pivot boundary. The logarithmic **lower** bound here does not depend on them. 2507 is context for the scale, not a quantitative input. Its extra condition involving value ranks is not invoked or inferred.
* [Kahn, Kalai and Linial, The influence of variables on Boolean functions (1988)](https://doi.org/10.1109/SFCS.1988.21923) is the source of the Fourier-influence approach. Section 4 proves the particular hypercontractive estimate and split with exceptional coordinates directly. No external pivot theorem is imported from this paper.
* The link from breadth to deletions uses [Bevan, Homberger and Tenner, Theorem 2.25 (v3)](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25). For the sequence and status context see [3142 sources](https://github.com/blakestone-x/math/blob/08bfe09c4d86e7496f45f826fccd1e72df099656/OEIS/A371823-terminal-bins-density-one-deletion-3142/sources.md), including the 2026-12-15 UTC context check. No tie convention beyond actual maximization is needed. The sufficient small-boundary condition is unproved. This packet neither establishes the all-row OEIS assertion nor claims priority for a new Boolean-influence estimate or a new solution.

## Pinned files

SHA-256 on the literal bytes. The numbered pins refer to theorem files. The two OEIS files give the construction, displayed sequence and question.

* [3142](https://github.com/blakestone-x/math/blob/08bfe09c4d86e7496f45f826fccd1e72df099656/OEIS/A371823-terminal-bins-density-one-deletion-3142/theorem.md) `1a59cd0c3fa3e28144d20ae445a4ae1c647b7ff4b865ac9fe9e8f54016ceba09`
* [2361](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-uniform-deletion-radius-profile-2361/theorem.md) `c7ba3937da7aa41e569f894dac4476a0fdba5c4ee6f03098c5223a603fa27be1`
* [1346](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md) `758d668dcda5cc07da378140afdbd6b1993c32bfefc4795f1344006775f57963`
* [1350](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-positive-greedy-density-1350/theorem.md) `deff0c44db72a03214755051215258e9817d61d7dffdd999b80827d100ef7987`
* [A371822](https://github.com/oeis/oeisdata/blob/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A371/A371822.seq) `f4c69a07486af8061c72ad4270554a35d23463829d6a2d0ffbc86e47ab2159f5`
* [A371823](https://github.com/oeis/oeisdata/blob/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A371/A371823.seq) `222755b389e7aea9cac4cd34e5365aab99fe657aad1c67fff78716eeb2df2796`
* [2573](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-rank-score-profile-2573/theorem.md) `ab1775006636692df3dc6cd881426ec1c940a60c3852c0074948262eba4c2a9d`
* [2592](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-cubic-slot-pivot-bound-2592/theorem.md) `107c8e0485aad8409e5115fe6125f13c683dfab05ae265137d1d1d67374ee488`
* [2600](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-sparse-comparison-pivots-2600/theorem.md) `cfea226cd3a0b6df9c2c4bf5527133e339e0cb3719a75b4ee260525b6738394c`
* [2623](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-directed-transport-pivots-2623/theorem.md) `a52d2f4dc0f93192961351afdb34b53dd9d224a5c596d51daaff64008f110d8a`
* [2507](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-bounded-excursion-boundary-2507/theorem.md) `29b4b88b2d4da26b97f02885815f7ed84c8958bdc7f9bc864f616dc204ed56f6`

## Reproduction

```sh
set -eo pipefail
sha256sum -c 3153.sha256
python3 -IB verify.py | cmp - replay.txt
```

Use Python 3.9+ with assertions enabled. For every host of size one through six, the script enumerates all masks, computes types and ranks directly, checks both boundary directions, the excess bound, the first-moment identity and integer Walsh–Fourier forms of (10) and (11), including every exceptional subset and cutoff from one to the host size. For sizes through five it also tries both toy list lengths one and two and every possible initial exceptional site set on every boundary edge. It checks the ordinary exclusion and constructs each surviving exceptional match from every alternative witness, adding the identity outside the known region. These finite diagnostics check conventions and intermediate identities, not growth bounds, limiting hypotheses, novelty or eventual prolificity.
