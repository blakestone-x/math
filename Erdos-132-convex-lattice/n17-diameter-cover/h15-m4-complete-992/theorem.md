# Fifteen strict hull vertices and four diameters are impossible

**Theorem.** A hypothetical17-point counterexample to the first Erdős–Pach#132 question cannot have fifteen strict convex-hull vertices and exactly four diameter pairs. The other two sites may lie on hull edges. No conclusion for the remaining fifteen-hull multiplicities follows merely by monotonicity.

## Geometric reduction

Use the pinned [eight-distance and no-three-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md) and [nine-point-core theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-nine-point-core/README.md). Write D>d for the largest two lengths. Every nondiameter length occurs at least18 times.

Four diameter edges with no three-vertex cover must be pairwise disjoint: if two shared a vertex, take that vertex and one endpoint of each remaining edge to obtain a cover of size at most three. Thus there are exactly eight diameter endpoints, all strict hull vertices. The other nine sites consist of seven inactive hull vertices and two nonextremes.

For any diameter-inactive center A, the whole set lies in its closed radius-d disk. A nonextreme X is a nontrivial convex combination of distinct hull vertices, so strict convexity gives AX<d. Diameter endpoints are always extreme, so this also excludes d between two nonextremes. Consequently, if there were no d-pair among the seven inactive hull vertices, those seven vertices and the two nonextremes would form a forbidden independent nine-point set in the union of the D and d graphs. **At least one inactive hull chord therefore has length d.** This is an existential condition on each entire hull marking, not a choice of one chord that all configurations must use.

Such a chord AB crosses every diameter UV. Otherwise they are opposite sides of a convex quadrilateral; both diagonals touch A or B and are at most d, whereas their sum must strictly exceed D+d>2d. This is impossible.

The [longest-side cap rules](https://github.com/blakestone-x/math/blob/e36cfcb0fcc98269cfb2e0d203b4842b22958b70/Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md) restrict eligible diameter chords on the fifteen-cycle to steps6 or7; a step6 chord forces its two adjacent step7 chords. Pairwise touching/crossing and the no-three-cover test give20 dihedral diameter types. The size-generic diameter-cone/ear support test is rerun on each of these20 types and yields at most two d-neighbors for each nonextreme. No nonextreme–nonextreme pair has length d, so at least14 of the18 required d-pairs lie on the hull. This is a recomputed m4 census, not a transfer of the m8, m9, or m10 outputs.

## Complete input coverage

The independent Python hull-mask generator supplies112,319 necessary masks with at least14 d-pairs. For each type U let Z be its seven inactive hull vertices and let C be the inactive chords crossing every edge of U. Retain a full d-mask W exactly when W∩C is nonempty. This leaves37,223 masks. Every one of the20 types still has at least one retained mask.

The JavaScript implementation calculates the inactive-pair bitmask in its full candidate pool and retains W exactly when that bitmask meets W. Its ordinary candidate rule already requires every inactive candidate chord to cross every diameter. `verify.py` nevertheless does not rely on count agreement alone: it independently constructs C in Python and compares the complete retained mask sets under every matching dihedral relabeling of the two independently generated diameter censuses. All20 orbits and all37,223 masks agree.

## Exact grouped rank contradiction

Use the generic strict-hull diagonal-sum, isosceles-trapezoid/product, and ordered-SSS rules in the [twelve-hull rank certificate926](https://github.com/blakestone-x/math/blob/cd0337210df11a1efbe5d137525d3f919cff4ebf/Erdos-132-convex-lattice/n17-diameter-cover/h12-m10-complete-926/theorem.md), and the [no-nine-cocircular bound](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-bound.md), with dimension15 and no new geometric pruning except the inactive-pair condition above. The implementations assert105 unordered hull pairs and ten top-four distance-gap chambers. Distances have ranks1 through8; larger ranks fixed by the diameter and d masks remain exact. Interval constraints are necessary and conservative for every remaining smaller length.

| Orbit-index residue modulo4 | Types | Retained d masks | Grouped visit calls | Terminal search calls | Unresolved |
|---|---:|---:|---:|---:|---:|
|0|5|7,849|50|0|0|
|1|5|8,150|50|0|0|
|2|5|8,366|54|0|0|
|3|5|12,858|62|0|0|
|Total|20|37,223|216|0|0|

The216 visits are grouped-propagation calls, not individual mask tests: there are200 initial calls, one for each of20 types in each of10 chambers, and16 additional calls after splitting a group on a differing mask bit. Each call conservatively uses shared forced/allowed d edges and refines the surviving set of full masks. Every group rejects before any terminal lower-rank search is invoked. Thus no search-budget cutoff, unexamined terminal word, Gram test, or floating-point geometry is used to close this case.

Both pure JavaScript and accelerated C++ hot-loop versions were run for all four shards and produced byte-identical ledgers. The native15-vertex dimensions were changed explicitly from the eleven-vertex source (pair arrays105, vertex arrays15, ordered-image buffer225); the pure implementation independently constructs its dimensions from n. The full mask-set crosswalk and complete pure replay guard against a dimension or rank-coverage artifact.

## Replay

Run `python3 verify.py` for the independent input reconstruction, complete mask-set crosswalk, and all four pure-JavaScript rank shards. Add `--accelerated` to rebuild and run the native hot loops instead. Python3 and Node.js suffice for the default; the optional accelerated version also needs C++17. `census.json` pins each diameter edge list, input/output count, and SHA-256 of its complete sorted retained masks. The four `f4-J.out` files are the exact final ledgers.

The generic geometry is inherited from the cited classification/cap/ear/rank proofs, which are not themselves re-proved by this checker. This is a full closure of the specified hull-size/diameter-count pair, not of all fifteen-hull or all17-point sets.
