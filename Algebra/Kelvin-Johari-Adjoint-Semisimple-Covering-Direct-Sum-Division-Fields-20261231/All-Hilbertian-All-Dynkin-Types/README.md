# All Hilbertian fields, all Dynkin types: adjoint-semisimple automorphic coverings

A complete answer to the characteristic-zero Hilbertian-field case of [Johari Remark 4.14(v)](https://arxiv.org/abs/2612.48960v1): a finite-dimensional Lie algebra admits a proper adjoint-semisimple automorphic covering exactly when all its adjoints are semisimple and its center has dimension at least two. In that case every weak covering contains the full semisimple summand and the minimum proper covering dimension is its dimension plus one.

The proof combines maximal-rank rigidity from the [immutable direct-sum and division-field companion](https://github.com/blakestone-x/math/tree/7b53b5b4836faae4d8fc16a6a55a9a24dad2b82d/Algebra/Kelvin-Johari-Adjoint-Semisimple-Covering-Direct-Sum-Division-Fields-20261231) with [Rapinchuk's Proposition 9.1](https://arxiv.org/abs/2611.11631v1) on relative generic tori, a Galois/Weyl-group comparison, and strict chamber-count reduction for a proper root subsystem. It applies to all Dynkin types, including outer forms and non-absolutely-simple factors.

- [Manuscript](manuscript.pdf), [LaTeX](manuscript.tex)
- [Verification record](VERIFICATION.md)
- [Exact root-system sanity checker](checker.js), [output](checker-output.json)

Three independent mathematical audits passed. The prior generic-torus, Hilbert-specialization, and maximal-subfield results are credited. No claim for non-Hilbertian fields, positive characteristic, ordinary nonsemisimple coverings, or external priority.
