# Inputs and finite diagnostics

Both finite gates in [theorem.md](theorem.md) are self-contained. The sampled omission counts and final independent-set bound develop [2380, guarded decoding](https://github.com/blakestone-x/math/blob/f13069a7d0b4cc13269594233c5720c383413096/OEIS/A371823-score-jump-criterion-2380/guarded-decoding.md) (SHA-256 `125592efe43936e11f1c9cd1263a65a60700139b952564b2d3e1db2f10a2d078`). That lemma is not applied with an assumed global sparsity bound.

The separate [host corollary](application.md) uses:

* [2461, (1), (5)](https://github.com/blakestone-x/math/blob/3cba1724b1b8a14e329be54cf76d8ca2caa83b34/OEIS/A371823-single-defect-forward-birth-2461/theorem.md), SHA-256 `38dd49877a93030e810244d2bd3e022d38802e5fcd471eca4eb5d15be0d8255c`: the bound on the full sum of pair weights by density, for the host corollary.

For context see [A371822](https://oeis.org/A371822) and [A371823](https://oeis.org/A371823). No priority, external review or resolution of either density or deletion questions is claimed.

## Replay

Use Python 3.10 or later, standard library, with assertions enabled:

```sh
python3 -B verify.py | diff -u replay.txt -
```

The first table enumerates all permutations on 2 to 5 sites, all ordered pairs of distinct equal-type masks, and the maximal maps among those. For each connected restriction it checks maximality, original domain containment, preservation and size of crossing families, interval and block coverage, recovery of candidate images, and the exact graph bound on the union of masks. Both the empty-buffer and a close-pair buffer decoder are tested. These small tests use unit sample and block lengths and need not satisfy the sparse-buffer hypothesis.

The second table tests nontrivial rounding and sorted pairing on translation by one row of a transposed square grid. It uses sample spacing q/128 and low-count block length q/16. These are rescaled decoder checks only. The numerical rate and large-threshold entropy estimates are proved analytically, not extrapolated from these tests.
