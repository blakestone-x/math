# Verification

## Mathematical review

Both frozen component proofs received independent cold mathematical reviews. The arbitrary threshold audit reconstructed unique largest-gap confinement for all high-count words (including old separators used in later short cores), exact power cuts, orthogonal components, both radical identifications, inhomogeneous coefficient isolation, all-characteristic cancellation control, local nilpotence, the periodic bound on high-word counts, the doubling sum and exact cumulative asymptotic. The finite-height audit reconstructed the disjoint-alphabet extension, quotient identification, both inclusions of W, nilpotent-component indices, transfer of P=J and local nilpotence, exact successor height shift, and sparse growth budget at each finite level.

## Exact diagnostic

The V8 JavaScript checker produced:
```json
{"blocks":24,"high":5062,"power":57,"orth":5062,"low":17718,"hiBound":256,"lifts":4,"subtuples":582,"markerUnique":582,"liftPowers":73,"mismatches":0}
```
The first part builds literal finite words at thresholds 2–5, enumerates factor windows of length at most 64, verifies unique high-word components and exact largest gaps, explicit nonzero block power decompositions, low-gap constraints and per-block periodic complexity bounds. The second tests four finite extension fixtures with disjoint separator alphabets and explicit power splitting. These diagnostics do not test the infinite scheduling, arbitrary inhomogeneous coefficients, the exact asymptotic, or the infinite languages; their proofs are analytical.

## Sources and overlap screening

- Direct [Gubarev v1](https://arxiv.org/html/2612.50077v1), §3 Theorem 3.1, Proposition 3.3 and Corollary 3.5: t=2, quadratic growth, equal principal prime/Jacobson radicals and optimal dimension/generator bounds are prior. Section 4 nil algebra not reproduced.
- Direct [Chebotar–Lee–Puczyłowski (2010)](https://doi.org/10.1007/s00013-010-0172-7), p. 326 definitions, pp. 328–330 Theorem 5/Corollary 6 and Theorem 7, final questions p. 331. Two-generated affine successor examples are explicitly prior; the present finite-height conjunction does not assert a new unrestricted successor-height theorem.
- Direct [Beidar–Fong 1998](https://doi.org/10.1080/00927879808826384) abstract, older Belov–Gateva-Ivanova radical theory, Krempa–Okniński 2012 [author lecture](https://mat.polsl.pl/groups/docs/Krempa-2010.pdf) Theorem 4/Example 1, Smoktunowicz–Vishne 2006 are credited. No prior claim for Jacobson local nilpotence alone or all-field nonnilpotent Wedderburn radical alone.
- Recent 90-day searches (October 3, 2026 to January 1, 2027), older queries for exact arbitrary radical power thresholds, Baer heights, monomial radicals and GK dimension, author/source IDs, and the 2010 paper's citation index identified no exact matching conjunction.
- Canonical repository untruncated recursive relevant directories at `5d9ffb156a5a333e3ebad2a84fb87db33b300dea` (Algebra 3,462, Archive 20, Algebraic Geometry 472, Combinatorics 3,303, Algebraic Combinatorics 66, Operator Algebras 36, Mathematical Audits 39), plus coordinating catalog/coordination index, yielded no matching family. Only unrelated author-name hits.
- Independent full-text World Research State check of 14,457 versions returned zero exact Gubarev/source 2612+50077, Chebotar+Puczlowski, Baer+chain+termination, Baer+radical+transfinite and Baer+radical+monomial indexed results.

Priority remains provisional; mathematical reviews and the diagnostic are not external journal review. No external acceptance claim.

Exact final pooled source fidelity independently PASS; root added only typography stretch, pinned the transfinite prior link in README, built cleanly three times, visual inspection all eight pages. Final source SHA-256 `d1457058d38e5e9677c48ad7a8c009658d3914e6db7c9fd70c1f79451c9f6e6c`; PDF SHA-256 `6daec45f1193e0e5b6ad096027ca76713cc59208f3957e1c519481eb2208a5a7`. Both diagnostics executed, output byte-matched the frozen record. No external review claim.
