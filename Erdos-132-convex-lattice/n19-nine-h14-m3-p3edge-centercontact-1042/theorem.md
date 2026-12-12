# Fourteen hull vertices: sole center-to-matching contact in P3 plus edge

**Theorem.** No nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices has full diameter graph AB,AC,DE with A,D the sole adjacent pair among the five active hull sites.

Exactly four dihedral types satisfy this hypothesis in the generic182-type necessary three-diameter census: Python indices32,33,54,87. The verifier identifies the unique degree2 tree center and the two endpoints of the separate edge, then requires their pair to be the sole active hull adjacency. Separately implemented JavaScript enumeration/counting matches the full-mask counts through a dihedral canonical crosswalk.

The four are disjoint from the earlier55 P3-plus-edge types: nineteen fully separated, twenty sibling-only adjacent, and sixteen sole leaf-to-matching adjacent. The verifier freshly regenerates that55-type predicate and proves disjointness. It also checks that these55 plus the present4 form exactly all59 P3-plus-edge types with at most one active hull adjacency, inside the generic87-type P3-plus-edge family. This new packet proves only the four-type exclusion; the earlier55 exclusions retain their separate proof dependencies.

The inherited cap, strict diagonal-sum and SSS framework is pinned at `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. Fresh off-hull capacity eight is derived below. In particular, this proof does not silently assume d-degree at most two when the admissible contact-pair graph is a triangle.

## Fresh off-hull bound eight by counting neighbor pairs

Let the full diameter graph be AB,AC,DE and let AD be the sole adjacency among the five active strict hull vertices. We work with nineteen sites, fourteen strict hull vertices, exactly nine positive distances, diameter length larger than second-largest d, and every nondiameter length represented at least20 times. There are five nonextremes.

For any diameter-inactive site q, all sites lie in its radius-d disk. Strict convexity puts any nonextreme p strictly inside that disk. Therefore every d-neighbor of a nonextreme is active, and no d-pair joins two nonextremes.

A nonextreme at d from B or C lies in the open ear at A, because A is its neighbor's sole diameter partner. A d-neighbor of D lies in the ear at E; a d-neighbor of E lies in the ear at D. An open ear is contained in the triangle of its tip and its two adjacent hull vertices.

A cannot be one of two d-neighbors of a nonextreme. Indeed the other neighbor must be B,C,D or E, so the nonextreme lies in the ear at A,E or D respectively. In every case the three ear-triangle vertices exclude B and C: those two vertices are not adjacent to any of A,D,E because AD is the sole active adjacency. All three triangle vertices thus lie in A's radius-d disk, since only B,C are its diameter partners. Strict convexity puts the nonextreme strictly inside this disk, contradicting A-contact.

Ears at nonadjacent tips are disjoint: each ear triangle at Y lies in conv(hull minus X) when X,Y are nonadjacent, whereas X's open ear is outside that convex hull. Since A,E are nonadjacent, D cannot appear in a double-neighbor pair with B or C. Since D,E are nonadjacent, D cannot appear together with E. Along with the preceding A-exclusion, this leaves only BC,BE,CE as possible unordered pairs of d-neighbors of one nonextreme.

Each of these three pair types has global capacity at most one nonextreme. Any such double neighbor lies in the ear at A, because each pair contains B or C. None of B,C,E is A or a hull neighbor of A, since AD is the sole active adjacency. For each pair BC,BE,CE, the three consecutive vertices of A's ear triangle lie on one open arc of its chord endpoints, hence strictly on A's side of the chord line. Two distinct radius-d circles centered at the pair have at most one common point in that open half-plane.

We do NOT infer d-degree at most two merely from the allowed pairs: BC,BE,CE form a triangle, and a triple neighbor is not excluded by that pair list. Instead let r_p be the number of d-neighbors of nonextreme p. For every nonnegative integer r,

    r <= 1 + binomial(r,2).

The sum over nonextremes of binomial(r_p,2) is at most3, since only the three displayed pair types are possible and each occurs for at most one nonextreme. Consequently total off-hull d-pairs are at most5+3=8. This remains valid even if a triple neighbor existed. No generic local-degree-two theorem is needed. At least20−8=12 d-pairs lie on the hull.

## Exact enumeration and rank exclusions

Enumerate every entire hull d-edge set of size at least12, not merely maximal sets. A disjoint noncrossing d/D pair requires both diagonals in D, and a disjoint noncrossing d/d pair requires at least one D diagonal. Diameter caps force rank8 proper subchords at span8 and rank9 at span9. Inactive-inactive d chords cross each diameter; their diameter-free caps have span at most9, and a span9 cap forces both near-full span8 subchords to d. Python generates all57895 full masks in the selected scope; independently written JavaScript counts agree for every graph after a dihedral canonical crosswalk.

The unchanged rank engines maintain91 pair variables, fixing precisely D to9 and the entire selected d-mask to8, with all remaining upper bounds7. They do not assume all nine global ranks occur on the hull. Strict diagonal sums are propagated in ten top-four-gap chambers, with ordered-anchor SSS equalities. Chamber walls lose no configuration because strict inequalities survive an arbitrarily small order-preserving perturbation to an open chamber, preserving equal ranks.

The only circle pruning dependency is the n19 exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, `Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md`. Equal diagonals plus an equal pair of opposite sides imply a cyclic strict quadrilateral. Blocks sharing at least three distinct hull points merge. A circle containing at least10 sites is forbidden only in the counterexample context.

The grouped routine uses mask intersection and union bounds, filters unsupported masks, and exhaustively splits. It runs in consecutive chunks of at most10000 masks. All surviving singleton/chamber rows are recorded without treating them as contradictions. Their distinct full masks are passed to a fixed-mask terminal rank search, across all ten chambers, in both traversal orders. Each terminal has a2000-visit budget per chamber; a budget exit or a surviving full rank word would remain unresolved. The frozen receipts contain neither unresolved result after terminal replay. Alternate traversal is a robustness check, not a separately implemented mathematical solver.

The completed totals are57895 full masks,18570 grouped visits,585 residual chamber rows and292 distinct terminal masks. Both traversal orders close all2920 terminal chambers in10010 visits, with no cutoff and no surviving full word.

Exact per-type mask counts, grouped visits, residual rows, distinct terminal masks and both traversal totals are in `summary.json` and gzip receipts. Every grouped residual remains unresolved until its complete fixed-mask rank search has closed all chambers. No cutoff or surviving full word is treated as proof.

Run `python3 verify.py` using Python's standard library and Node.js. It regenerates all graph predicates, verifies the four-type selection and55+4=59 disjoint partition, reruns independent JavaScript counting, generates every full mask, replays grouped chunks, reconstructs the exact terminal union and compares both complete terminal ledgers byte-for-byte. Each Node process has a512MB heap limit and mask chunks have at most10000 rows. Inputs travel through stdin and temporary files are cleaned. This is an exact classical computational proof, not Lean formalization; no full h14 or full87-type P3-plus-edge closure is claimed.

`scope-index.md` links the separate published predecessor packets to the present four-type result, giving the complete59-type at-most-one-active-adjacency exclusion. Only the four new types are counted in the present replay.

Transport note: the 16 original gzip ledger files are concatenated and stored losslessly in Base64 text parts. The verifier hashes the full bundle and checks each original compressed member before decompressing it. The source manifest records the upstream frozen files before transport.
