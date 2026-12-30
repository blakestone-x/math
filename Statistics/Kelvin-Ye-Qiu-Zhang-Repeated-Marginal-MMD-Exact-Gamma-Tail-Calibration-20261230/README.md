# Repeated-marginal MMD: moment qualification and exact high-confidence calibration exponent

This note concerns [Ye–Qiu–Zhang, arXiv:2612.46642v1](https://arxiv.org/html/2612.46642v1), specifically Theorems 1–3 and equations (8)–(12).

* Their null square-integrability hypothesis alone does not ensure existence of the third cumulant under the integrable-law convention for characteristic kernels. An explicit matched-pair counterexample has undefined third moment at every sample size; an absolute cubic kernel moment repairs the finite-sample formula. Their bounded-kernel results are unaffected.
* For the nonzero limiting spectrum, the three-cumulant matched gamma is exact iff the positive eigenvalues are equal. Otherwise the true limiting rejection probability at the gamma upper-alpha threshold satisfies **log(size)/log(alpha) → (sum λ³)/(max λ · sum λ²) < 1** as alpha tends to zero. Relative over-rejection diverges in this iterated limit. Every finite positive spectral shape up to a common factor occurs for bounded delta kernels with equal repeated marginals, so the exponent may approach zero.
* The source explicitly proposes an approximation. This note asserts neither a simultaneous sample-size/tail limit nor the sign of error at an ordinary significance level such as 5%. The classical largest-eigenvalue tail result of Zolotarev (1961) and related gamma approximations are prior; the result is a targeted application to this repeated-marginal test. Direct spectral mixture estimation is also prior (Koltchinskii–Giné, Seri).

[Manuscript (TeX)](manuscript.tex) · [Verification](VERIFICATION.md)

Two independent analytic reviews passed. No experimental, external acceptance or absolute priority claim.
