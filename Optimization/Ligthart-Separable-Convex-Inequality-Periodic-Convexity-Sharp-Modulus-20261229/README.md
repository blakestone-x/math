# Periodic convexity for inequality integer programs: sharp uniform modulus

**Status:** Complete proof in the stated source convention; two independent internal mathematical audits of the base transfer and two of the enhanced modulus. Not externally peer-reviewed or formally verified in Lean. Novelty is provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Internal audit](AUDIT.md)

We answer the explicit inequality-form question in Ligthart, arXiv:2606.30330v2, §3.1: for separable convex integer minimization with n variables, arbitrarily many inequalities and integral coefficients bounded by Δ, a period can be chosen depending only on n and Δ, not the inequality count. Integer Helly (Doignon) reduces the Jensen test to at most 2^n rows, allowing a transfer from Ligthart's equality theorem. A sharpened slack-minor IDP and Graver estimate yields the logarithmic modulus bound in the manuscript, and the fixed-n growth Θ_n(Δ^n) as Δ→∞ is sharp using the source's previously established equality lower bound.

The result is a new scoped transfer/refinement of Ligthart's equality periodicity machinery, not a first general method or a claim for already solved two-stage optimization. Eisenbrand–Rothvoss arXiv:2501.02347 (SODA 2026) and Ligthart's stronger convex two-stage optimization results are prior; our independently derived optimization argument was withheld. The source's extended Jensen conventions and unbounded values are treated explicitly. The direct source, 90-day, 24-month, historical equivalent-term, WRS and repository checks found no equivalent inequality statement as of December 29, 2026; no absolute priority claim.

Compile twice with pdfLaTeX. Source SHA-256 a0e4d474ae6e9f7063316fcbd4d3a7692f785851b9c1dfd10a7daef4ee31b1be; PDF SHA-256 bc73c359d9c2d684b398770bb3a9a37c3574be1442e8a7f0281b263ec7ae8cd0. Five pages visually inspected.
