# Finite original weak disconnected low-deficit long-path join

Let n=25 or 26, with original top three lengths D>1>d, original weak minimum m≥sqrt(D²−1/4)−sqrt(3)/2, and original deficit 1−d²≤2(D²−1)/3. Suppose there are at least two edge-bearing diameter components, one with retained path of order at least eight. Then the original set has two distinct rare distances. No minimum-gap extrapolation, connected case, short-forest case, other order, or higher-deficit statement is part of this join.

Assume failure; the original graph is a forest and has no selected seam in the stated weak regime, as used by [3200][population]. The complete split is:

1. **Exactly two edge-bearing components.** An actual cut is covered by the weak finite corollary of [3208][two-cut]. Without a cut, both multiedge components are covered by [3209][two-multiedge], and a long tree plus a single-edge companion by [3210][two-bare]. A retained path with eight vertices guarantees there is a long multiedge component, so there is no both-bare row. No h≥3 application of these sources is made.
2. **At least three, with an actual cut.** [3271][cut] gives its order-free three-component theorem and its explicit 25/26 weak long-path h≥4 corollary via 3221's uncoarsened original population estimate. Neither requires a genuine vacancy, rank-side assumption, or cut-footprint cap for this low-deficit join.
3. **Exactly three and no cut.** [3274][three] gives its order-free original no-cut theorem. The long original component is a nonstar and the weak case has no original selected seam. There is no outside-population cap.
4. **At least four and no cut.** [3277][large] removes h≥5 and the h4 unit surplus at least two branch, and shows only h4 unit surplus one with one or two multiedge components can remain. [3278][two] excludes the two-multiedge row. For the one-multiedge row [3280][middle] leaves only the real empty middle pin insertion; the theorem of [3281](theorem.md) excludes it using its original pin-circle bound. No b=0 premise is needed in the final row.

Every row concerns original pair multiplicities in the full original set. The retained order is a descriptive topology and never a deletion used to change the actual labels or count.

[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[two-cut]: https://github.com/blakestone-x/math/blob/814cda5407b2c6b53a5b8478406e5108aa525a25/Erdos-132-convex-lattice/two-component-long-path-cut-no-selector-all-orders-3208/theorem.md
[two-multiedge]: https://github.com/blakestone-x/math/blob/fda4840ccb9497ab00fc53b80da6a08348fbc30f/Erdos-132-convex-lattice/two-multiedge-long-path-no-cut-no-selector-all-orders-3209/theorem.md
[two-bare]: https://github.com/blakestone-x/math/blob/ef3c7c03abe6a8363b7f310d9f9c5bfce269aa75/Erdos-132-convex-lattice/long-tree-bare-edge-no-cut-orders25-and26-3210/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/937cdc604d21a18811e55892a2e812e105da6917/Erdos-132-convex-lattice/low-deficit-cut-three-components-all-population-3271/theorem.md
[three]: https://github.com/blakestone-x/math/blob/34c039ab608964a2a18fda6d483e95be811ecd0a/Erdos-132-convex-lattice/low-deficit-no-cut-three-components-all-population-3274/theorem.md
[large]: https://github.com/blakestone-x/math/blob/beb0e860d4b6c6ed28cc04b53e9dc2b04b199d40/Erdos-132-convex-lattice/four-or-more-components-no-cut-low-deficit-surplus-two-3277/theorem.md
[two]: https://github.com/blakestone-x/math/blob/084608b345a60f31a63052f3b0c84edf0cf2f244/Erdos-132-convex-lattice/two-multiedge-no-cut-low-deficit-four-components-3278/theorem.md
[middle]: https://github.com/blakestone-x/math/blob/9164b1727389ea429ae34774b57c7e4ef3b53c23/Erdos-132-convex-lattice/four-components-missing-flags-except-empty-middle-3280/theorem.md
