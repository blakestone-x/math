# Rank 18: the nine-ordinary-vertex side of a three-edge cut

**Theorem.** Let \(K\) be a finite simple 3-edge-connected **triangle-free** cubic seed, with short chains (distinct seed edges subdivided at most once) of fictitious rank 18. Suppose the previously handled five-vertex 3-cut sides and the certified square and pentagon mark patterns are absent. If a 3-edge cut has a side with nine ordinary vertices, then the unit graph has an eight-edge acyclic matching. The conclusion applies whether or not the ambient seed has a square; it is not restricted to girth exactly four or ordinary order 20. At ordinary order 20 it rules out a \(9+11\) split under these preceding hypotheses.

The immutable dependencies are the [rank-18 cut and square refinements](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md), [pentagon motif](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), and the [rank-16 witness theorem](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-sixteen-exact-max.md). The previous cut refinement already treats at most four internal marks on the nine-side using a smaller rank-16 witness; only five or more need to be checked here.

## A complete bounded module census

A 3-edge cut in a 3-edge-connected graph has connected sides: otherwise at least two components would each require three of the cut edges. In a cubic graph with a nontrivial 3-edge cut, the three ports on each side are distinct. If two crossing links met at one vertex on a side, moving that vertex to the other side would leave a cut of size at most two. If all three met there, a connected side would consist of just that vertex. Both are excluded here. Add an apex linked to the three inner ports of the nine-side. This gives a connected simple cubic completion on ten vertices, with triangle freedom required only after deleting the apex, not at the apex itself.

Generate the 19 simple connected cubic graphs on ten vertices by exhaustive BFS row generation and exact BFS-code isomorphism deduplication, then try each vertex as apex. For the marked module, replace the artificial apex by three *distinct* exterior dummy vertices, one per port. They stand for the distinct first vertices across the cut and do not need further adjacency information for the local filters. There are twelve internal seed links after deleting apex. Enumerate every mask on them, disregarding marks on cut links; any such unit lies outside the examined module.

Apply the established square and pentagon constraints to cycles **internal to the nine-side**. A square of this kind whose exterior spokes meet a repeated internal neighbor already gives a forbidden five-side 3-cut in the ambient graph; discard that module. Dummy ports are distinct and cannot cause such a repetition. A remaining square forbids marked internal square edges or marked opposite spokes when both spokes lie inside the nine-side. A pentagon with distinct exterior endpoints similarly forbids the earlier internal and mixed marked pairs, using only pairs inside the nine-side. Its outside is connected in the ambient graph because two exterior components would each require three of its five spokes. If a spoke goes outside the side, ignoring its mark can only weaken these tests; hence any actual surviving module and mark mask is included. No existence of an ambient square was assumed.

The exact enumeration gives 190 rooted completions, 71 connected triangle-free interiors, and 56 modules after the repeated-square-port test. Across those 56, the multiplicities of maximum possible internal mark count \(1,2,3,4,5\) are \(15,34,4,2,1\), respectively. No six-or-more-mark module exists. Exactly one rooted module and one mask allow five marks. In the checker seed ordering it is seed index 12, apex 0, internal mask 31, with the following completed edge list:

```
01 02 03 12 14 25 36 37 46 48 57 59 69 78 89
```

The five marked internal links are \(12,14,25,36,37\). All these counts and the fixture identity are asserted. The census includes multiple apex presentations where appropriate; retaining them does not affect coverage.

## Transfer for the single remaining module

Include the five internal units, treating any marked cut-link unit as outside, so the three ports are the first vertices across the cut. Replace the 14 internal vertices by a star with one ordinary center, ports at its three arms, and seven units distributed on the arms. This gives eight internal vertices. The old internal cycle rank was four and the replacement is a tree, so fictitious rank falls by \(6-4=2\). The outside stays connected, and the replacement preserves simplicity and bridgelessness by the same paths-between-ports argument as in the earlier 3-port theorem.

Enumerate the exact matching boundary profiles for the unique module and each star. Exterior matched ports stay fixed; the restored module matching may use only a subset of the locally matched ports in the smaller replacement and cannot introduce connectivity between retained ports that was absent from the replacement. By splitting local components in the old incidence forest, this guarantees a forest on reattachment. The checker finds an increase of at least one matched edge for **all 36** \(q=7\) profiles, and also records all 45 \(q=8\) profiles as passing. Using \(q=7\) and the known rank-16 seven-edge witness thus gives eight edges. This closes the nine-side case structurally, not just by the global census.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_nine_side_motif.cpp -o verify_nine_side_motif
./verify_nine_side_motif
```

Keep assertions enabled. This is a small local catalogue plus 81 boundary profile comparisons, with no search over full ordinary-order-20 or ordinary-order-22 seeds.
