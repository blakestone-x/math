# First missing hook of a uniform random partition

## Exact theorem
For a uniformly random partition of n, put b = sqrt(6n)/pi and L = log b. Its smallest missing positive hook length obeys

hmex = b L + (1 + o_P(1)) b log L / L.

In particular hmex/b - log b converges to zero in probability. This fixes the exact second-order coefficient, not just the leading scale. The stronger theorem controls the remainder by O_P(b/L), and gives an exponential limsup lower-tail bound for fixed scaled thresholds.

[Read the standalone manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex).

## Evidence and boundaries
The proof is analytical: independent Maya occupations, a two-dimensional Fourier conditioning bound, a geometric union estimate, and an adaptive reserved block combined with Janson/Harris and conditional second moments. The initial additive-scale concentration proof, refined second-order argument, and next-scale tightness theorem each passed two independent internal mathematical reconstructions. No Lean formalization or outside peer review is claimed. No exact fluctuation limit law is claimed.

Seyrek's [arXiv:2612.44384v1](https://arxiv.org/abs/2612.44384v1) introduces the statistic and its deterministic core-order/counting results. This is a new adjacent asymptotic question, not a purported solution of an explicit conjecture in that paper. Fixed-t hook count local limits (Bhowmik–Tsai), random t-cores (Ayyer–Sinha; Lulov–Pittel), deterministic prescribed hooksets (Keith–Nath), classical partition asymptotics and correlation inequalities are credited. Searches of recent and historical literature and direct research registries found no matching theorem; priority remains provisional.
