# Universal complete-condensation subsequences for uniformly drifting allocation paths

**Blake Stone — AI-assisted mathematical research** · December 23, 2026

[Proof PDF](universal-condensation-uniform-increment-paths.pdf) · [LaTeX](universal-condensation-uniform-increment-paths.tex) · [Independent internal audit](universal-condensation-uniform-increment-paths.audit.md)

Extension of the independently audited bounded-deviation allocation-ray theorem. For irregular weighted allocation systems with m(n)/n→λ>ν and lattice-feasible totals, this paper permits unbounded deviations from λn whenever the total path obeys uniform upper/lower increment bounds:

`λ_−(n−t)−C ≤ m(n)−m(t) ≤ λ_+(n−t)+C`, with λ_−>ν and finite λ_+.

On some increasing feasible subsequence Y_(1)/n→λ−ν and Y_(2)/n→0 in probability. This includes smooth sublinear perturbations of the density line, e.g. gcd-rounded λn−n^α with 0<α<1. This is a strictly broader partial result for Janson Problems 19.40 and 19.41, not an answer for arbitrary preassigned unbounded o(n) deviation paths without uniform increment control.

Primary source: [Janson, Probability Surveys 9 (2012)](https://www2.math.uu.se/~svantejs/papers/sj264.pdf). Mathematical method extends the companion bounded-deviation proof, replacing its exact linear walk by the moving totals. Novelty remains provisional; internal AI-assisted audit only, not external peer review or Lean certification.

Reproduce with TeX Live: `pdflatex universal-condensation-uniform-increment-paths.tex`.

