# Verification record

Date: 2027-01-02. Status: independent internal mathematical checks completed; external expert review and priority remain provisional.

## Proof checks

Two independent reviewers (Jordan and Matroid lanes) reconstructed and passed the full original all-dimensional theorem package (17,057-byte frozen derivation). In particular they checked the differentiability equivalence both ways, the rank-two gradient argument and Sard parameter submersion, exact signed-permutation quotient and closure patterns, and applicability of Indrei's area-weighted stability estimate after perimeter normalization and a positive area lower bound.

Both reviewers separately checked the sharper κ^−1 lower bound via factoring H^(1/2), the family H_K = I + K u_K u_K^T realizing the sharp inverse-conditioning order, and the orthotope regularity and sign-orbit assertions. The rational-ratio assumption is essential for the cyclotomic divisibility and prime-power periodicity criterion. Independently checked all-dimensional edge cases include n=3, simultaneously zero generators, parallel generator pairs, near-regular degeneracy exclusion, and frame gauge invariance. Root also independently checked this conditioning refinement. The manuscript retains no claim of exact irregular multiplicity or global finiteness of arbitrary critical points.

These are prose proof audits, not formal proof or an empirical numerical demonstration.

## Prior-art and duplication gate

Primary latest source: Mee Seong Im, [arXiv:2612.27182v2](https://arxiv.org/html/2612.27182v2), 19 December 2026, Theorems 2.2, 3.1, 3.4, 4.3 explicitly in dimension three. Earlier [Adukoori et al., arXiv:2612.27117v1](https://arxiv.org/html/2612.27117v1) also concerns dimension three. We credit them rather than claim novelty there.

The polygonal quantitative input is E. Indrei, [arXiv:1502.05978v1](https://arxiv.org/html/1502.05978v1), Theorem 1.1 (also Proc. Amer. Math. Soc. 144 (2016), 3115–3122); its area-weighted central-angle variance is used exactly as stated. Adjacent projection-volume and unrestricted-zonotope extremal work is credited: Chakerian–Filliman, Studia Sci. Math. Hungar. 21 (1986), 103–110; [Ivanov, arXiv:1804.10055v3](https://arxiv.org/abs/1804.10055); [Joós–Lángi, arXiv:2206.03204](https://arxiv.org/abs/2206.03204), Mathematika 69 (2023), 508–534.

Rolling prior searches (90 days and unrestricted older sources) included exact source identifier, author/source title, "roundest shadows dimension", "arbitrary parallelotope planar projection isoperimetric quotient local maximum", "regular 2n-gon projection cube", and "generic unique maximizing projection". No exact all-dimensional generalization found; this is not a proof of originality.

Latest canonical repository checked before freezing: commit 3894ac2fee2f461827d49c32c8e6c6e6199376f0. Recursive untruncated path inventories: Geometry 7507, Convex-Geometry 185, Metric-Geometry 225, Discrete-Geometry 376, Archive 20 entries. No matching title/author/objective paths under the screened terms (Adukoori, roundest, sheared box, parallelotope, zonogon isoperimetry, cube shadow). Repository screening is a duplicate-avoidance check, not external priority certification.

## Build

The nine-page paper was compiled twice with pdfTeX/LaTeX and standard AMS fonts and packages. Final log contained no warnings or overfull boxes. Every page was rendered and inspected via a contact sheet. Source/PDF hashes are in SHA256SUMS. Standard rebuild: run pdflatex paper.tex twice in a LaTeX distribution containing the listed packages.

Independent final fidelity of the exact 31,007-byte source passed, including sharp conditioning and orthotope refinements. Parent verified all four initial hashes and visually inspected the nine-page PDF.
