# Exact regularization and unordered partition normalization

Formalizes §4 of [the source positive balanced-crossing paper](https://github.com/blakestone-x/math/blob/08ec9b6aefc598466d1252ed6e3eb01bf8467bc1/Graph-Theory/BangJensenBessyHavetYeo-SpanningEulerianBipartitePartitions-PositiveSemidegree-SharpTwoRegularCounting-20270102/proof.md).

For an actual simple oriented digraph D in the verified adjacency-list model, `attachedGraph D` attaches one private 12-vertex rooted gadget to every out-degree-one vertex, identifying the root with that old vertex. The literal vertex type consists of the old vertices and eleven private vertices per such attachment. The incoming and outgoing lists are defined explicitly and proved coherent, without duplicates, loops, or opposite arcs.

Assuming every old vertex has balanced semidegree one or two, `attached_two_regular` proves both degrees of every new graph vertex equal exactly two. `attachedFeasibleEquiv` gives the explicit color extension and restriction bijections preserving positive balanced crossing feasibility, and `attached_graph_pinned_count` proves exact count preservation with any old vertex pinned to zero. The nonroot gadget equations force every private coloring, while its root contributes zero incoming and outgoing crossing arcs. Thus an old vertex cannot satisfy positivity spuriously using gadget arcs.

Independently, `unorderedPinnedEquiv` proves that the quotient of feasible binary colors by the actual global complement involution is equivalent to the feasible colorings with an arbitrary fixed vertex pinned false. Consequently `unordered_count` proves exact cardinal equality between unordered partitions and pinned assignments.

No strong connectivity assertion is made in this package; the graph reachability and full SAT transfer are addressed separately.

Exact companion dependency `LeanRootedRegularityGadget`, manifest SHA256 `1b1b3eccf691a805d3922f1aceff760bbb514d8baf84175549aad483783605ff`. Pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` (override GADGET_ROOT if not sibling). It rebuilds and compares all 18 dependency and 37 new source/fresh-import axiom reports, permitting standard axioms only.
