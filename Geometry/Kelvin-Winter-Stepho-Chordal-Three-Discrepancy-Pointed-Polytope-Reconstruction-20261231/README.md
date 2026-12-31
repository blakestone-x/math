# Pointed metric reconstruction: chordal graphs and the three-distance support obstruction

Two positive structural results in convex-polytope reconstruction:

- Every chordal actual edge graph is uniquely reconstructible from its edge lengths and distances to an arbitrary reference point, even outside the polytope or its affine span.
- For interior reference points, any noncongruent pair with matching actual edge graphs and edge/radial metrics must **differ at four or more unmeasured unordered pair distances**, irrespective of how many nonedges the graph has. In particular every actual graph with at most three missing edges is uniquely reconstructible.

The proof is analytic, using tangent-cone projections and exact simplicial deletion, residual geometry, and the radial octahedral spherical triangulation in the three-separate-pair case. The support theorem allows extra nonedges whose distances match; its tetrahedral four-extreme-position argument explicitly handles a measured-equal second diagonal.

The manuscript credits Winter's original reconstruction question and Stepho's recent nine-/ten-vertex general counterexamples, previous finite and ridge-reference work, Gale diagrams and classical chordal elimination. No four/five missing-edge classification, exact minimum counterexample size, or full Winter uniqueness claim.

[Paper PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md). Internal independent mathematical reviews passed; external priority and specialist review remain pending.

**Sharp small-vertex theorem:** [Reconstruction through d+3 vertices, with an arbitrary-dimensional competitor](Sharp-Vertex-Excess-Three-Arbitrary-Competitor-Dimension/) proves every counterexample requires at least max(dim P, dim Q)+4 vertices. Sharp for dimensions at least five by Stepho's prior explicit examples.

**Universal structural restrictions:** [Signed inertia and rank-four rook graphs](Universal-Gram-Discrepancy-Inertia-Rank-Four-Rook-Structure/) classifies necessary Gram discrepancy signs and exact rank-four support structure, across arbitrary dimensions.

**Sharp support obstruction:** [Two moved vertices cannot produce a collision](Universal-Sharp-Discrepancy-Vertex-Cover-Three/) proves every nonzero discrepancy support has vertex cover at least three, across arbitrary dimensions. Stepho's original construction shows sharpness.

**Further necessary support restrictions:** [Rank-four independence and six affected labels](Rank-Four-Independence-Three-Six-Active-Labels/) gives a planar winding argument for rank-four support and excludes every collision involving at most five affected labels.

**Exact counterexample families:** [All k disjoint-star discrepancies](All-K-Disjoint-Star-Cyclic-Counterexamples/) constructs nonisometric examples with n=3k, d=2k−1, discrepancy support exactly k disjoint two-edge stars and rank 2k, for every k≥3. Stepho's k=3 mechanism is prior; k≥4 is the new scope.

**Fixed rank and dimension refinements:** [Every discrepancy-cover size at fixed rank six](Arbitrary-Discrepancy-Cover-Fixed-Rank-Six-Simplex-Wedge/) proves exact cover k with rank six, d=k+2, n=5k−6. [Four exact stars in dimension six](Four-Disjoint-Stars-Dimension-Six-Exact-Compression/) gives the twelve-vertex four-star example one dimension lower than the cyclic construction.

**Dimension-efficient all-k family:** [Dimension k+2 on 3k vertices for every k≥3](All-K-Linear-Dimension-Efficient-Disjoint-Star-Collisions/) retains rank2k and exact k star discrepancies. The new pentagonal five-star block and mixing theorem cover all sizes; for k≥6 the common graph is complete multipartite triples, not merely missing stars. No minimal dimension claim.

**Sharp lower tradeoff:** [Dimension versus additional measured-equal nonedges](Sharp-Star-Discrepancy-Dimension-Nonedge-Tradeoff/) proves exact complement k≥4 requires d≥k+2, sharp for k4 and k5; more general bound with unaffected labels. Not a universal support-only dimension bound.

**Sharp exact-complement classification:** [Sharp dimension k+2 for every k≥4](Sharp-Dimension-Exact-Complement-All-K/) gives actual graph exactly complete minus k disjoint two-edge stars for every k≥3. The new odd/even analytic constructions match the lower tradeoff for k≥4, improving the earlier efficient family where additional measured-equal missing edges occurred. The k3 dimension-four question and general support-only lower bound remain distinct.

**Scalar-tail support-only refinement:** [Dimension k+1 for every k≥5 except 6 and 8](Scalar-Tail-Dimension-K-Plus-One-Support-Only/) constructs exact opposite-sign star discrepancy support with k−2 extra measured-equal nonedges, sharp in that sign class. It does not contradict the exact-complement dimension bound.
