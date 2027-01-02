# Verification and priority scope

## Exact mathematical scope

Over any algebraically closed field, fix an admissible complete trace-branch profile of a prime affine PI algebra finite over its center. If it is the Azumaya profile, every realization has Loewy length 1; for any other profile, every integer length at least 2 is realized by an affine domain finite over its center. No bound for a fixed prescribed center is claimed.

## Proof checks

The Dreamer lead of 2027-01-02 was independently reconstructed and audited by the manuscript author, and root independently reconstructed the construction. Both reported **FULL mathematical PASS** on the candidate, including:

- the classical Artin/Brown–Yakimov full-degree/semisimple-fiber equivalence;
- matrix-unit splitting of Azumaya algebras over local Artinian jet bases, with compatible reduction;
- exact center of the pullback, finiteness, domain property and unchanged PI degree;
- residue separation by the distinct reduced characteristic-polynomial multiplicity rows, with no assertion that the coefficient ring generates the ambient center modulo nilpotent jet terms;
- finite centralizing extension from the trace ring to the ambient scalar extension, simple-module coverage by flat completion and idempotent lifting, and nilpotent residue kernel in each corresponding branch;
- the exact upper radical exponent by products of conductor elements and thickened-factor lifts;
- the exact lower exponent via a nonzero off-block conormal matrix entry, including the reduced case \(E=1\).

A fresh independent cold reviewer (Jordan) inspected the exact final local manuscript and rendered PDF and reported FULL PASS, with no substantive changes needed. No formal Lean proof or empirical claim is made. The proof uses no computational theorem-proving dependencies.

## Primary sources and prior boundary

- A. Braun, *An additivity principle for p.i. rings*, J. Algebra 96 (1985), 433–441, [DOI](https://doi.org/10.1016/0021-8693(85)90020-1), Proposition 4 proof Eq. (9): specialized reduced determinant factorization, as explicitly restated in Brown–Yakimov. The branchwise additivity principle is prior.
- K. A. Brown and M. T. Yakimov, *Azumaya loci and discriminant ideals*, Adv. Math. 340 (2018), 1219–1255, [DOI](https://doi.org/10.1016/j.aim.2018.10.024), [author manuscript](https://eprints.gla.ac.uk/171594/1/171594.pdf): Theorem 3.1(b)(i)–(vi), full-degree simple / central semisimple fiber / Azumaya equivalence, and Proposition 3.5(a), Eq. (3.13), full determinant specialization. Direct primary source inspected. Neither ingredient is new.
- Kelvin Research, [exact trace-branch multiplicity-profile predecessor, immutable 08674333abe251d44ce4bc552b3de0641374766e](https://github.com/blakestone-x/math/tree/08674333abe251d44ce4bc552b3de0641374766e/Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Exact-Trace-Branch-Multiplicity-Profile-Classification): admissibility classification, reduced pinch, arbitrary-characteristic Azumaya ambient domain are explicitly credited. This companion controls the nonsimple part of the full fiber and does not repeat those results as novelty.
- I. Burban and Y. Drozd, *Derived categories of nodal algebras*, J. Algebra 272 (2004), 46–94, [arXiv](https://arxiv.org/abs/math/0307060), direct paper §5; *Non-commutative nodal curves and derived tame algebras*, [arXiv:1805.05174v1](https://arxiv.org/html/1805.05174v1), Sections 3–4 and author PDF pp. 22–28. Classical conductor/order gluing, hereditary covers, and matrix block quotients. No claim of novelty for gluing.
- C. Procesi, *T-ideals of Cayley Hamilton algebras*, [published article](https://www.sciencedirect.com/science/article/abs/pii/S001935772100046X), Section 2.4.4: corresponding classical Artin/regular central-simple-fiber results for Cayley–Hamilton algebras.

Focused old and rolling 90-day (2026-10-03 to 2027-01-02) searches of prime PI central fibers, trace rings, conductor pullbacks, nilpotency indices, and Loewy spectra did not identify the exact fixed-profile radical-depth theorem. This is a search finding, not a priority certificate. The preceding main branch and current research lane snapshot identify radical structure as an open new follow-on; root is responsible for the final exact current-main/archive gate before publication.

## Rendering

The standalone source is 29,750 bytes, SHA-256 `44cf3c19d4725f535495db846dfa93ab5362eb5902b611ab9b4b8d3a86e0423d`. Two-pass local pdfTeX compiled successfully with no overfull, underfull, unresolved-reference, or error warnings; all eight pages were rendered in Poppler and visually inspected. The PDF is 226,875 bytes, SHA-256 `e6defa0b57241574fb31d0a1da6f6ae8fa43276a523e56d97cf26d51a5c97db3`.

No GitHub writes were performed by this manuscript author.

## Final coordinating independent review
Independent final reader Jordan checked the exact 29,750-byte source (hash above), every matrix-unit splitting, local completion injection, trace-center incidence and conormal lower and upper product argument, including E=1, one-column repeated representation, and characteristic two. FULL PASS, no substantive correction. Direct Brown–Yakimov v4 pp. 13–15 Proposition 3.5(a) cites Braun Proposition 4 and gives determinant identity (3.13); Theorem 3.1(b) classical Azumaya characterization verified. Root verified the full proof framework and fresh old/90-day searches (October 3–January 2), which returned adjacent PI radical theory and conductor results, no exact fixed-profile Loewy spectrum located. Live canonical main f62110bcabf13902b87582197a7f874c38663efc, nontruncated Algebra 3,638 paths and Archive 20; exact existing profile predecessor but no matching Loewy spectrum. External priority remains provisional. Independent final renderer confirmed eight pages and no clipping.
