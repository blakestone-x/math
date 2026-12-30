# Verification

The theorem is analytical, not inferred from finite experiments.

- Author proof: explicit presentation, Jacobi and derivation verification, order-four anti-linear map, characteristic nilradical, filtered quotient calculation retaining arbitrary lift corrections, then the negative-index trace-form obstruction and direct matrix obstruction.
- Independent review 1: full reconstruction of the identities, filtered obstruction and both contradiction routes, with exact computation.
- Independent review 2: alternate conformal-orthogonal proof using the symmetric/skew parts of the mixed bracket and the direct relation [w,c]=-2z; yields P=dJ and P conjugate(P)=-|d|²I, incompatible with an involution.
- Independent review 3: independent reconstruction of the same direct algebraic obstruction, including shifted t lift and all characteristic-series corrections; exact BigInt identities checked.

Exact diagnostics:
- Author Gaussian-integer checker: 512 ordered Jacobi triples, 64 anti-bracket identities, 49 derivation identities, 8 anti-square identities.
- Independent referee Gaussian checker: 512 Jacobi, 64 anti, 8 anti-square identities.
- Independent referee BigInt checker: 512 Jacobi, 64 anti, 49 derivation, 8 anti-square identities.
All passed. These checks verify the presentation and self-conjugacy, whereas failure of a real form is proved analytically.

Source scope: MathOverflow 504334, Borovoi comment 5 December 2025, is a tentative general dimension-eight suggestion. De Medts arXiv:2610.13707v2 (6 December 2026) concerns nilpotent Lie algebras and is explicitly distinguished. Earlier Demarche and Borovoi–de Graaf–Guralnick ten-dimensional examples and Deré's question are credited. The Onishchik–Vinberg three-dimensional example with adjoint weights (1,2i) has no real form but is not self-conjugate, hence is not an earlier example of the phenomenon proved here. Existing restricted eight-dimensional solvable classifications do not by themselves settle the general question. No absolute priority guarantee or minimum-dimension claim is made.


Root independently replayed all three checker files exactly as published: author 512 Jacobi/64 anti/49 derivation/8 square; cold 512/64/8; fresh BigInt 512/64/49/8, all PASS. Counts deliberately overlap and are not summed. Root independently reconstructed the trace-form obstruction and checked raw brackets with a separate Python exact-integer-range diagnostic. Root compiled the final five-page PDF twice with pdfLaTeX without warnings/overflows and inspected all pages. Recent and older targeted primary/registry searches and current main found no identical prior in the sources inspected; priority remains provisional. All statements are restricted to explicit dimension-eight solvable example, not the minimum.
