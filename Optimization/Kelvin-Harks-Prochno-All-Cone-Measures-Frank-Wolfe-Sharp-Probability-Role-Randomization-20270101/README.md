# Frank–Wolfe dynamics on all `ℓ_p` cone-measure polytopes

The source paper [Harks–Prochno, arXiv:2612.49211v1, Section 8](https://arxiv.org/html/2612.49211v1) asks whether its Gaussian Frank–Wolfe accuracy and all-window vertex-visit laws extend to cone measure. This manuscript gives the extension for every fixed 1≤p≤∞ and aspect ratio λ>2, with failure probability at most exp(−c d^(min(p,2)/2)).

* Every exact-oracle run has error O(min(k^(−1/2),√d/k)).
* Every vertex-oracle run has the matching pointwise lower estimate through k=d and the optimal order-√d Frank–Wolfe constant.
* All windows satisfy squared visit counts of order k+k²/d and distinct vertex counts of order min(k,d).
* The result also applies to iid symmetric log-concave scalar coordinate laws with failure probability exp(−c√d), improved by stronger dimension-free product concentration.

For p<2, the source's existing first-generator obstruction gives the matching unconditional probability exponent order. For p≥2 the full joint event has a classical Wendel obstruction. The separate conditional bounded-radius exponential estimate, arbitrary bounded-ratio pointwise lower, and transition profile questions are not addressed.

The proof uses Harks–Prochno's deterministic framework, Oymak–Tropp's prior robust orthant margin, the Adamczak–Litvak–Pajor–Tomczak-Jaegermann off-diagonal sparse Gram theorem, and Talagrand's product concentration. The role-randomization transfer is developed in the manuscript; prior tools are explicitly credited.

Files: `paper.tex` and `VERIFICATION.md`.
