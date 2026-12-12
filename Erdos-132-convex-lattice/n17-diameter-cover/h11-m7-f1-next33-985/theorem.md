# Thirty-three more eleven-hull seven-diameter one-tree orbits excluded

A hypothetical 17-point counterexample to Erdős–Pach #132 with eleven strict hull vertices and seven diameters cannot have a one-tree diameter graph in raw canonical shard 5 of eight. Use the [batch 977 geometric and population constraints](https://github.com/blakestone-x/math/blob/d0d56558c71c9d4188b964715e212e1f8dad085c/Erdos-132-convex-lattice/n17-diameter-cover/h11-m7-first250-977/theorem.md). Sharding uses the orbit index before the no-three-cover filter.

The independent Python orbit audit confirms 33 admitted diameter orbits and 8,446 hull second-rank masks. The exact terminal stage checks 2,685 masks; 2,666 close outright in 4,218,932 visits. All 19 pending rows match the ordered raw output and exhaust exact retry searches in 990,501 visits (maximum chamber 67,836), with zero full rank labels and no incomplete chambers.

These are disjoint from earlier batches. One-tree coverage is now 143 of 250 admissible orbits. With the entire two-, three- and four-tree sectors already closed, the remaining 107 orbits all belong to a single eight-vertex tree. The [structural lemma](three-trees.md) restricts the abstract tree to one of three shapes but does not itself rule any of them out.

Replay with python3 verify-all.py or python3 verify-all.py --accelerated.
