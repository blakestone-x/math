# A conceptual proof of reversibility for Grau Ribas's ring of order 2^14

An exact overlap criterion for truncated tensor algebras with rotation-invariant relations in the two highest degrees. Absence of decomposable tensors in the penultimate relation space suffices, including a family of alternating tensor relations over arbitrary fields. This gives the conceptual proof of reversibility of R14 sought in Remark 10.5 of [Grau Ribas’s paper](https://arxiv.org/abs/2612.46269), previously checked computationally.

[Read the paper](manuscript.pdf) · [LaTeX](manuscript.tex)

The criterion addresses the top-two homogeneous-degree case of Section 11(3), not arbitrary low-degree monomial relations or the minimum-order problem. R14 itself and its known order and failure of S2 are due to Grau Ribas.

**Formal proof:** [Lean 4 conceptual reversibility of the literal R14 source ring](Lean/README.md), including its exact two-sided ideal, quotient equivalence and order 2^14. The formal proof uses the graded nondecomposable-penultimate sufficient criterion rather than enumerating ring-element pairs.
