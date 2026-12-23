# Universal complete-condensation subsequences on bounded-deviation allocation rays

**Blake Stone — AI-assisted mathematical research** · December 23, 2026

[Proof PDF](universal-condensation-bounded-allocation-rays.pdf) · [LaTeX](universal-condensation-bounded-allocation-rays.tex) · [Independent internal audit](universal-condensation-bounded-allocation-rays.audit.md)

The preceding universal simply generated tree theorem extends to weighted balls-in-boxes at **every real density λ>ν**, with arbitrary feasible integer totals m(n) satisfying |m(n)−λn|≤C and the support-lattice condition. Both positive-radius and radius-zero irregular weight sequences are covered. There always exists an increasing sequence of feasible orders n_j on which Y_(1)/n_j→λ−ν and Y_(2)/n_j→0 in probability. No smoothness assumption on the weights is needed.

This gives a stronger form of the macroscopic-subsequence conclusion in Janson's Problems 19.40 and 19.41 whenever the allocation total path has bounded deviation. The exact tree theorem is included as a special case. It does **not** establish the claim for arbitrary preassigned paths with unbounded o(n) deviation, or complete condensation along every order.

Primary source: [Janson, Probability Surveys 9 (2012), Problems 19.40 and 19.41](https://www2.math.uu.se/~svantejs/papers/sj264.pdf). The proof replaces the tree-specific Dwass summation with a uniform late-occupation bound and uses a fixed filler system for exact lattice residuals. Prior author theorem on empirical degree multiplicity supplies the upper bound. Novelty remains provisional; audit is internal AI-assisted review, not external peer review or Lean certification.

Reproduce with a standard TeX Live installation: `pdflatex universal-condensation-bounded-allocation-rays.tex`.

