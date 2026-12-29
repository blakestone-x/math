# Counterexample to generic Oxley–Wang uniqueness

A rank-25 complex-representable matroid on 28 elements has four irreducible realization components, all dimension 652, with different generic Oxley–Wang derived matroids. Two independently conjugated MacLane configurations are attached to a rigid rational projective grid. The latent concurrence of three lines differs by branch and is converted to circuit-vector dependence in the dual.

This disproves Dewar–Liwski–Lundqvist–Mohammadi Conjecture 5.5 (arXiv:2610.01854v1) and Freij-Hollanti–Jurrius–Kuznetsova Conjecture 45 (EJComb 30(2) P2.8, 2023; current arXiv:2206.06881 Conjecture 8.6). It does not claim a counterexample to the separate liftability Conjecture 3.9, nor smallest counterexample. Source Example 5.4 and historical Rybnikov conjugate-copy gluing are credited.

## Reproduction and review

- manuscript.pdf and manuscript.tex: complete proof including component rigidity and dimension.
- verify.py: Python 3 standard library only. Run `python3 verify.py` to check all 378 pairs and 3,276 triples in each of two explicit representations using integer arithmetic in Z[w], w²-w+1=0. It also checks line membership and exact determinant 6 vs 0.
- verification.txt: actual exact output.

Three separate internal mathematical audits independently reconstructed the geometry, duality, component dimension, and source scope; independent exact integer implementations included Z[sqrt(-3)] with doubled coordinates and JavaScript Z[w] over all four branches, confirming identical 201 collinear triples and distinct normal determinants. These are internal audits, not external peer review. Substantial AI assistance disclosed; external priority review remains provisional.

The finite certificate verifies labelled matroid equality and line membership; the source claims concerning genericity follow from the analytic proof, not the finite check alone.


**Follow-up:** [Generic liftability Conjecture 3.9 and the missing reverse implication](LiftabilityConj39/README.md) gives a separate counterexample via coloop/free extension; the original 28-element construction alone did not claim this.


**Family extension:** [Exponentially many generic types in connected matroids](ConnectedExponentialTypes/README.md) extends the counterexample mechanism to arbitrary k and both derived-matroid notions.


**Formal verification:** [Lean exact finite certificate](lean/README.md) checks the entire labelled configuration arithmetic in all four cases; full geometric rigidity and component arguments remain prose.
