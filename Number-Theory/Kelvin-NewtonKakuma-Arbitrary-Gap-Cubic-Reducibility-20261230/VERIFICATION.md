# Verification and priority

AI-assisted independent research, December 30, 2026. Two internal independent analytic reviews reconstructed all components: rational-root parametrization and exact resultant bound, low-genus collision curve and nonrational deck transformations, bounded-variation cusp reduction and Hurwitz partial sums, primitive Möbius inversion, negative secondary sign and equal-gap coefficient.

## Supplemental exact diagnostics

- [Author checker](checker.js): 724 primitive gap triples; 555,308 coprime input pairs; exact resultant divisibility, residue gcd and positive reduced cubic root checks; 42 duplicate coefficient-pair hits.
- [First independent checker](referee-checker.js): 192 triples (including nonprimitive), 76,608 coprime input pairs; 64,201 positive root checks, 12,407 nonpositive exclusions, seven duplicate hits.
- [Second independent checker](independent-checker.js): nine fixed gap triples, 26,883 coprime input pairs, 24,535 positive reduced root checks, four duplicate hits, 1,145,568 primitive residue checks under the unit −1. All passed.

Run the scripts with Node.js. The counts refer to separate fixture sets, not disjoint theorems or unique mathematical cases. Finite diagnostics corroborate the proof; they do not certify the asymptotic. No numerical fitting was used.

## Dated priority and scope

Latest primary source arXiv:2612.41619v1 checked December 30, 2026, Theorems 2 and 7, Section 9 and the final open questions. Rolling 90-day and earlier searches for exact source, arbitrary positive gap cubic reducibility, binary form representations, lattice cusp and Hurwitz zeta secondary correction located earlier source equal-gap leading term and classical ingredients, not an exact equivalent two-term all-gap theorem. Exact repository main commit 4c25638970b9bc401963fecc2fdb7dc1e0d1161c and changed paths since 28ccb093 were checked, source and author queries negative. Stewart–Xiao arXiv:1605.03427 general representation uniqueness is credited and not used as a new result. Bounded search does not certify universal novelty.

The new contribution is the all-fixed-gap two-term theorem, explicit strictly negative second coefficient and collision handling. Equal-gap multiplicity at least six remains open; no unboundedness claim. No external peer review or formal kernel verification.

