# Full ten-vertex counterexample to Berge's wing question

[Source manuscript](https://github.com/blakestone-x/math/blob/d7f85cf00526b0d3bdfa680eb6c8b70ab8510074/Graph-Theory/Berge-QPerfectGraphs-WingConjecture-FullNegative-TenVertexMinimalCounterexample-20270101/paper.pdf) answers the original [Berge 1992, p. 74](https://korandi.org/docs/misc/setsgraphsnumbers/setsgraphsnumbers03.pdf) necessary-condition question negatively.

## Exact Lean theorem

`BergeWing.exact_counterexample` proves the following conjunction for the explicitly constructed `SimpleGraph (Fin 10)`:

- The graph is perfect: for every nonempty induced vertex set, there exists a proper coloring with exactly as many colors as the cardinality of a clique in that induced graph. Empty induced graph is trivial.
- The maximum order of a bipartite induced subgraph is 7, expressed as the greatest element of the actual feasible-cardinality set.
- The minimum clique-partition cost with class cost min(2, size) is 8, expressed as the least element of the actual partition-cost set. Partitions are represented by a list with pairwise disjoint parts and full union. Optional empty parts do not change cost.
- For every proper induced vertex subset, these two exact optima coincide. This is vertex-minimality of the counterexample, not globally smallest counterexample size.
- Every fully winged simple cyclic sequence of odd length at least 3 has crossing chords. The cycle map is injective, the wings are outside its entire image and may coincide across edges, and the crossing condition uses genuine induced adjacency with four alternating distinct positions. This excludes exactly Berge's proposed configuration. There is no extra condition on wings.

The graph model is the central pentagon with crossing chords 02 and 13 and five degree-two private wings. The finite proof of perfection uses explicit central colorings of triangle-free subsets and extends them to wings. The full optimum gap follows by actual clique charges and bipartite removal. For minimality, the proof uses a smaller exact certificate than the manuscript's 1,024-mask diagnostic: possible triangle-presence subsets of the seven actual triangles. The two literal length-128 tables give a disjoint triangle packing and equal-cardinality transversal whenever not all five wing triangles are present; a proper induced subgraph cannot contain all five. Lean verifies this universal finite statement by kernel `decide`, then proves actual existence of a bipartite induced subgraph and a clique partition with identical counts, with general weak duality. This is neither an unchecked external solver nor an enumeration of numerical-only proxies.

The additional planar drawing, two-connectedness and maximum-degree strengthening stated in the manuscript is not formalized here; these are not required for the negative answer or vertex-minimality. No general classification of all 2-perfect graphs is claimed.

## Reproduction

Lean 4.30.0-rc1; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with cached dependencies. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. Ten ordered modules are compiled into a new temporary directory; each source prints axiom reports and Check.lean independently imports the last module and reprints all reports, plus the exact final theorem type. The script requires a byte-identical replay, verifies the source manifest, rejects warnings/errors and nonstandard axioms. The preliminary direct kernel run of these exact declaration bodies passed all 80 named declaration reports with only standard axioms. The isolated source/import build is independently replayable.
