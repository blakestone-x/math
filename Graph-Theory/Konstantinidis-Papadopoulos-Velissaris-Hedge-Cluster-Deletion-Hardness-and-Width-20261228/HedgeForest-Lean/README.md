# HedgeForest: exact finite reduction to HCD on a forest with matching hedges

## Scope

The original KPV source is Athanasios L. Konstantinidis, Charis Papadopoulos and Georgios Velissaris, *Algorithms and Lower Bounds for Hedge Cluster Deletion Problems*, ISAAC 2026, DOI10.4230/LIPIcs.ISAAC.2026.47, Theorem 5 and §7. The preprint [arXiv:2511.10202v2](https://arxiv.org/html/2511.10202v2), Theorem 3.3, explicitly gives XP n^{O(δ_max)} in the largest vertex-disjoint connected three-vertex subgraph packing of the underlying graph. The exact strengthened companion manuscript constructs just two centers per color pair and depth-two subdivided-star forest components, all hedges themselves matchings, proving W[1]-hardness even with a quadratic-sized supplied modulator to matching. This module checks the **actual finite mathematical reduction and graph constraints**, not formal complexity classes or the imported W[1]-completeness of Multicolored Clique. The two other path/width results and larger replicated-core version remain independent prose proofs.

The input has arbitrary finite edge-index type E, vertex type U with decidable equality (an explicitly finite input in the reduction), k colors in Fin k, endpoint maps left/right with strictly increasing endpoint colors. Even duplicate input edge indices would not alter clique existence. Each unordered two-element color set is represented by a finite subtype Pair k. The graph's vertex type has distinct core(pair,side), leaf(edge,side), mate(edge,side) constructors. Its actual edge indices are E×Bool×Bool, encoding a spoke or outer edge on each side. Every edge has two distinct endpoints, and unordered edge endpoints uniquely determine its index. Labels are the disjoint sum E⊕U; the spoke label is its original edge, while the outer edge label is its corresponding input endpoint. The formal proof checks that all spoke labels are nonempty, an endpoint label is present exactly when incident to some input edge, and different edges with the same hedge label have four pairwise cross-distinct endpoints; thus each hedge is a matching. There is no duplicate edge, no loop, no accidental repeated arm vertex, and no omitted outer edge.

The actual graph adjacency is defined by these indexed edges and the residual edge criterion. Explicit neighbor characterizations establish that each edge stays in the same pair×side component, each full arm is a two-edge path with the two requisite adjacencies, no core-mate or leaf-leaf adjacency exists, and the subgraph with all core vertices removed has at most one neighbor per remaining vertex. These facts prove exactly the requisite subdivided-star forest description (no separate Mathlib IsAcyclic declaration). The actual finite center set contains precisely all core vertices and cardinal 2 choose(k,2); each connected three-vertex path uses at least one center. For every finite vertex-disjoint family of such triples, the proof injects it into the center set and obtains a rigorous bound 2 choose(k,2). This captures the source's non-induced connected triple packing. The manuscript's equality under nonempty color pairs follows by choosing one arm per center, which is not separately formalized; only the needed upper bound is claimed here.

The exact cluster condition is absence of induced P3 via the ordinary simple residual graph's adjacency. A residual cluster graph must keep at most one spoke label per color pair and must delete both endpoint labels of every kept spoke. Conversely those conditions force every vertex to have at most one residual neighbor, hence the residual is a cluster graph. The proof counts the set of all used endpoints and its image under the finite color map. The number q of retained spokes is at most choose(c,2) when c colors are represented, by injection into an actual two-element powerset of the represented colors. If the exact budget is satisfied, P−q+|A|≤k and |A|≥c, where P=choose(k,2). For k≥4 and c<k the integer inequality P−choose(c,2)+c−k>0 holds by exact algebra. Therefore all k colors are represented, exactly k distinct used endpoints and P kept spokes. The color map is injective on those endpoints, all color pairs are present, and the source clique is extracted. The converse chooses one actual input edge per pair with endpoints in the multicolored clique; the choices are distinct by their color pairs.

The final theorem `label_set_reduction_iff` uses an arbitrary finite subset D of the actual nonempty hedge label set, no assumed canonical deleted-label representation. It proves
```
hasClique J ↔
  ∃ D ⊆ allLabels J, deletionCluster J D ∧ D.card ≤ allowedBudget k E
```
for k≥4 and every pair of colors having at least one input edge candidate. The exact threshold is allowedBudget k E = |E|−choose(k,2)+k. `arbitrary_deletion_split` reconstructs the kept spoke set and deleted endpoint set from every D; `deletedLabels_card` proves its true cardinal cost. Membership in labels, all required edges, and absence of induced P3 are explicitly modeled, not assumed Boolean constraints. The clique predicate is an actual finite selected vertex set with bijective color restriction and every pair's input edge whose endpoints are selected. If a pair has no candidate, the manuscript's fixed NO branch and polynomial/fpt construction complexity are prose. The distinction between supplied modulator size, minimum modulator size, and source δ_max is respected; only finite combinatorial bounds and decision equivalence are checked.

## Important declarations

- `residual`, `adj_core_iff`, `adj_leaf_iff`, `adj_mate_iff`, `cluster_iff`, `constraints_imply_matching`
- `spokes_card_le_colors_choose`, `deficit_strict`, `budget_forces_all`, `complete_pair_image`
- `clique_from_budget`, `budget_from_clique`, `forest_reduction_iff`
- `matching_hedges`, `edge_endpoints_injective`, `edge_same_component`, `full_arm_edges`
- `noncore_neighbors_unique`, `triple_meets_core`, `mem_centerFinset`, `center_card`, `triple_packing_bound`
- `endpoint_label_nonempty`, `allLabels_card`, `deletedLabels_card`, `deletionCluster_iff`, `arbitrary_deletion_split`, `label_set_reduction_iff`

## Reproducible isolated proof build

Rename the exact supplied files to `HedgeForest.lean`, `Check.lean`, `build.sh`, in one directory. The wrapper checks Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and all nine dependency git pins, including Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. It requires prebuilt dependency libraries. Execute:

```sh
LEAN_BIN=/path/to/lean HEDGEFOREST_DEPS=/path/to/.lake/packages bash build.sh
```

It compiles a fresh standalone object in a temporary directory and checks a separate importer, including all declaration axiom reports twice. No public CI claim is made.

Exact SHA-256:
- HedgeForest.lean 30550 B: cb5588d60920cf29115ebb7c737de94b33398b7f606b7a8b8e15ce7ba05f11a6
- Check.lean 6344 B: dc25c98cc189e5fd3bb94d1600f50fc81c832062abba9a938344384a7943be18
- build.sh 1635 B: 1279d35c17e8edf4c84e4a8047ca5318ef6bad93fa99e9f499f5c359cda28beb

Author local fresh replay module/importer EXIT0/EXIT0, 168 reports, 84 distinct declarations (68 standard full [propext, Classical.choice, Quot.sound], 11 [propext, Quot.sound], 5 axiom-free). Zero warnings, errors, admissions, sorry, native_decide, custom or untrusted axioms. Exact author replay log SHA-256 6309264630d608b03e7a6107aeaf801bb485cbe7db040c450387d34cdf3abf48. Independent root replay separate and pending at author freeze.

Independent fresh root source and importer replay passed 168 axiom reports (136 standard full,22 propext/Quot.sound,10 axiom-free), zero warnings/errors/admissions. [Replay log](root-replay.log), SHA256 `25229326bf8e42a845d2295ebbd0b3f8e7ebf9da5f1d6db69d40fe278efbdc53`.
