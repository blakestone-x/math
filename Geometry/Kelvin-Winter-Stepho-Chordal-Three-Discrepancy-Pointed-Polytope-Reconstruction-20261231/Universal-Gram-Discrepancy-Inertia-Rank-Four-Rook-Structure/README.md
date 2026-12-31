# Signed inertia and rank-four support restrictions in pointed polytope reconstruction

This analytical companion strengthens the general structural restrictions on a collision in [Winter's pointed-polytope reconstruction problem](https://arxiv.org/abs/2302.14194), now known to have counterexamples by [Stepho](https://hexagonmath.org/2612.12886v1). It complements the [previous sharp vertex-excess-three reconstruction theorem](https://github.com/blakestone-x/math/tree/393ea03f50c1880e88c0b72bc0041ae00d1af466/Geometry/Kelvin-Winter-Stepho-Chordal-Three-Discrepancy-Pointed-Polytope-Reconstruction-20261231/Sharp-Vertex-Excess-Three-Arbitrary-Competitor-Dimension). Neither theorem here claims arbitrary-graph reconstruction.

For two interior-pointed polytopes with the same labeled graph, edge lengths and radii, let D be the difference of their full vertex Gram matrices.

* Every nonzero D has at least two positive and two negative eigenvalues; in particular rank(D)≥4, without any common-dimension assumption.
* If rank(D)=4, the graph of all unchanged pairs on affected labels is the line graph of a bipartite multigraph, with parallel edges allowed. Thus an induced claw or odd hole in that graph excludes rank four.
* If this rank-four discrepancy graph is disconnected on affected labels, there are exactly two components, each complete bipartite, with rank-one cross-block weights.

The proof normalizes the sum of the two PSD Gram matrices, obtains their simultaneous signed factors, uses connectivity of positive and negative polytope halfspaces, and in the rank-four case studies two angular phase coordinates. The affected-label zero-discrepancy graph is **not** necessarily the actual polytope graph: it includes every unchanged nonedge as well.

See `paper.tex` for the complete proof and `VERIFICATION.md` for independent validation and limitations. No numerical search or computer-assisted theorem is needed.

[Standalone proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
