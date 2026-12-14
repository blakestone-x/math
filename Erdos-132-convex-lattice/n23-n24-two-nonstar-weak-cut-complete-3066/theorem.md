# The weak actual-cut two-nonstar sector at orders 23 and 24 (3066)

**Theorem.** Let \(S\) consist of \(n\in\{23,24\}\) distinct planar points. Normalize the two greatest realized distances to \(D>1\) and one. Suppose the original diameter graph has exactly two components containing edges, neither a star. Assume the original minimum satisfies
\[
m\ge w=\sqrt{D^2-1/4}-\sqrt3/2
\]
and there is an actual unit pair joining two original diameter-isolates. Then two different positive realized distances each occur on at most \(n\) original unordered pairs.

**Proof.** Suppose there are fewer than two rare distances. The original graph is a forest by [3061, §1][3061], and its theorem leaves exactly one occupied original jump and both nonstar trees of graph diameter three (and \(D^2-1>159/1000\)). In the original word opened at a cut, each component is a block of diameter cells with one coordinate advancing at each step. Opening at an occupied jump makes each block a linear sequence, not split by the wrap. By the saturated original ledger in [3061, §1][3061], the number \(u\) of repeated adjacent advance types is zero. More explicitly, with one occupied jump the number of noncut double supports is at most two, so positive unit excess forces both doubles and all nonnegative debits to vanish, including \(u\).

This implies that each **original** tree is a bare path, not merely that it retains a path. To see it, write original diameter cells as \((a_i,b_j)\) using the two chains in the cut-open rolling description [2356, §1][2356]. Every incidence of a fixed site appears in the same block, with that site's coordinate fixed; coordinatewise monotonicity makes these cells consecutive. A degree of at least three would give at least three consecutive cells with that coordinate fixed and hence two consecutive steps advancing the other coordinate, contrary to \(u=0\). A connected nontrivial tree of maximum degree two is a path. Since its graph diameter is three, each tree is a path on exactly four **original** vertices.

The two bare four-vertex paths plus arbitrary isolates and exactly one occupied jump are the graph and cut hypotheses of [2339][2339]. The same definition is used in both sources: all actual cuts join the same pair of opposite gaps between the two original blocks. The all-order corollary of [2339][2339] gives two rare distances. Alternatively, its low-deficit theorem applies directly, since [3061, §1][3061] in a failure gives \(1-d^2<D^2-1\) for the original third distance \(d\) and \(\mu(1)>n\). No cap on the number of actual cuts or palette transfer is needed. This contradicts the proposed failure. ∎

This is an exact public-source synthesis. It requires a cut and two nonstars in the weak minimum band; it does not cover a star component, strict minima, or the unrestricted order-23/24 problems. No priority, external-review or formalization claim is made.

Reproduction: `sha256sum -c 3066.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The latter checks the frozen source-table structure, not the antecedent proof computations.

[3061]: https://github.com/blakestone-x/math/blob/424e4a1f3569fe12f61b80e5e3cf21a0256a3d7a/Erdos-132-convex-lattice/n23-n24-two-nonstar-weak-cut-3061/theorem.md
[2356]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md
[2339]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/two-four-vertex-diameter-paths-one-jump-all-orders-2339/theorem.md
