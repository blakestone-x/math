# Two rare distances for disconnected eight-endpoint configurations without cuts

**Theorem.** Let S consist of nineteen distinct planar points. Assume precisely eight points are endpoints of diameter pairs, the diameter graph has at least two nontrivial connected components, and no pair of diameter isolates realizes the second-largest distance. Then two distinct positive distances occur on at most nineteen unordered pairs each. There is no restriction on hull size or the minimum gap.

Call a realized length *rare* if it is attained on at most nineteen unordered pairs, and a pair of diameter isolates at the second distance a *cut*. This note combines published cases; it makes no assertion about a connected diameter graph, cuts, or unrestricted Erdős #132.

## Proof

Each diameter endpoint is strictly exposed by a diameter disk, so there are at least eight strict hull vertices. With exactly eight, use the published disconnected octagon theorem [2246](../n19-eight-hull-multiple-diameter-components-2246/theorem.md). With exactly nine, use the published nonagon theorem [2240](../n19-nine-hull-complete-2240/theorem.md). Neither invocation uses a connected eight-hull result. Assume henceforth at least ten strict hull vertices.

If a counterexample existed, [2199](../only-low-deficit-diameter-forests-2199/theorem.md) makes its diameter graph a forest and ensures it has three top distinct distances D>1>d in units of the second distance, with 1−d²<D²−1. The diameter is rare and the second distance is rich. In the low-deficit forest, restrict the graph to its eight nonisolated vertices. Its connected components are trees of at least two vertices each. Writing Pj for a path on j vertices, the list of component sizes is

**2+6, 3+5, 4+4, 2+2+4, 2+3+3, and 2+2+2+2.**


* **2+6.** If the six-vertex tree has graph diameter two, it is a star and [2215](../two-diameter-stars-all-jumps-2215/theorem.md) applies. If its graph diameter is three, it is a true double star (the edge between its two pivots has four pendants altogether), covered without cuts by [2228](../two-components-double-star-star-no-cuts-2228/theorem.md) using its low-deficit and rich-second hypotheses. If its graph diameter is four, it has a five-vertex longest path plus one extra leaf adjacent to one of its three internal points. In the strict minimum gap use [2288](../n19-five-vertex-diameter-path-leaf-and-edge-high-hull-strict-no-cuts-2288/theorem.md); at the weak gap, including equality, use [2289](../n19-diameter-four-tree-edge-weak-no-cuts-2289/theorem.md). If its graph diameter is five, it is P6. At the strict gap use [2280](../n19-six-vertex-diameter-path-and-edge-strict-no-cuts-2280/theorem.md), and at the weak gap use [2284](../n19-six-vertex-diameter-path-and-edge-weak-no-cuts-2284/theorem.md). Both allow every H≥9, hence H≥10.
* **3+5.** The three-site tree is a star. The five-site tree is a star, a true double star with three pendants, or P5 according as its graph diameter is two, three, or four. Apply respectively 2215, 2228, or [2264](../two-components-five-vertex-diameter-path-star-no-cuts-2264/theorem.md). The last theorem does not require the witness to be the third distance.
* **4+4.** A four-site tree is a star or P4. For two stars use 2215. For exactly one P4 use [2244 theorem part 3](../at-most-five-diameter-endpoints-rarity-2244/theorem.md). For two P4 use [2285](../n19-two-four-vertex-diameter-paths-high-hull-no-cuts-2285/theorem.md), which includes both gap regimes with cuts absent and H≥10.
* **2+2+4 or 2+3+3.** If there is a P4 use [2180](../three-components-one-hinge-2180/theorem.md), whose other two components may be single-edge stars. Otherwise all three nontrivial components are stars; use [2183](../three-diameter-stars-low-deficit-2183/theorem.md).
* **2+2+2+2.** Apply [2072](../pure-diameter-matchings-all-orders-2072/theorem.md) to the pure diameter matching.

These are all possible forest shapes with eight nonisolated vertices and at least two components. Every citation promises a second rare distance in precisely its invoked regime; the witness is not asserted to have the same rank across cases. The optional diagnostic enumerates the component partitions and independently checks the tree orders and diameter classification. It is not a geometric proof. □
