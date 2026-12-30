# Central polynomial envelopes and robust local stability of sampled minimax approximation

Two questions in Section 6 of [Damelin–Werman, arXiv:2204.07949v5](https://arxiv.org/abs/2204.07949) (December 29, 2026) are addressed:

- **All-degree central envelope.** The central two-level polynomial uniquely realizes the unit-reference envelope for every degree on the mesh-ratio domain t ≥ m+1. The exact transition order for the full t > m range also follows from a strictly monotone binomial reciprocal mean.
- **Multiple-extremum sampled stability.** For every continuous real Chebyshev system on an interval and every function of positive best approximation error, the robust two-sided sampled Lipschitz limit equals the largest levelled-map norm of its continuous alternating references. The order matters: first refine the grids, then shrink the data ball. No arbitrary simultaneous shrinking regime is claimed.
- **Exact counterexample.** A piecewise-linear function with four extrema and dense grids omitting a single extremum has unperturbed sample-local constants 15/7, while the robust limit is at least 17/2. This shows why the robust statement cannot be replaced by the opposite order of limits.
- **Explicit sufficient radius.** A residual-level family of references yields a radius in terms of its maximal levelled-map norm and the ordinary grid errors, without an assumed falloff rate.

The earlier finite reference formulas and piecewise-linear projection, source low-degree central checks, single-alternant stability and first-exit radius argument are explicitly credited. Continuous local approximation constants have classical prior literature, including [Bartelt–Swetits (1994)](https://doi.org/10.1006/jath.1994.1048); novelty is not claimed for the continuous formula alone. The all-degree proof and the robust finite-grid extension are the stated contributions. The separate computation-free interior estimate and sharp second-gap question remain untreated.

[Compiled proof](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md). The proof is entirely analytical; compile LaTeX twice using pdflatex.
