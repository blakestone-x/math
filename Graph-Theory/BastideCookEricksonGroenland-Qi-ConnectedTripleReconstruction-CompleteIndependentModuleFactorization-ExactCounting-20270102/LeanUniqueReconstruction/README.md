# Connected-triple reconstruction: full product formula and unique reconstruction criterion

Exact parent manuscript: https://github.com/blakestone-x/math/blob/579dadefb2fe14d86a86cba40f480255eb029313/Graph-Theory/BastideCookEricksonGroenland-Qi-ConnectedTripleReconstruction-CompleteIndependentModuleFactorization-ExactCounting-20270102/proof.md

Extends sibling LeanComponentStructure (manifest 78f3635c978ed70fe4f1b2a2016060fdc6e11d67131d4d17d9a9668d6ba2c0e5) and LeanCompleteFiber (manifest 95fefad622f4bca9e531015c3578f57e1ad7a44b117def4ae2b087eb02bd2fd6). With these dependencies, proves both the full structural/count content of Theorem 1 and the precise unique reconstruction Corollary 2.

The literal complete_matching_number_formula states that the cardinality of the actual fiber of simple graphs on V with identical connected triples is the product of 2 for P4 blocks, and matchingNumber (Nat.card S.val) for every other maximal admissible block, where matchingNumber n is the actual number of matching graphs on Fin n.

The literal unique_reconstruction_iff states, for arbitrary finite V and G : SimpleGraph V:
  Subsingleton (Fiber G) ↔ (¬∃ a b,Twins G a b) ∧ (¬∃ S,IsModule G S ∧ PathFourOn G S).
Twins are distinct vertices with identical outside neighborhoods. The proof constructs an actual nontrivial local choice for every maximal block (empty vs one-edge matching, complemented matching, or exactly two paths), uses the gluing equivalence to vary one block, and shows that every admissible matching/complement module contains twins and every twin pair is itself admissible.

The exact matching-number recurrence and algorithmic complexity implementation remain prose. No assumptions about graph connectivity beyond the literal local definitions, and no external mathematical axioms. Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Default sibling paths can be overridden using COMPONENT_ROOT and FIBER_ROOT; run pinned MATHLIB_ROOT and LEAN_BIN with bash build.sh.
