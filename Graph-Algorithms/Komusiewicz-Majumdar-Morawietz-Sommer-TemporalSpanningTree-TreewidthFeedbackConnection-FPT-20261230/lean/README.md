# Lean verification: temporal spanning tree finite combinatorial core

This package formalizes three major mathematical components of the treewidth + feedback connection number theorem of the accompanying paper, following Komusiewicz–Majumdar–Morawietz–Sommer arXiv:2612.39701v1. The exact source residual temporally acyclic bi-path uniqueness and source pivot lemma are credited and not formalized. The finite model and the scope of the proof are explicit.

## 1. Suffix CSP graph theorem

`TemporalSuffix.Legal` uses arbitrary vertices V, an actual adjacency predicate E, designated roots R, and a family of literal vertex lists P(x). Its three premises are exactly: each P(x) starts at x; P(x)=[x] iff x is a root; and when P(x)=x::y::l, E x y and P(y)=y::l. This last condition is the binary suffix consistency checked on adjacent variables (all parent edges are among E's edges).

The parent of x is the optional first vertex after x, and its rank is the literal length of P(x). The actual selected undirected edge relation is parent(x)=y or parent(y)=x. The main proved conclusions are:

* Parent edges strictly decrease rank by one. Roots have rank one and no parent. Every actual route is a chain of parent edges, has no repetitions, and reaches a designated root.
* Selected edges are footprint edges when E is symmetric. Repeated parent use in opposite directions is impossible. The last-root invariant proves that two vertices are connected by selected edges iff their terminal roots agree, and each connected component has exactly one designated root.
* The graph is acyclic: first show no nonempty finite vertex subset has two distinct selected neighbors for every vertex (choose a maximum rank), then explicitly derive the contradiction for any injective cyclic sequence of at least three vertices.
* For a finite vertex type, the actual set of undirected edges is the image of the nonroots under x↦{x,parent(x)}. This map is injective, so its cardinality is exactly n−r. `exact_unary_cost` proves the equality of the sum of arbitrary additive edge costs and the sum of selected nonroot unary costs, not a count approximation.
* For two distinct roots a,b and no other roots, adding the single undirected root edge gives a connected, acyclic graph with exactly n−1 edges. The forced edge was not selected; `contact_cost` proves exact cost equality including it. Connectivity uses genuine finite relational reachability (reflexive-transitive closure).

The actual labels/temporal connectivity across the pivot seam are prose in this graph theorem. The source pivot enumeration is not a Lean formalization.

## 2. Ordered feedback encoding and exact factorial domain cap

`TemporalFeedback.follows` is the exact walk endpoint predicate on lists of directed edges (vertex pairs). `BiAdmissible` contains actual early and late timestamp lists: each is linked to the very same edge list by `List.Forall₂` contact validity and early/late membership, with pairwise increasing/decreasing orders. Strict and nonstrict conventions instantiate the up/down predicates with < and >, or ≤ and ≥, respectively.

Subwalk closure of this literal bi-admissible predicate is proved. For any Boolean feedback-edge marker F and an admissibility predicate closed under contiguous subwalks, `GapUnique F Good` is the **explicit premise** that two admissible F-free walks having the same endpoints coincide. In the paper this premise is applied to simple paths via the source temporally acyclic uniqueness argument. The supplement Simple.lean below makes that restriction literal; the premise's derivation from temporal cycle exclusion is not formalized.

Given this premise, `filter_code_injective_of_gap_unique` proves actual injectivity of the ordered marked-edge list among admissible paths with fixed endpoints. The proof splits at the first marked edge, verifies matching gap endpoints and closure, and recursively identifies all gaps. This handles the literal list, not an assumed injectivity relation.

The exact domain cardinal is verified separately: the type of codes with k labelled feedback edges is

    Σ j : Fin(k+1), (Fin j ↪ Fin k) × (Fin j → Bool),

whose cardinal is proved to be sum_{j=0}^k 2^j k!/(k−j)!. Arbitrary lists of oriented feedback tokens with no repeated underlying token are actually encoded into this finite type and decoded back; the code length bound follows from injection. `finite_feedback_path_bound` injects any finite path family with fixed endpoints into that type given token injectivity on marked edges and distinct underlying marked tokens. These are explicit properties of a simple-path encoding; no assumption of the desired cardinality is made.

`finite_feedback_two_root_bound` and `temporal_bipath_domain_bound` prove the precise two-root bound

    2 * sum_{j=0}^k 2^j k!/(k−j)!.

The original BiAdmissible-only specialization uses uniqueness of all admissible F-free walks, a stronger premise than the source's simple-path uniqueness. The supplement below gives the exact simple-path specialization.

## 3. Simple.lean: exact simple-route specialization

The supplementary module defines `SimpleBiAdmissible` by requiring both literal BiAdmissible labels and an edge-list walk with no repeated vertices. It proves this property is closed under contiguous subwalks and that simplicity is independent of the choice of endpoints of the walk. It then applies the general exact counting theorem with residual uniqueness **only for simple bi-admissible paths**, not all walks. This matches the source acyclic uniqueness premise.

The final theorem `simple_bipath_bound_auto_tokens` further proves that the ordered underlying feedback token list has no repeats from actual route simplicity: if two marked oriented edges carry the same underlying token, the input token enumeration must identify the same unordered endpoint pair, and if their full oriented tokens coincide they must be the same directed pair. Distinctness of marked indices is therefore a derived property, not a cardinality assumption. The theorem proves the full stated two-root factorial domain size for simple bi-admissible paths, given the source residual simple-path uniqueness premise and the natural oriented token labeling. No claim about deriving temporal acyclicity or finding feedback sets is needed.

## 4. Actual label-preserving prefix loop erasure

The source feasibility test permits admissible walks and then deletes loops from the suffix while retaining the exact prescribed prefix. The formal proof includes:

* A sublist of a labelled edge list can be accompanied by a sublist of its timestamps, preserving every selected contact and the pairwise early/late inequalities.
* Every walk admits a simple endpoint-preserving sublist walk, by induction and suffix extraction at a repeated vertex.
* Every label-admissible walk therefore has a simple label-admissible subwalk with the same endpoints.
* `prefix_preserving_loop_erase` proves the exact prescribed-prefix assertion: a simple prefix a from x to z, and an admissible extension walk b from z to y avoiding all other prefix vertices, give a suffix sublist c such that a++c is simple, preserves a exactly, has endpoints x,y, and remains bi-admissible. No earlier prefix vertex is accidentally deleted.

The construction of the finite product-state reachability graph, dynamic programming and running time bounds remain prose. These proofs certify the central finite path counting, suffix consistency and loop-erasure mathematics; they do not alone establish every step of the full temporal spanning tree FPT result.

## Reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and its exact dependency manifest. After normal pinned dependency/cache preparation:

```bash
MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The combined script creates a fresh build directory, compiles Full.lean and Simple.lean, and independently imports each in Check.lean and CheckSimple.lean. It checks 62+8=70 proof reports in each source/importer pair, forbids warnings/errors and nonstandard axioms, and compares the exact reports. Pinned standalone source and supplement-body checks passed all 70 reports cleanly; separate independent module/importer replay is performed before release.
