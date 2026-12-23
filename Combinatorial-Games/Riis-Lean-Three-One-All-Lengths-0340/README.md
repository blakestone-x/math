# Lean-verified Riis equal-length three-one cycle exclusion at every length

**Complete actual proposition, machine checked.** For every equal word length n, any three genuine independent p=1/16 Bernoulli patterns with exactly three ones cannot form a strict triangle. This covers all lengths, not merely a finite range or an asymptotic tail. It is one complete subcase of Riis Question 2, not an end-to-end Lean formalization of the full question.

- [Exact final theorem](full-three-one/RiisThreeFullActualFormal.lean) and [compiler/axiom report](full-three-one/author-compiler-receipt.txt).
- [Generic finite verifier, exact rank/score bridges, stronger tails](finite-verifier/README.md); [the complete finite and interval proof chain](full-three-one/README.md).
- [Previously published finite census inputs](../Riis-Lean-Finite-Census-Rank-Foundations-0310/README.md) and [infinite low-count theorem](../Riis-Lean-Three-One-Infinite-Tail-0305/README.md).

Pinned Lean 4.19.0 and Mathlib commit as specified in the build notes. Copy the relevant Lean files and prior dependencies into the same Lean workspace before ordered compilation. Concrete lists are kernel-checked and auxiliary generators are not trusted. Standard axioms only; no sorry, admit, or native_decide.

**Companion:** [Actual all-length two-one theorem](../Riis-Lean-Two-One-All-Lengths-0423/README.md) now compiled. These are complete stated common-composition subcases, not full Q2 formalization.

**Further Lean bridge:** [Unified low-count triangle reduction and higher-count catalog geometry](../Riis-Lean-Higher-Count-Catalog-Geometry-0433/README.md) establishes actual score/rank equivalences whenever the two residuals are listed. Exhaustive higher-count residual coverage and global tail still required.
