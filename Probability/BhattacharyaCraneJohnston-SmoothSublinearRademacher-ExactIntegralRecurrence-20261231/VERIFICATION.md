# Proof review and prior work

- Exact frozen proof before typesetting: 12,951 bytes, SHA256 `f4be23056c9fa486795fd9e1ee4413beccc946effe727ba19f2d48b6633fb08d`.
- Independent mathematical cold checks from three separate agents and director: all reconstructed the Fourier phase-span estimate (both small and large span), Gaussian cell integration, final-half bound, fixed-prefix Fourier minorant limit, conditional balanced-sign cluster argument, dyadic parity-separated hit-event correlations and martingale recurrence step without finding a mathematical gap.
- A reviewer noted that eventual smoothness permits arbitrary integrability behavior on an initial compact interval. Final statement explicitly takes the integral from any sufficiently large fixed lower endpoint. This is a precision correction, not a proof change.
- Manuscript compiled twice, five PDF pages, rendered and visually checked; no warnings or overfull text after final bibliography line-break adjustment.

## Source map

1. [Bhattacharya–Crane–Johnston, arXiv:2510.24568v2](https://arxiv.org/abs/2510.24568): Problem 1 asks growth conditions for recurrence/transience. Paragraph before Theorem 13 identifies real-power question; Theorem 13 gives a dichotomy when successive differences tend to zero. The source does not state the present integral criterion.
2. [DannyExperiments Q1600](https://github.com/DannyExperiments/rademacher-power-threshold/blob/main/proof/PROBLEM_AND_PROOF.md): actual proof establishes exact real-power threshold 1/4 inclusive, and explicitly supplies the Fourier short-block and first-hit balanced-sign cluster methods, credited in the manuscript. We generalize their estimates to logarithmic-derivative comparability and establish an exact dyadic hit-event criterion for arbitrary such envelopes.
3. [Our earlier December 25 work](https://github.com/blakestone-x/math/tree/4b246b3180eea17c0e0271de633fb15a68afb9c2/Probability/Bhattacharya-Crane-Johnston-Monotone-Rademacher-Exact-Block-Recurrence-20261225) treats integer-valued regular monotone blocks and explicitly credits Q1600; neither is claimed new here.

Exact author/source and topic searches, including recent literature, found no matching smooth sublinear integral classification. Exact WRS/AIRR source/name search was negative. Not a claim for arbitrary non-smooth or integer-rounded step sequences, nor a first resolution of the exact pure-power case.
