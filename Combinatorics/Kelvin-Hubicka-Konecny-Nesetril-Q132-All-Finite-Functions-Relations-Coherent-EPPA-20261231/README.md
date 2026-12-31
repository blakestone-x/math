# Coherent EPPA for finite structures with arbitrary functions and relations

Every finite structure in a finite language of arbitrary finitary relations and set-valued functions admits a finite coherent extension of its partial automorphisms between genuine function-closed substructures. The theorem includes partial and total single-valued functions of any arity.

This is a coherent strengthening of the long-standing binary-function EPPA question [HKN Question 13.2](https://arxiv.org/html/1902.03855v4), repeated as [HK survey Question 8.14](https://arxiv.org/html/2501.17293v5) in the October 31, 2025 postprint. The ordinary EPPA assertion is already a consequence of [Otto’s fully symmetric atlas theorem](https://arxiv.org/html/1709.00031v3), as we explicitly show and credit. The new construction gives a coherent choice using ordered, tagged valuation patterns on arbitrary finite relational closure spaces.

Applications include finite partial and complete quasigroups and loops, with arbitrary extra relations. This does not settle the stronger irreducible-faithful or locally tree-like results asked in HKN Question 13.1, or EPPA for arbitrary constrained classes.

## Files
- `paper.tex`: theorem, proof, ordinary prior implication, quasigroup and loop corollaries.
- `ordered-tagged-checker.js`: exact ordered-valuation transport and composition diagnostic.
- `binary-chart-checker.js`: literal chart orbit and output-gluing diagnostic over every two-element partial binary algebra.
- `VERIFICATION.md`: analyses, observed computational counts, and limitations.

Related construction prior: [Brenner–Hubička, Dec. 30, 2026](https://arxiv.org/abs/2612.48195v1), coherent EPPA for partial and complete Steiner triple systems. Classical Evans finite partial Latin-square embedding is credited in the quasigroup corollary. Our previous unexpanded closure-space extension is generalized here to arbitrary relational data, including repeated and empty supports.


[Compiled manuscript (PDF)](paper.pdf)

**Audited companion:** [Strong APA and ample generics for languages without nullary functions](Strong-APA-Fraisse-Ample-Generics/README.md).

**Audited companion:** [Finite nullary root: split quotient and generic restriction fibers](Finite-Nullary-Root-Split-Generic-Fibers/README.md).
