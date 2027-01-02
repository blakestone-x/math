# Verification record

Date: 2027-01-02. Mathematical status: two independent full internal cold audits (Matroid and Entropic lanes) passed the exact updated 10,687-byte complete candidate derivation. The companion manuscript is assembled with the same hypotheses and conclusion. This is not a machine-formalized proof or a claim of external acceptance.

## Mathematical receipts

Both reviewers passed the countable closure of centers under forward/inverse product isometry; the common entropy weights across all integer-radius compact balls and their products; additivity of the maximizing entropy values and the negative energy; the single finite energy bound extracted using nonpositive scores and small positive coefficients; the lower-mass/packing estimate; signature compactness and shared finite projections via support function differentiability; compact pointed-ball limits with full-support weak limits; and the final proper ultralimit reconstruction using open-radius inclusions and joint inverse-map exhaustion.

The manuscript makes the last compactness step explicit: standard pointed compact Gromov–Hausdorff precompactness at each integer radius and common compact realizations give an ordinary common diagonal subsequence of the pointed measured compact balls, before any nonprincipal ultrafilter is selected. Any ultralimit on that subsequence has these same compact ball ultralimits; their images contain the open balls and are contained in the closed balls of the global ultralimit. This avoids asserting ordinary pointed Gromov–Hausdorff convergence of every literal closed ball at exceptional radii. No consistency of the individual compact-ball isometries is assumed: the joint dense-set forward/inverse exhaustion establishes a global pointed isometry of the proper ultralimits.

This result does not prove unrestricted proper global isometry, cancellation, or finite-root uniqueness. It establishes a common proper unrescaled pointed local limit and simultaneous uniform ball covering bounds along selected sequences. The cocompact predecessor already proves global cancellation/roots in its stated cocompact class and is credited.

## Source and duplication gates

Essential prior: Yoshito Ishiki, [arXiv:2612.05613v1](https://arxiv.org/html/2612.05613v1), Dec 3, 2026. Its compact maximum-product cancellation/finite roots are not claimed as new. The current proof uses source Lemma 8.9, Corollaries 8.10, 8.16, 8.17, Eq. (8.11), Corollary 8.27, equations (8.7)–(8.8), Corollary 9.3, Proposition 9.4, Theorem 9.5 and Corollary 9.6 for the compatible compact probabilities and entropy estimates.

Adjacent prior is explicitly credited: Lytchak [arXiv:2610.00200v2](https://arxiv.org/abs/2610.00200v2) for proper Euclidean products, Malone [arXiv:0912.3471v1](https://arxiv.org/abs/0912.3471v1), 17 Dec 2009, Main Theorem (sup-metric isometries are reducible for finite products of nonpoint path-connected locally uniquely geodesic metric spaces), and standard compact metric geometry (Burago–Burago–Ivanov; Bridson–Haefliger).

Repository predecessors (Dec30), checked at immutable commit 85902d1b3c5aec18f08ebd9cec93631228d6bb5e:
- [Compact chain components, all ℓp products](https://github.com/blakestone-x/math/tree/85902d1b3c5aec18f08ebd9cec93631228d6bb5e/Geometry/Ishiki-ProperMetricSpaces-CompactChainComponents-LpCancellationRoots-20261230).
- [Aligned pointed proper maximum products; compact or homogeneous common factor](https://github.com/blakestone-x/math/tree/85902d1b3c5aec18f08ebd9cec93631228d6bb5e/Geometry/Ishiki-ProperMaximumProducts-PointedRoots-CompactHomogeneousCancellation-20261230).
- Kelvin Research, [cocompact maximum cancellation and finite roots](../paper.pdf), Jan 2, 2027, accompanying predecessor. It proves global isometry for proper cocompact X,Y, not arbitrary proper X,Y.

Full relevant canonical path inventories were screened before the cocompact predecessor, including Geometry 7507, Convex-Geometry 191, Metric-Geometry 225, Discrete-Geometry 376, Graph-Theory 5235, Topology 477 and Archive 20 entries at 85902d1b; all index archives also screened. Fresh Geometry path inventory at e4ccd5cc9ddef07e77f65ec4e3cca789f4315707 contained 7513 entries; exact Ishiki/cocompact/common-ultralimit path terms found no independent duplicate of this new companion. The earlier two Ishiki proper-space papers were identified by full path gate despite not appearing in Kelvin indexes and are credited.

Rolling 90-day and unrestricted older searches specifically for "Ulam pointed ultralimit metric product cancellation", "maximum product pointed Gromov cancellation metric spaces Ishiki", "metric product cancellation common pointed limit proper spaces", and "Ulam ultralimit product metric spaces isometric squares" returned the source compact theorem and standard ultralimit background, with no matching arbitrary-proper common-pointed-limit conclusion observed. This is not a proof of originality. External specialist review and priority remain provisional.

## Build

The PDF was compiled twice with pdfTeX/LaTeX, rendered and inspected on every page, and checked against SHA256SUMS. Standard rebuild: run pdflatex paper.tex twice.
