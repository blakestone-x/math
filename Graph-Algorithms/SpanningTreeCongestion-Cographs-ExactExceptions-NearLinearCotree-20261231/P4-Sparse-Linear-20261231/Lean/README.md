# Spanning-tree congestion on cographs in Lean 4

**31 December 2026** · [Cograph paper](../../Cograph-STC.pdf) · [Extension to P₄-sparse graphs](../P4-Sparse-STC.pdf) · [Clean check](run.log)

## Statement

The main result is [Congestion.concrete_classification](Rooted.lean). Take a symmetric, irreflexive relation E on a vertex type with a complete, duplicate-free list U and a connected cotree. A connected cotree here is a single vertex or a complete join of two nonempty cotrees, up to permutation. Cotrees are built by disjoint unions and complete joins.

* Outside the two-hub form, for every integer threshold k there is a spanning tree of congestion at most k if and only if a quasi-star satisfies that threshold.
* In the two-hub form, two nonadjacent vertices are joined to all of H, and H admits a partition into two nonempty anticomplete sets. The unrestricted optimum is |H|. The quasi-star optimum is |H| plus the minimum degree within H. This covers ties when H has an isolated vertex.

The first clause compares feasibility. For a singleton with no edges, both predicates hold at every integer threshold. Use nonnegative thresholds for the usual value zero. [Examples.lean](Examples.lean) instantiates the second clause on two independent hubs joined to two disjoint edges and derives both exact optima, 4 and 5.

## What the kernel checks

[Rooted.lean](Rooted.lean) represents a rooted tree as a point or the attachment of a child tree to the root of a remaining tree. The vertex list must be a permutation of U. Thus no label occurs twice, and each attachment connects disjoint subtrees. Every rooted tree has this description by detaching one child at a time. The predicate `Rooted.valid` tests each attachment edge for adjacency and counts actual edges from the child subtree to the rest, including all vertices outside the current recursive call. The equivalence `concrete_iff` converts this explicit count to the internal feasibility predicate. It uses symmetry to account for the opposite direction.

[Structure.lean](Structure.lean) defines quasi-stars by single-vertex and two-vertex arms, allowing any list order. A pair uses the cut d(x) + d(y) − 2 and the outer leaf must meet its own degree bound. [Witness.lean](Witness.lean) proves the conversion to a tree. The reverse direction is a threshold-preserving existence statement and can change the center.

| Files | Proof obligation |
| --- | --- |
| Structure, Cuts | Degree and cut arithmetic, pairing, redistribution and branch replacement |
| Centroid, Cotree, Trees | Recursive layouts, branch localization, rerooting to obtain a centroid |
| Witness, Lower | Realizing arms, lower bounds, joins with a small side |
| Hubs | Upper and lower bounds for the two kinds of optimum |
| Classify, Main, Classification | Root cases, cotree restriction and selection of a small component |
| Rooted, Examples | Direct crossing counts and the six-vertex regression |

The theorem uses the rooted representation above. Equivalence with a separate mathlib SimpleGraph or path-routing implementation is outside this check. The P₄-sparse extension, the decomposition and running-time arguments, and the executable solvers remain subject to ordinary mathematical and software review. Structure includes some separate arithmetic lemmas for spiders. These cover only part of the extension. This is an AI-assisted repository release awaiting independent review.

## Reproduction

Install Lean 4.19.0 as pinned in lean-toolchain. Only the shipped standard library is needed. From this directory run

~~~bash
sha256sum -c MANIFEST.sha256
bash run.sh
~~~

The script copies sources to a fresh directory, compiles in dependency order with warnings fatal, and checks the printed axiom lists of the main results. The checked dependencies are propext, Classical.choice and Quot.sound. The [recorded run](run.log) includes the type of the internal classification and the concrete example. No cached project objects are required.

## A failed shortcut on compact cotrees

Restricting quasi-star centers to vertices of maximum degree can cost an unbounded additive error. [attack.py](attack.py) uses the parent folder's census and explicit matching routine to find the eight-vertex example in [attack.log](attack.log). Run it with Python 3.10 or later. The following argument generalizes that check and is separate from the Lean proof.

In the complete tripartite graph with part sizes 2, t, t for t ≥ 3, each maximum-degree center has degree 2t. Its unique nonneighbor must be paired with a vertex of degree t + 2. The pair costs 3t, attained by attaching all other vertices directly. A center in a large part can instead pair its t − 1 nonneighbors with distinct vertices of the other large part, at cost 2t + 2. Every quasi-star needs a pair and this is the smallest possible pair cost. The graph cannot be in the two-hub form since deleting any two vertices from a common part leaves a connected graph. The classification therefore gives unrestricted optimum 2t + 2. The loss is t − 2 and the ratio tends to 3/2.

The compact-input challenge is to process competing centers without repeated searches over thresholds. The family above rules out a single maximum-degree choice even with optimal pairing. The adjacency-list linear bound of the companion paper is unaffected.
