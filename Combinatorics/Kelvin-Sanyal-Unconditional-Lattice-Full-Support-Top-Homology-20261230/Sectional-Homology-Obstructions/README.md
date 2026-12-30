# Failure of sectional homology inheritance in unconditional Cohen–Macaulay lattices

Two constructions show that the topology of fixed sections cannot be inferred from ambient Cohen–Macaulayness:

- For every dimension d≥3 and any prescribed proper coordinate section of dimension at least one, an unconditional lattice that is Cohen–Macaulay over every field can have a fixed section consisting of a spherical component and an inflated copy of any prescribed finite pure complex of the corresponding dimension. The inflated part retracts onto that complex.
- In every d≥3 there is an unconditional all-field Cohen–Macaulay lattice in which **every proper coordinate section of dimension at least one** retracts, up to subdivision, onto a discrete set of 2|J| points; all these sections have zero top homology.

These specific examples have every support type and hence do not themselves disprove Sanyal Questions 7.1 or 7.2. They demonstrate the failure of two possible intermediate inheritance assertions. No general cardinality claim is made.

Primary source: [R. Sanyal, Unconditional Lattices, arXiv:2612.45590v1](https://arxiv.org/abs/2612.45590), Definition 1.3, Theorem 2.1, §6 and Questions 7.1–7.2. Classical inflation, including its homotopy and Cohen–Macaulay properties, appears in [Björner–Wachs–Welker, Poset fiber theorems](https://doi.org/10.1090/S0002-9947-04-03496-8), Theorem 6.2 and Corollary 6.4. Sanyal's singleton-labelled octahedralization is prior. The constructions here use multi-coordinate labels, private simplex attachments, and rank-padding.

## Files

- manuscript.tex: two general construction proofs.
- VERIFICATION.md: analytical review and exact diagnostic scope.
- verify-d3.mjs: independent exact finite diagnostic, requiring only Node.js: `node verify-d3.mjs`.

Research manuscript, not external peer review.

For the separate negative resolution of Question 7.2, see [the all-dimensional counterexample](../Question72-Counterexample/README.md).
