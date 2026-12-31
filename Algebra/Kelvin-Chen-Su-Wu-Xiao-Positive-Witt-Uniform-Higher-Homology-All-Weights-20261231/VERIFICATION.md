# Verification

## Internal mathematical review

Two independent nonauthor analytic reviews passed on 31 December 2026. They checked the full relative Noetherian proof, including induction order for non-domain coefficient algebras, constant-shift normalization, algebraic degenerate-form filtrations, the denominator-cleared FKK operator identity, fixed-field comparison over the coefficient fraction field, finite scalar denominator clearing, principal Artin–Rees, and stabilization by a quotient with smaller base dimension/variable count. They also checked the diagonal adjoint density identification, equivariant CE differential, homotopically trivial Lie action on homology, finite graded support, internal grading in the Tor spectral sequence, determinantal strata, and the freely varying shift counterexample.

This is a proof publication with internal independent reconstruction, not a computational conjecture, Lean formalization, or externally peer-reviewed result. No finite numerical test is used to assert the universal result.

## Exact source and prior

- [Haibo Chen, Yucai Su, Henan Wu, Yukun Xiao, arXiv:2612.48643v1](https://arxiv.org/html/2612.48643v1), Theorem A and (1.2), and final Open questions section, specifically Higher homology. The source asks whether the graded homology supports for homological degree at least two can be uniformly bounded over the weights, and separately whether their bound is quadratic in the number of factors.
- [Boris Feigin, Alexei Kanel-Belov, Anton Khoroshkin, arXiv:2211.08510v4](https://arxiv.org/html/2211.08510v4), Lemmas 1.18, 2.8, 2.11, 2.13, 2.16, 2.17, Proposition 2.18, Theorem 2.3 and Theorem 5.1. The source supplies the field-level ingredients; Theorem 5.1 is fixed-module finite-dimensionality. The new result is the parameter-algebra version and its uniform specialization consequence.
- [Sam–Snowden–Tosteson, 2024](https://doi.org/10.1093/imrn/rnae139), adjacent Noetherianity of polynomial representations, not an assertion about arbitrary continuously varying density weights.

Rolling recent and historical searches found these exact and adjacent source results, but did not locate the relative parameter-algebra proof or the uniform all-weight higher-homology assertion. This is not a guarantee of historical priority.

## Delimitations

The uniform degree support is existential, not an effective estimate. The stronger quadratic asymptotic remains unproved. The relative theorem allows arbitrary coefficient-algebra-valued density weights but requires the additional shifts to remain fixed scalars; the one-variable counterexample explains why. Arbitrary nonintegral pairwise logarithmic twists are outside the proof. No result about the other open questions in Chen–Su–Wu–Xiao is asserted.

