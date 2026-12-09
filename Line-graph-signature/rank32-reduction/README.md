# Rank 32: attained lower bound of 16 and reduced upper-bound problem

The unrestricted maximum line-graph adjacency signature at cyclomatic number 32 is **at least 16**. This packet establishes only that lower bound and the following reduction; the upper bound is open here.

## Structural reduction

Use the [even-rank reduction](../rank28-reduction/README.md) in conjunction with the new [rank-30 constructive theorem](../rank-thirty-exact-max.md). If a cubic-expansion bridge has two even-rank sides, their established signature bounds sum to 16. If all bridge sides are odd and one bridge is not loop-leaf, the same block argument completes a block of rank p with t ports to even rank p+t at most 30, by adding artificial loop leaves. At each block, the odd attached branches contribute at least one each, and at least one non-loop branch contributes at least three; hence p+t cannot exceed 30. Ignoring the artificial loop leaves, the established even-rank matching bounds sum to fifteen acyclic edges over the blocks, because for b blocks the sum of completed ranks is 32+2(b−1). Uniting the matchings across bridges does not add a cycle. These are the cases of the prior even-rank argument, with the two higher ranked bounds now available.

In the loop-only compression the represented rank condition is O+2R=62, where O is the ordinary cubic order and R counts degree-two units. At O=0 use fifteen pairs on thirty consecutive vertices of the 31-cycle. For O≥54 the simple connected subcubic unit graph has O+31≥85 edges, and [Fürst–Rautenbach](https://arxiv.org/abs/1710.10076) gives at least fifteen acyclic matching edges. Longer unit chains and doubled bundles take the prior rank-drop-two transfers and the rank-30 fourteen-edge acyclic matching witness, gaining one on the lift.

The remaining short seeds have even O between 16 and 52, with R=31−O/2 distinct links subdivided once. The lower end follows from the cubic seed's mark capacity: O≤14 has R>3O/2. For these seeds it suffices to find fifteen acyclic matches, giving a signature upper bound of 32−1−15=16 if all the remaining cases are solved. The square, pentagon and unmarked-hexagon transfers use the rank-30 witness and gain one, and the previous triangle switches and sterile absorption work at the new quota. A sterile-triangle contraction adds one mark as O falls by two.

### Ordinary order 16 closes directly

There are 23 marked links out of 24. Delete the one unmarked link ab from the bridgeless seed, and root a spanning tree of the remaining marked graph at a. Match every other ordinary vertex to the unit on its parent-tree link. Unused marked units are not selected, and the only direct edge ab is blocked by the unselected root. Thus these fifteen matched edges induce a forest, independently of the seed girth. The other unresolved higher-girth ordinary orders are 18 through 52 (even).

## Two exact lower-witness calculations

Attach a square by a single bridge to the [fifteen-module amplifier](../rank-thirty-one-exact-max.md) of rank 31. This produces a simple connected graph with 144 vertices and 175 edges, so its cyclomatic number is 32. Its line graph has exact inertia (95,1,79), giving signature 16. The rational congruence computation and independent exact characteristic-polynomial root counts agree.

```sh
python3 verify_rank32_witness.py
python3 verify_rank32_witness_charpoly.py
```

The [rational receipt](rational.txt) and [characteristic-polynomial receipt](polynomial.txt) are included. Coefficient stream SHA-256 after removing the zero factor: `08828a0cbac2d3734a8caefd123b05135e0336baa2b66391b81c9a26acd8a489`.
