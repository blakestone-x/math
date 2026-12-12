# Every nine-hull counterexample would have a subcubic diameter graph

## Statement and pinned inputs

**Theorem.** If a hypothetical 17-point counterexample to Erdős–Pach #132 has exactly nine strict convex-hull vertices, every diameter degree is at most three.

This is a structural restriction on the nine-hull case, not an exclusion of that case or a solution of #132.

Inputs:
1. The [nine-point-core theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-nine-point-core/README.md).
2. The [no-three-diameter-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md).
3. The [all-17 diameter-forest theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/n17-diameter-forest-only.md).
4. The [two named-case exclusions in this packet](nine-hull-two-degree-four-cases.md), and the already established first nine-hull tree exclusion:
03,04,05,06,16,26,27,38,
whose total second-distance multiplicity is at most 17 (the first theorem of the two-tree packet, published in [batch 877](https://github.com/blakestone-x/math/blob/857be4212461f2fbb04229264ca1105400305f50/notes/Fathom-proof-batch-2026-12-10-877utc.md)).

The classification inputs in these earlier proofs are not re-proved here.

## Why the census covers every possible diameter graph

Let H be the nine hull vertices and I the eight nonextremes. No nonextreme point is a diameter endpoint. Moreover I contains no second-distance pair: the radius-d disk around a nonextreme center contains all hull vertices, and another nonextreme point is a nontrivial convex combination in that strictly convex disk.

For any A in H, the set I union {A} must not be independent in the union of the D and d graphs, by nine-core. Hence A has a nonextreme d-neighbor. If A were diameter-isolated, its radius-d disk would contain the whole hull, again contradicting strict convexity at that neighbor. Thus **all nine hull vertices are diameter-active**.

The diameter graph is a forest on these nine active vertices. Each of its nontrivial components has at least two vertices, so it has k=1,2,3,4 components and m=9-k in {5,6,7,8}. No diameter-edge count is omitted.

In a plane diameter graph any two disjoint diameter segments properly cross. Thus, on the nine cyclically ordered hull vertices, every two chosen diameter chords must meet or cross. The no-three-cover input requires vertex-cover number at least four.

The standalone census imposes only:
- all nine vertices active;
- forest;
- every two chords meet or cross;
- vertex-cover number at least four.

It does not assume geometric realizability or impose additional unproved distance constraints. Therefore it is a necessary-condition superset of every possible nine-hull counterexample.

## Exhaustive enumeration and normalization

List all 36 pairs of nine labeled vertices in lexicographic order. Recursively add pairs in increasing list order, retaining compatibility with all previously selected chords. A union-find test rejects a cycle. At each node whose selected edges activate all nine vertices, record the graph; stop extension at eight edges. Every eligible graph has one increasing edge list and is visited exactly once.

Normalize each accepted graph under all 18 dihedral maps i -> a+i and i -> a-i modulo nine. Map its chord set to a 36-bit integer and retain the minimum. The map includes every rotation and reflection, but no other relabeling: hull cyclic order is preserved or reversed.

For every normalized graph, test all 512 vertex subsets and compute the exact minimum vertex-cover size. Discard cover size at most three. No presumed matching theorem is required for this computation.

The complete results are:
- 1,137 labeled all-active crossing forests.
- 76 dihedral classes.
- 28 classes after the cover test, all with cover number exactly four.
- By edge count m=5,6,7,8: 1,4,12,11 classes, representing 9,63,162,180 labeled graphs.
- By maximum degree 2,3,4: 10,15,3 classes. There are no retained classes of higher degree.

The only three degree-at-least-four classes have exactly these canonical chord sets:
1. 03,04,05,06,16,17,27,38 (m=8).
2. 03,04,05,06,16,26,27,38 (m=8).
3. 03,04,05,06,16,27,38 (m=7).

Classes 1 and 3 are excluded by the two named-case certificates in this packet. Class 2 is the previously excluded first nine-hull tree. Hence no diameter degree four or higher remains.

Run `node verify-nine-hull-high-degree-census.cjs`. It asserts the full counts and the exact three high-degree canonical representatives. The conclusion depends on the three pinned global inputs and those three named exclusions, not on the completeness of any earlier exploratory 28-type research list.
