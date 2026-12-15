# Dependencies and finite checks

## Inputs

The proof uses [3142](https://github.com/blakestone-x/math/tree/08bfe09c4d86e7496f45f826fccd1e72df099656/OEIS/A371823-terminal-bins-density-one-deletion-3142) §§2–5 with the range changes proved here. It reuses the terminal setup of its §6, the bounded-scale input of 2361 (1), and the uniform density and summability inputs of 1346 and 1350 as explained there. All six literal pins below use SHA-256 on their UTF-8 bytes.

* [3142](https://github.com/blakestone-x/math/blob/08bfe09c4d86e7496f45f826fccd1e72df099656/OEIS/A371823-terminal-bins-density-one-deletion-3142/theorem.md) `1a59cd0c3fa3e28144d20ae445a4ae1c647b7ff4b865ac9fe9e8f54016ceba09`
* [2361](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-uniform-deletion-radius-profile-2361/theorem.md) `c7ba3937da7aa41e569f894dac4476a0fdba5c4ee6f03098c5223a603fa27be1`
* [1346](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md) `758d668dcda5cc07da378140afdbd6b1993c32bfefc4795f1344006775f57963`
* [1350](https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/OEIS/A371823-positive-greedy-density-1350/theorem.md) `deff0c44db72a03214755051215258e9817d61d7dffdd999b80827d100ef7987`
* [A371822](https://github.com/oeis/oeisdata/blob/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A371/A371822.seq) `f4c69a07486af8061c72ad4270554a35d23463829d6a2d0ffbc86e47ab2159f5`
* [A371823](https://github.com/oeis/oeisdata/blob/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A371/A371823.seq) `222755b389e7aea9cac4cd34e5365aab99fe657aad1c67fff78716eeb2df2796`

The deletion interpretation uses [Bevan, Homberger and Tenner, Theorem 2.25 (v3)](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25). The public context check of 2026-12-15 UTC described in [3142 sources](https://github.com/blakestone-x/math/blob/08bfe09c4d86e7496f45f826fccd1e72df099656/OEIS/A371823-terminal-bins-density-one-deletion-3142/sources.md) applies here. The all-row two-deletion assertion is not claimed. The result concerns actual maximizing histories, not all linear cuts of a circular parent, and does not require resolving the displayed versus ordinary lexicographic tie in the OEIS prefix.

## Checks

The proof is analytic. The finite tests use no optimization oracle or random input and are not mathematical premises.

```sh
set -eo pipefail
sha256sum -c 3147.sha256
python3 -IB verify.py | cmp - replay.txt
```

Use Python 3.9+ with assertions enabled. The first check tests arbitrary designation sequences of length one through five from five locations in a 24-cycle, for both time directions. At each row it checks all hidden subsets of the guaranteed active designations consistent with visibility of the current designation and the distance constraint. In particular no second anchor is used past its guaranteed lifetime. The second check places entries at bin edges for all five-bin vectors with masses zero, just below, at, just above and twice the occupancy threshold for two test scales. It tests count bounds at every critical radius for the chosen anchors, including zero distances. The third check constructs blocks with three separated dying arcs and verifies original endpoint separation, split labels, terminal bin containment and disjoint payment of the first $L$ splits under reversal and multiple bin offsets. These are synthetic structural tests, not assertions of greedy histories.
