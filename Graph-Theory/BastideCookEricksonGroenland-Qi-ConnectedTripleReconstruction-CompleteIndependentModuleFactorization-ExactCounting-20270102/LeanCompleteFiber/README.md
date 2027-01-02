# Connected-triple reconstruction: complete finite fiber theorem

Parent source: https://github.com/blakestone-x/math/blob/579dadefb2fe14d86a86cba40f480255eb029313/Graph-Theory/BastideCookEricksonGroenland-Qi-ConnectedTripleReconstruction-CompleteIndependentModuleFactorization-ExactCounting-20270102/proof.md

This package proves the full structural and exact counting content of Theorem 1, over actual Mathlib finite simple graphs on arbitrary vertex types, with the majority-of-adjacencies definition of distinct connected triples. Together with sibling LeanComponentStructure (exact source manifest SHA256 78f3635c978ed70fe4f1b2a2016060fdc6e11d67131d4d17d9a9668d6ba2c0e5), it proves:

- Maximal admissible modules are identical or disjoint, and every changed edge is internal to one.
- sameTriple_iff_blocks: two graphs have identical connected triples iff they agree on all external pairs and on the connected triples inside each maximal block.
- fiberEquiv: the actual subtype Fiber G of all labelled realizing simple graphs is equivalent to the dependent product of actual local simple-graph choices, with explicit restriction and glue maps and both inverse identities.
- matchingChoiceEquiv, antiChoiceEquiv, antiMatchingEquiv: local choices of matching and complement-of-matching blocks are precisely the corresponding matching graphs and have the same count.
- path_fiber_card_aux, path_choice_card: exactly two labelled paths in a four-vertex path block, by actual adjacency and all triples; no finite solver assumption.
- complete_exact_fiber_count: Nat.card (Fiber G) = product over all maximal blocks of blockCount G S. blockCount is 2 for a path block, otherwise the number of matching graphs on that block itself.
- matchingGraphs_card: this matching-graph count depends only on the number of vertices and equals matchingNumber (Nat.card V) defined on Fin.

The product count is actual finite-cardinality arithmetic, not a proxy. The classical telephone-number recurrence for matching counts, computational complexity and sampling algorithms remain prose; the exact bijection and counts themselves are formal. The equivalent twin/P4 uniqueness criterion is separate follow-up work.

Pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Use MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh. Default sibling LeanComponentStructure may be overridden by COMPONENT_ROOT. The script verifies exact source bytes, compiles each module independently, checks fresh-import reports and standard axioms.
