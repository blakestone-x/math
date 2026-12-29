# Exact geometric criteria for Hankel-Fourier effective rank

**Status:** Complete proof of two stated if-and-only-if theorems; two independent internal mathematical audits. Not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Internal audit](AUDIT.md)

For the half-grid Hankel window of Iosevich arXiv:2612.35941v1:

- Uniform arbitrary-amplitude comparability of effective rank and the Fourier ratio holds precisely for support families with bounded maximum cyclic consecutive-run length. The source already proved sufficiency; the converse uses a smooth frequency bump and a finite rank-one ramp nuclear-norm estimate.
- Uniform all-amplitude near-isometry holds precisely when the minimum cyclic odd gap diverges. A quantitative upper error of order 1/N+1/D and a sharp worst-case order 1/D over separated supports are established in the stated range. The source's equal-modulus phase criterion and two-frequency odd-gap calculations are prior.

No claim for generic Hankel windows, a sharp lower error for every individual support, or optimal run-length constants. Primary source, historical/24-month/90-day equivalent terms, own repository, and live WRS were checked December 29, 2026 with no exact matching converse theorem; priority is provisional.

Compile twice with pdfLaTeX. Source SHA-256 30152fe6a120220b28bfda5836660efc4a80cdbce7362871b5a48e41590a1e97; PDF SHA-256 15dd45ec36a85d4feceb971024ec64b390ca82102489592fdb1e102a37e9de0c. Five pages visually inspected.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/HankelRampGram/README.md). Actual finite ramp expansion, weighted Gram/polar inequalities and exact parity. 19 declarations; nuclear-norm and asymptotic conclusions remain prose.
