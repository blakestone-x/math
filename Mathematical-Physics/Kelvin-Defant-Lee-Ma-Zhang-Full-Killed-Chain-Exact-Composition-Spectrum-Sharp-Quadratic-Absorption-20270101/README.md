# Exact spectra and sharp quadratic absorption for the full long-range swap killed chain

A source-relative strengthening of [Defant–Lee–Ma–Zhang, arXiv:2612.50859v1](https://arxiv.org/html/2612.50859v1), 31 December 2026. Their full auxiliary killed matrix (P_m) has (m) interior marker levels and (m+1) active letters. Their sharp spectral theorem concerns the distinct terminal return operators, while their full-chain absorption bound is exponentially weak and they expressly leave sharp absorption times unaddressed.

This manuscript establishes:

1. **Exact full (P_m) characteristic polynomial** for every active composition and parameter: a product of carrier/background interval factors, each a weighted path-matching polynomial.
2. **Sharp full-matrix spectral radius:** at most (cos(pi/(m+1))), attained on unbiased monochrome compositions. The only additional equality type for (mge2) is odd (mge3) with (m) copies of an unbiased carrier and one strictly larger species.
3. **Uniform sharp-order killing time:** mean (O(m^2)), exponential survival on the (m^2) scale, and fundamental-matrix row-sum norm (O(m^2)), uniformly in species count and biases; deterministic distinct-sector maximum exactly (m(m+1)/2).
4. **Exact radius of each fixed composition** by a scalar monotone Perron equation on a weighted decision path; all larger letters are optimally concentrated into one central gap.

All claims concern the source's discrete auxiliary collision chain, not a continuous-time particle-generator spectrum, Bethe completeness, or exact maximizing mean over repeated species.

Files:
- paper.tex, paper.pdf: complete proof and article.
- checker.py, checker-output.txt: exact 168 characteristic-polynomial comparisons, 2,466 total state dimensions.
- central.py, central-output.txt: exact fixed-composition largest positive real root and universal equality checks on all 168 fixtures; 51 equality fixtures; imports checker.py.
- distinct.js, distinct-output.txt: every distinct-permutation marker state through (m=8), 3,219,686 states.
- VERIFICATION.md: source/precedent gate, dual proof reviews and diagnostic details.

This is mathematical research with independent AI proof checks, not an external peer-reviewed result or an absolute-priority claim.
