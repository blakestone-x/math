# Functional limit laws and exact variances for random walks resetting to their running maximum at diminishing rates

Blake Stone, December 23, 2026.

[Paper (PDF)](paper.pdf) · [LaTeX source](paper.tex)

This standalone manuscript addresses Can–Doan–Nguyen (2021), Remark 1.5(ii) and §4.2, for the original nearest-neighbor walk resetting only when below its running maximum. It establishes functional limit laws and exact asymptotic variance constants for both missing regimes.

- For reset probability \(r n^{-a}\), \(0<a<1\), the centered position and maximum converge jointly to the same Brownian motion with variance rate 1/2; both variance-to-time ratios converge to 1/2.
- For \(a=1\), the uncentered diffusively rescaled pair converges jointly in the Skorokhod J1 topology to Brownian motion with independent scale-invariant Poisson resetting to its running maximum. The limiting terminal law has an explicit stick-breaking description and exact first and second moments.
- The source's resetting-at-maximum convention is retained; a coupled idealized process is used only to establish the critical limit.

Three independent internal cold mathematical audits passed the exact final source. This is not human peer review or a formal Lean verification. Priority remains provisional; see [prior-work assessment](PRIOR-ART.md). See [audit 1](AUDIT-1.md), [audit 2](AUDIT-2.md), and [audit 3](AUDIT-3.md).

Reproduce checks: run `sha256sum -c SHA256SUMS`. Compile with standard LaTeX (pdflatex twice); the supplied PDF was visually checked across all eight pages. 
