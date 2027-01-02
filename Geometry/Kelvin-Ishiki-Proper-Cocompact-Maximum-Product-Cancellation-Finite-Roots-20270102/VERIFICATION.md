# Verification and prior-art record

Date: 2027-01-02. Mathematical status: two independent internal cold audits passed on the complete frozen 15,871-byte candidate derivation, followed by manuscript assembly. No formal theorem prover or external expert review is claimed.

## Independent checks
- Matroid lane: full PASS on cocompact maximum-product cancellation with arbitrary proper K, finite roots, and the exact source-dependent uniform support estimate.
- Entropic lane: full PASS on the complete theorem, including product-compatible measures with common coefficients, marked threshold multiplication, Hausdorff and weak compactness, full support of limit measures, integrated logarithmic continuity, equality of support functions on the positive orthant, Rademacher selection, and the final simultaneous forward/inverse exhaustion.
- Root review of the theorem scope confirmed publication should explicitly require cocompact X and Y, with K arbitrary proper. The proof is not dependent on the earlier tentative finite-orbit mutual-embedding argument: it now obtains genuinely pointed common limits. The open-ball inclusions in the limiting compact subsets are retained so exhaustion is valid even when closed balls are not Hausdorff continuous in their centers.
- Source labels are checked against primary HTML: Lemma 8.9, Corollaries 8.10, 8.16, 8.17, equation (8.11), Corollary 8.27, Corollary 8.28, equations (8.7) and (8.8), Corollary 9.3, Proposition 9.4, Theorem 9.5 and Corollary 9.6. The new uniform positivity proof uses binary entropy mixing bounds with a uniform bound on the maximizing functional only for X/Y balls, not for the arbitrary common factor.

## Prior art and scope
Y. Ishiki, [arXiv:2612.05613v1](https://arxiv.org/html/2612.05613v1), December 3, 2026, Theorems 7.1–7.2, proves compact maximum-product cancellation and finite roots; Lytchak [arXiv:2610.00200v2](https://arxiv.org/abs/2610.00200v2) previously treated proper Euclidean products. The classical graph product factorization framework is also acknowledged; graph-metric special cases already implied by prior theory are not claimed as new.

Two exact repository predecessors were found by a full-tree screening (rather than index alone) and are explicitly credited:
- [Proper maximum-product aligned/pointed roots and compact/homogeneous common-factor cancellation](https://github.com/blakestone-x/math/tree/85902d1b3c5aec18f08ebd9cec93631228d6bb5e/Geometry/Ishiki-ProperMaximumProducts-PointedRoots-CompactHomogeneousCancellation-20261230), December 30, 2026. Complete TeX reviewed.
- [Proper compact-chain-component cancellation and roots for ℓp products](https://github.com/blakestone-x/math/tree/85902d1b3c5aec18f08ebd9cec93631228d6bb5e/Geometry/Ishiki-ProperMetricSpaces-CompactChainComponents-LpCancellationRoots-20261230), December 30, 2026. Includes proper ultrametrics.

At canonical main 85902d1b3c5aec18f08ebd9cec93631228d6bb5e, the current Kelvin index, both archive portions, both README archives, release index and README were screened. The relevant untruncated recursive path inventories contained Geometry 7507, Convex-Geometry 191, Metric-Geometry 225, Discrete-Geometry 376, Graph-Theory 5235, Topology 477 and Archive 20 entries. The two predecessors above were the relevant overlapping papers; neither settles cocompact unpointed maximum-product roots or arbitrary proper common-factor cancellation under the new hypothesis.

Rolling 90-day and unrestricted older literature searches included exact source identifier and author, "proper metric spaces maximum product cancellation", "proper cocompact maximum product metric space cancellation roots", "Ulam cocompact metric spaces maximum roots" and pointed maximum roots. Current primary paper, author listing, AI-assisted research registries and classical graph-product literature returned the credited compact, Euclidean, and graph results but no exact cocompact maximum-metric theorem. This screening does not prove external priority.

## Build
The eight-page PDF compiled twice with pdfTeX/LaTeX; the final log had no warnings or overfull boxes. Every page was rendered and visually inspected. Source and PDF hashes are in SHA256SUMS. Standard rebuild: run pdflatex paper.tex twice with the listed packages installed.

Independent final manuscript fidelity PASS, including corrected source labels and scope separation. Root verified all original hashes and visually inspected all eight pages.

Additional primary prior gate: Malone arXiv:0912.3471v1 (2009) establishes reducibility in the path-connected locally uniquely geodesic factor class, yielding cancellation/roots there. Credited in the final paper; not the general cocompact theorem.
