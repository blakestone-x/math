# Single-exponential decision for polynomial product decomposition

An exact deterministic decision algorithm for Huang's equal-cardinality squarefree product-decomposition problem, in every field characteristic, using d^(O(n)) field operations rather than a generic system in quadratically many unknowns. It uses finite étale coordinate algebras and exact line-fiber size tests including in characteristic p. For finite coefficient fields the base-field transformation variant is also decided, with constructive recovery using standard randomized finite-field polynomial factorization.

- [Paper (PDF)](paper.pdf) · [TeX source](paper.tex)
- [Primary-source literature comparison](prior-art.md)
- [Independent mathematical audit](audit.md) · [Complementary audit](audit-second.md)
- [SHA-256 manifest](SHA256SUMS)

Original source: [Huang, IPL 181 (2023), 106344](https://arxiv.org/abs/2201.00653v1), p.1 Eq.1.1. Related later Jacobian reconstruction work credited; constant derivatives do not expose hidden axes by that method. The arithmetic bound is single exponential, not polynomial in the coefficient input. No claim about specific cryptosystems, arbitrary nonsquare systems, or the bit complexity of geometric reconstruction over a common splitting field. Historical priority remains provisional; internal audits are not external peer review or Lean verification.
