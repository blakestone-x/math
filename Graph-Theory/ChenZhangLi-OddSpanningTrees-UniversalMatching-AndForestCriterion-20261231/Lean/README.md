# Lean: the forced clique-matching parity-tree lemma

This package supplies an exact finite graph proof of the central clique lemma in the accompanying Chen–Zhang–Li odd spanning tree paper, including the exceptional two-vertex case.

## Model and theorem

An undirected finite graph is given by a vertex finset and a list of pairs (one orientation per edge). Degrees count both endpoints; `Walk` permits either orientation. `TreeOn` is the usual leaf-extension tree construction, proved to have connected walks, supported nonloop edges, no repetitions or reversed repetitions, exactly n−1 edges, and handshake identity. The final `SpanningTree` predicate explicitly requires those graph conditions, expressed by connectedness and n−1 edges rather than a separate acyclicity predicate. No external graph realization theorem is assumed.

Given a finite block set B and a Boolean function `paired`, the actual clique vertex set is the pairs (b,false) for all b and (b,true) for every paired b. The prescribed matching consists of the actual undirected edge joining these two vertices in each paired block (written in its canonical orientation). Every possible clique edge within this finite set is allowed, as in the source lemma. Any clique with a prescribed matching has this canonical labeling after relabeling its matching edges and unmatched vertices. That routine relabeling and the standard graph-theoretic characterization of trees as connected simple n−1-edge graphs are not separate formal statements.

Let left and right be the desired individual odd-degree indicators, with right=false on singleton blocks. For at least two blocks and even total odd cardinality, `clique_matching_iff` proves that there exists a literal spanning tree containing every prescribed matching edge and having these exact individual degree parities **if and only if** some block has exactly one odd vertex. This is precisely the source obstruction: the desired odd set cannot be a union of entire matching pairs (with no odd singleton). The individual right-degree constraint also applies to inactive vertices, on which degree is automatically zero by support. The single-block paired case, the two-vertex clique, is explicitly established by `unit_pair_iff`: both desired flags must be true.

## Components

* **OddCliqueTree (21 declarations)** constructs a finite tree realizing every positive integer degree list on any finite set of at least two vertices with sum 2n−2. The proof is a direct leaf-removal induction, rather than invoking Prüfer codes. It then constructs a block parity tree from the minimal positive degree list and even slack.
* **OddCliqueLift (44 declarations)** lifts each block edge to genuine endpoints, allocating exactly one incidence to the second endpoint iff required and all other incidences to the first. It inserts the forced matching, proves absence of loops/duplicate unoriented edges, geometric vertex count, edge count and connected walks, and the two individual parity conditions. Necessity independently uses an actual walk to another block, a crossing-edge incidence lower bound for each block, and the global degree sum. This gives the full finite matching lemma and its two-vertex exception.

The universal dominating-clique threshold for a general outside graph H, grafting and suppression across H-components, and the full forest-partition all-edge criterion in the paper remain prose. No algorithmic or complexity theorem is claimed formalized.

## Reproduction

Use Lean 4.30.0-rc1 (commit 714601ba) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies. Export MATHLIB_ROOT and LEAN_BIN and run `bash build.sh`. Fresh named module and separate fresh importer reports are checked for exact matching and standard Lean axioms only (propext, Classical.choice, Quot.sound, or fewer). No native decision, admitted theorem, or additional axiom is used. The finite two-vertex checks use ordinary kernel `decide`. The exact source hashes are in the builder.
