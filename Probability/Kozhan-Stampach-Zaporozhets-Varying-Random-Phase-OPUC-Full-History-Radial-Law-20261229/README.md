# Full-history zero laws for varying random-phase OPUC

**Status:** Complete proof of the stated random-phase theorems; two independent internal mathematical audits of all three proof packets passed. Not externally peer-reviewed or formally verified in Lean. Novelty is provisional.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

For varying Verblunsky coefficients with arbitrary predictable magnitudes and fresh conditionally uniform phases, the full magnitude history determines an explicit radial comparator. We prove expected Wasserstein error of order n^(-1/4) and almost-sure uniform error of order (log N/N)^(1/4) in compact linear degree ranges. Under the literal joint endpoint root-rate condition b, the possible radial limiting distributions are precisely those with logarithmic radius mean log b (including −∞ when b=0), even with zero macroscopic coefficient profile. Diagonal and near-diagonal convergence are equivalent.

This addresses the random-phase version of Kozhan–Štampach's Remark 22. He, WRS-P007466-v1 (December 12, 2026), already established deterministic endpoint-only nonuniqueness and identified the earlier-history issue. We do not claim the deterministic arbitrary-phase problem, sharp transport rate, or priority for the endpoint counterexample. The classical antecedents and the distinction from Zaporozhets' results are in the manuscript.

## Reproduction

Compile manuscript.tex twice with pdfLaTeX. Source SHA-256: cfc3bd553e46e57bf2b655c05e58ac27c93f0beea0c8a13ffde9c3f4461cbd15. PDF SHA-256: 8e12a2396890c2a802406a1348a69175bb8407728087a1d17ba72967bde62763. The eight-page manuscript compiled cleanly and was visually inspected. Primary literature and the recent 90-day window, repository duplicates, and live WRS were checked 2026-12-29. See [audit](AUDIT.md).

## Formal verification (scoped)

[Lean proof and reproduction](Lean/TropicalSchur/README.md). Actual deterministic tropical maximum formula, sorted radial comparator with zero radii and complex Schur quotient/log algebra. 23 declarations; stochastic Wasserstein and asymptotic statements remain prose.
