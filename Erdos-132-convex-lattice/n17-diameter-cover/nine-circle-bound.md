# At most eight points on any circle in the 17-point Erdős–Pach case

**Theorem.** A 17-point counterexample to the first question in [Erdős–Pach #132](https://www.erdosproblems.com/132) has at most eight points on any circle. This is an obstruction, not a resolution of the 17-point case.

The usual diameter/pair count supplies at most eight distinct distances for a counterexample. We already [excluded ten cocircular points](https://github.com/blakestone-x/math/tree/b2ce69e96c9fe169b58814c0dff11a13d6f0faaa/Erdos-132-convex-lattice/n17-diameter-cover). If nine anchors lie on a circle, then all eight additional points are off it. Their normalized angular difference set has size at most seventeen. Kneser's theorem reduces the configuration to three proof packets, which together exhaust the possibilities:

1. [One coset of the angular stabilizer: regular polygons of orders nine through seventeen](nine-circle-regular/README.md). Exact checks bound the possible off-circle points by fewer than eight.
2. [Other periodic options: three triangle cosets, or two pentagon cosets with one missing vertex](nine-circle-periodic/README.md). The only possible off-circle point is the center.
3. [Trivial stabilizer](nine-circle-aperiodic/README.md). Kemperman's theorem gives either a nine-term angular progression or one vertex from every antipodal pair of a regular eighteen-gon. Exact polynomial checks again leave at most the center.

The three packets contain self-contained arithmetic verifiers and exact replay outputs. No approximate tests of the distance equalities are used.
