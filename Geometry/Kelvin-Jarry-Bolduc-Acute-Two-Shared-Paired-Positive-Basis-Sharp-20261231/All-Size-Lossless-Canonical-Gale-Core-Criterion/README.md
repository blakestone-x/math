# Lossless canonical Gale reduction for positive bases of every size

Companion to the established full-size (2n-2) and (2n-3) cases of the cosine-measure conjecture of Hare–Jarry-Bolduc–Planiden as restated in [Jarry-Bolduc, arXiv:2612.30920v1, Conjecture 2.6](https://arxiv.org/abs/2612.30920).

## Main statements

- Every unit positive basis of (n+k) directions is dominated in cosine measure by a genuine positive basis made of shifted regular simplex groups, with mutually perpendicular residual spaces. The replacement preserves the normalized Gale rows. Its squared inverse cosine measure is the **exact** maximum of an explicit convex quadratic over the central polar polytope, whose coordinate dimension is at most (n-k). This is not merely a lower bound for the original configuration.
- The class has a matrix-free description: shared unit directions and strict interior crossing vectors positively span the central space, and every shared direction is essential. No other constraints are needed for the canonical list to be a positive basis.
- A selected core whose crossing hull covers the entire central hull gives a sharp balanced-block bound when its dimension is divisible by its nullity, or when explicit positive shift penalties cover the integer rounding gap. Equality is classified in the divisible case.

The unrestricted balanced cone optimization for other sizes is still open. This is not an arbitrary spherical-covering theorem, nor a new claim for known direct-sum/shifted-simplex results.

## Reproduce

Compile `paper.tex` using `pdflatex paper.tex` twice for cross-references. All arguments are analytical; no numerical or computer-assisted step is needed. See `VERIFICATION.md` for audit scope.

## Primary prior

- [Jarry-Bolduc, arXiv:2612.30920v1](https://arxiv.org/abs/2612.30920), Conjecture 2.6 and size (2n-1).
- [Hare–Jarry-Bolduc–Planiden, arXiv:2112.08212](https://arxiv.org/abs/2112.08212), constrained orthogonally structured optimization.
- [Schoch, arXiv:2003.07023](https://arxiv.org/abs/2003.07023), normalized dependence/Gale and simplex decomposition.
- [Cornaz–Kerleau–Royer, arXiv:2411.08994v2](https://arxiv.org/abs/2411.08994v2), Theorems 5.2–5.4, critical-vector structural characterization, not necessarily Euclidean.
- [Evidence Press, DOI 10.5281/zenodo.24242263](https://doi.org/10.5281/zenodo.24242263), November 15, 2026, direct-sum and shifted convex-hull corner bounds.
- [Liu, Hexagon 2612.04835v1](https://hexagonmath.org/pdf/2612.04835v1), exact centered cone-volume trace, divisible covering case, (k=3), and asymptotic stability; earlier (k=2) credited therein to Böröczky–Wintsche.

Previous exact positive-basis cases: [full (2n-2) theorem](https://github.com/blakestone-x/math/tree/10388b5b5b88192830637efc3295d6bef41e9c4a/Geometry/Kelvin-Jarry-Bolduc-Acute-Two-Shared-Paired-Positive-Basis-Sharp-20261231/Full-Size-2n-Minus-Two-Sharp-Cosine-Measure), [full (2n-3) revision](https://github.com/blakestone-x/math/tree/e2f2e4c58ef0a7c3a96c96f617466857c708cbfb).