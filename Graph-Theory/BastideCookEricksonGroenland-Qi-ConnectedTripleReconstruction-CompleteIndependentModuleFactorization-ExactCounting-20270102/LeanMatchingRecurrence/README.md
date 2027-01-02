# Exact telephone-number recurrence for labeled matching factors

Source manuscript: https://github.com/blakestone-x/math/blob/579dadefb2fe14d86a86cba40f480255eb029313/Graph-Theory/BastideCookEricksonGroenland-Qi-ConnectedTripleReconstruction-CompleteIndependentModuleFactorization-ExactCounting-20270102/proof.md

Companion to LeanComponentStructure and LeanCompleteFiber, exact source manifest hashes 78f3635c978ed70fe4f1b2a2016060fdc6e11d67131d4d17d9a9668d6ba2c0e5 and 95fefad622f4bca9e531015c3578f57e1ad7a44b117def4ae2b087eb02bd2fd6. The actual matching-number factor of Theorem 1 now has its full classical recurrence, not merely an abstract count.

The model MatchingGraphs V is the subtype of actual Mathlib simple graphs with every vertex adjacent to at most one other. matchingNumber n is Nat.card (MatchingGraphs (Fin n)). For arbitrary V and distinguished v, matchingSplitEquiv is an actual equivalence splitting all matching graphs into either v isolated and a matching on V minus v, or a chosen unique neighbor w and a matching on V minus v,w. The inverse attaches an actual isolated vertex or edge, with explicit restriction inverse theorems and injectivity/surjectivity.

matchingNumber_zero and matchingNumber_one prove a_0=a_1=1. matchingNumber_recurrence proves a_(n+2)=a_(n+1)+(n+1) a_n for every natural n, by exact cardinalities of the deleted vertex subtypes and sum/sigma cardinality. No counting formula is assumed. This closes the exact arithmetic factor in Theorem 1; computational complexity/sampling remain prose.

Pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run with MATHLIB_ROOT and LEAN_BIN; COMPONENT_ROOT and FIBER_ROOT override default sibling paths. Fresh source and import #print axioms reports are compared.
