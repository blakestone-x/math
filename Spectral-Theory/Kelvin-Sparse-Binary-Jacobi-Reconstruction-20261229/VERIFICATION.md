# Verification and prior art

Independent reconstruction of the initial Laurent expansion and the strengthened formal-log proof, including connected-support bound, signs preventing cancellation, known-vertex updates, distinguishing singleton from adjacent-pair events by the signed next coefficient, and uniqueness against unrestricted integer competitors. The final theorem requires separation of only the actual singleton and adjacent-pair values, singleton/pair equality exclusions, and actual adjacent-pair uniqueness among all pairs; collisions between two nonadjacent pair sums are allowed. The union-bound bad fraction is O(k⁴/n), not O(k⁵/n).

Exact supplementary checks: direct transfer expansion for all 4,094 binary words through n=11; 1,012 normalized partition identities, 1,191 partial graphs and 2,382 coefficients; 35,955 exhaustive ordinary characteristic polynomials n≤30, k=2,3; strongest criterion 1,896 qualified words/948 spectral reversal fibres, no nonreversal competitor. Independent greedy reconstruction on 317 qualified paths (21 genuine nonedge-pair-sum collisions), 2,757 events and 389,234 exact coefficient scans, all passed. Finite checks supplement—not replace—the analytic theorem. No machine-formal proof of this work.

## Dated literature screen

Before assignment and prepublication, September 30–December 29, 2026 primary sources, current revisions and older terminology checked: binary Jacobi/path spectrum, sparse gap reconstruction, characteristic polynomial, cospectral words, isospectral diagonal, transfer matrix/continuant, connected logarithmic interaction. Current canonical main and catalog checked. 
- [Philip Weiss, MO 514920](https://mathoverflow.net/questions/514920), September 2026, exact original problem.
- [MO answer 515106](https://mathoverflow.net/a/515106), September 10, gives repeated-block/reversal coincidence families and count-deficit constructions, not a sparse uniqueness theorem.
- [Vamshi Jandhyala, October 10 v1](https://vamshij.com/research/binary-word-polynomials/), full source and current author page directly checked: block reversal/ratio criterion and finite census explains 805/822 through n=22 with 17 exceptions; full a_n conjectural. Their Lean components are prior, not this theorem.
- [Left to Solve MO-514920](https://lefttosolve.com/p/mo-514920): December 3 weaker Lean statement explicitly adjudicated December 17 as mis-stated relative to original question. Not a full prior resolution.
- Older general two-spectrum or mixed-data inverse Jacobi methods are different from the single spectrum and fixed unit off-diagonals here.

No exact same sparse reconstruction criterion was located; bounded search is not priority certification. General complex amplitudes, dense-sector asymptotic, and unrestricted coincidence classification are not addressed in this release.

Build: `pdflatex -interaction=nonstopmode -halt-on-error manuscript.tex` twice. Seven pages compiled, visually inspected, no undefined references or overfull warnings. Git PDF blob `5c8a7699e085e2727fd34704d84373c82d7dca53`.

## Complex companion verification — December 29, 2026

The support-budget arbitrary-amplitude expansion and reconstruction under separated gaps received two cold passes. Independent computation: 125 direct polynomial identities including complex and signed examples, 16 zero trace, 81 differing support budgets, 36 complete reconstructions and 564 isolated bands. For the minimum-gap degree-two criterion, two auditors independently simplified the argument to direct residual partition subtraction (no logarithm necessary). Tests cover signed/complex Gaussian-integer paths, tied batches, arbitrary known masks and label assignments. For the unrestricted-competitor generic theorem, two proof audits examined the anti-reflection central-band lemma, sparse finite difference interval, polynomial-image dimension and support-independent Zariski-open exceptions. Author 59,833 exact central-band checks, independent 6,930 and 20,680 checks, observed smallest magnitude ≤4 against proved sufficient band16. Exact tests supplement the analytic results. No claim of dense-competitor exclusion or non-generic uniqueness in the final theorem.

Root prepublication rolling 90-day Sept30–Dec29 search repeated with sparse complex Jacobi one-spectrum inverse/support minimality, discrete Schrödinger potential, generic reconstruction; exact primary Jandhyala Oct10 v1 verified again (fixed binary collision families, not the generic complex theorem). Mixed-data/two-spectra and Ambarzumian-type discrete free-operator methods are related older contexts but not this target-support criterion. Recent prescribed-spectrum resolvent studies (arXiv2611.09050) concern different objectives. No identical prior criterion located, no priority certification or external acceptance.

Complex-Sparse-Reconstruction.tex built twice, seven pages all visually checked, no undefined references or overfull warnings; PDF Git blob `f1b2f3197f26252fd025bed75b49a38276e4eebb`.
