# Independent verification and provenance

## Exact mathematical audits
- Single-block all-odd-prime cyclic mixed-characteristic proof (7,847 bytes): independent Jordan and subsequent proof reviews full pass. Earlier Katz characteristic-three example directly confirmed through the 2023 Katz–Sridhar author-hosted primary paper, Example 4.5.
- Full all-odd-prime arbitrary defect, split cyclotomic filtration (10,711 bytes): independent Jordan and Matroid full pass; root reconstructed all steps. Checked all local Kummer bases, shifted finite étale algebras, exact Pascal congruences, derivative divisibility necessity, global Q-product sufficiency, primary contraction, split-uniformizer monomial-ideal intersection and minimal tensor resolution, and exact Tor persistence for arbitrary r.
- Complete mixed-characteristic classification, characteristic-two branch seeds and tame integral lifting (13,336 bytes): independent Jordan, Matroid and Entropic full pass, including quadratic shifted DVRs, both cyclic-four and elementary-four nonsquare residue computations, mixed/dihedral group laws, divisorial coefficient identities, stable unit-minor prefix ranks for tame phase modules, and mixed subgroup transfer.
- Final integrated manuscript (39,334 bytes): independent Jordan and Matroid mathematical fidelity FULL PASS. Final bookmark heading spelling change only; mathematical text unchanged.
- Diagnostic: replayed derivative-check.py, using Python standard library exact finite-field polynomial arithmetic; 267 exact multiblock products, 530 block-local Taylor checks, p=3,5,7,11 and r=1,2,3. It checks the constructive derivative-product identity only, not the full theorem. See derivative-check.log.

These are internal independent mathematical verifications, not external peer review or formal proof-assistant certification.

## Primary literature and novelty scope
- Roberts, Proc. AMS 78 (1980), 307–310, explicitly proves tame abelian theorem and gives nonregular UFD mixed2 quadratic and characteristic-zero degree-eight examples; DOI 10.1090/S0002-9939-1980-0553363-8.
- Maithani–Singh–Sridhar, arXiv:2511.19800v3, Question 2.5 specifically equal characteristic prime-degree; DOI 10.1090/proc/17803.
- Koh, J. Algebra 99 (1986), 310–323, Example 2.4, characteristic-three negative example, cyclic after passing to cyclotomic intermediate (see Katz–Sridhar arXiv:2403.04972, Example 5.2).
- Katz, Proc. AMS 127 (1999), 2601–2609, Example 3.10, earlier characteristic-three example reproduced in Katz–Sridhar, On the integral closure of radical towers in mixed characteristic, Example 4.5 (author-hosted primary PDF). Original Katz publisher full text not independently accessed.
- Sridhar, J. Algebra 582 (2021), 100–116, DOI 10.1016/j.jalgebra.2021.05.002, arXiv:2103.12023, Examples 2.12 (explicit unramified mixed2 biquadratic non-CM) and 4.8 (families). These are earlier failures and explicitly credited.
- Katz–Sridhar IMRN 2025 rnaf153 (arXiv:2403.04972), selected p-ramification and unramified regular-base hypotheses; Sridhar arXiv:2506.09072v2 (April 2026) Theorem 1.1 specifically concerns unramified pth-root extensions and related local-cohomology obstruction. The present wild constructions have ramified regular bases, even though the odd-prime extension is étale in codimension one over p.
- Miller–Moreno minimal nonabelian group solvability, André direct summand theorem, and previous equal-characteristic finite-group theorem cited explicitly.

Targeted rolling-90-day (October 4–January 2) and older searches for mixed-characteristic Galois normalization classification, cyclic prime and four-degree counterexamples, dihedral normalization, arbitrary depth defect and nonabelian group transfer found the credited predecessors, but did not identify the same full classification or exact arbitrary-defect theorem. No external priority established. Current canonical main 9c096e472d2ed29bd0d7ac78ad045fc0a653449d differs from the equal-characteristic predecessor 1ca91b2d5b2958127dc53cf968b928c54bdd14bc by eight commits and 94 changed paths; no matching MSS/mixed-characteristic classification path. The equal-characteristic predecessor explicitly excludes mixed characteristic.

## Build and scope
Exact 39,334-byte source, two clean pdfTeX/LaTeX passes, final 258,544-byte PDF with 11 pages. No compiler warnings, overfull or underfull boxes. All pages rendered; inspected contact-sheet layout, no clipping or overflow. Reproduce with two passes of pdflatex -interaction=nonstopmode -halt-on-error paper.tex, and python derivative-check.py. SHA256SUMS pins the manuscript, metadata and diagnostic.

The universal positives apply to arbitrary mixed-characteristic regular local rings. The negative construction is over excellent regular local rings essentially finite type over suitable Witt/cyclotomic DVRs, for every algebraically closed residue field and every exact integer defect r≥1. Unramified wild universal classification is not claimed. No external acceptance or mixed/equal generalization beyond the statements proved.
