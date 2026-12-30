# Verification

## Scope
One fixed two-generator torsion-free group, derived length exactly three, recursively presented, residually a finite 2-group, polynomial-time word problem, c.e.-complete generalized torsion decision problem. Exact generalized order for the specified witness elements; no recursive bound on generalized order in word length.

This is not a finite ordinary presentation and makes no uniform claim on arbitrary recursively given groups.

## Independent mathematical checks
Two independent claim-first adversarial reconstructions of frozen proof 18544B passed on 30 December 2026. Both explicitly reviewed:
- The bilinear nilpotent group law, torsion-freeness, shift automorphism and two-generator presentation; exact derived-length witness with its unique largest-distance commutator coordinate.
- Delayed bounded halting simulation for the word problem with finite support, negative indices, bit lengths and polynomial-time complexity.
- The full generalized torsion subgroup criterion, augmentation, Laurent integral domain, nonidentity witness and exact cyclic minimum relation length; reduction from the halting set and no computable generalized-order bound.
- Residual finite 2-group models, class-two presentation with generator powers, rotation automorphism, inherited high-distance period relations, complementary circular distances and orientation, selection of cyclic length beyond all supported distances and relevant finite periods, and noncancellation in the selected central summand.

All conclusions hold for the explicitly constructed single group. No external expert review or Lean verification is claimed.

## Reproduction
Run `python3 verify.py` (standard library only). It uses a synthetic list of known finite or never-halting times, not an attempt to compute the true halting set. It evaluates the exact class-two collection model, compares full-period and bounded-support identity tests, checks small finite oriented quotient relations, and tests cyclic generalized-order telescoping. In the diagnostic midpoint circular-distance commutators are killed as a harmless further quotient. Results:
- 1,800 exact word/bounded-period comparisons.
- 1,653 finite quotient identity images, 1,249 nonidentity separations.
- 125 oriented inherited period relators.
- Exact finite-period telescoping and minimum-length checks passed.

The diagnostic supplements the proof; it is not the proof of undecidability or of the infinite claims.

## Literature
Hall (1954), p. 435, supplies the classical shift of a countable free class-two nilpotent group. Arzhantseva–Lafont–Minasyan, arXiv:1109.2225v2, Proposition 3.2, use central quotients of Hall's group to construct a group with decidable word problem and undecidable ordinary torsion, then use Clapham's embedding theorem. The exact author PDF was checked. Their construction introduces ordinary central torsion; our orbit-period identifications preserve free-abelian central coordinates and torsion-freeness. Dong and Bodart–Dong's semigroup algorithms are credited for the positive metabelian contrast. Garciarena–Noce's recent source studies decidability-relevant structural properties under a finite-generation condition on normal closures, not the negative theorem here.

## Build
Six-page PDF compiled twice with pdflatex, clean second pass, every page visually inspected.

Final independent priority review included the live World Research State catalogue (14,045 entries), exact source/GT/Hall/ALM terms, own repository and targeted current/historical generalized-torsion undecidability and word-problem searches. No exact orbital-period GT result was identified. The closest actual prior is the ordinary torsion theorem in ALM, credited above. The review is provisional, not a global priority guarantee.
