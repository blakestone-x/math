# Hurwitz coefficient truncations: digitwise socles, Frobenius criteria, and corrections

**Status:** Independently checked by two mathematical reviewers, with exact arithmetic companion checks. Research note, not an externally refereed publication.

The finite Hurwitz coefficient ring with n coefficients is not generally the principal quotient of its polynomial algebra. We distinguish these two constructions and give precise corrections to specific statements in [Danchev–Karamali–Hosseinnezhad–Hasanzadeh (2025), arXiv:2507.14930v1](https://arxiv.org/abs/2507.14930v1) and [Gao–Yu (2026), arXiv:2612.44774v1](https://arxiv.org/abs/2612.44774v1).

## Main results
- Over a commutative Artinian base with a positive-characteristic residue field, quotienting by the single coefficient monomial e_n (or ordinary power e_1^n) is not Artinian. The actual finite matrix ring is the quotient by *all* coefficient terms of degree at least n.
- An exact socle formula applies to arbitrary unital associative bases. Over a commutative Artinian local base of residue characteristic p>0, the type of the finite ring equals the type of the base times the number of nonzero base-p digits of n. For example, both e_1 and e_2 lie in the socle of the genuine three-coefficient ring over F_2, contrary to the last-coefficient-only description.
- For every commutative base, the relative Frobenius condition for the coefficient truncation is exactly that n have one nonzero digit in every positive residue-characteristic base. The corresponding Artinian Gorenstein and quasi-hereditary classifications follow.
- Restriction and inflation are not biadjoint as asserted. The correct triple uses induction and coinduction. Over a characteristic-zero field, the dual numbers disprove the quasi-hereditary equivalence and the claimed singularity-category inflation; the same example disproves both Hom adjunctions.

## Important scope limitations
Gorenstein-projective **object** preservation for the genuine two-coefficient ring is valid, by the earlier Frobenius-extension results of Ren ([1707.05885](https://arxiv.org/abs/1707.05885), [1801.07305v4](https://arxiv.org/abs/1801.07305v4)). Inflation does not preserve projectives, so the claimed stable functor and its adjunction fail. The ordinary Gorenstein and dominant-dimension conclusions for the genuine two-coefficient ring over the commutative Artin base remain valid, as do Gao–Yu's independently formulated differential-module results in Sections 5–6. The actual finite-ring radical formula in the older paper remains valid. We do not claim classical Lucas, Frobenius-extension or relative singularity mechanisms are original.

## Files and verification
- manuscript.tex: complete proofs and primary references.
- checker.js: direct Pascal-product test over 11 prime fields, 1,650 (p,n) pairs; 6,187,225 products, 3,636 socle-degree occurrences, 233 Frobenius cases.
- mixed-characteristic checker: independent 420 fixtures, 24,570 coefficients, 278,460 annihilation products, 7,560 top trace entries.
- Two independent review receipts document the analytic arguments; the second review was analytic-only. All checks passed. Counts describe separate diagnostics, not a proof by finite verification.

Run the JavaScript checkers using Node.js. No external dependencies. The proof is mathematical and valid in the precise stated scope without the diagnostic scans.
