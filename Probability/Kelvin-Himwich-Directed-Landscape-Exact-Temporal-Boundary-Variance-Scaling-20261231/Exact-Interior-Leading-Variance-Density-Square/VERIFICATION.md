# Verification

Status: independently reconstructed and checked by two mathematical reviewers, in addition to the author. Analytic proofs only; no numerical evaluation or Lean formalization claimed. External review pending.

## Proof checks

1. Source localization, exact normalized support, full strip versus endpoint-sheet conditional expectation, and interval probability. Himwich v1 Lemmas 2.1, 2.4, 2.8, 2.9 and equation (A.3); Himwich–Parekh v2 Theorem 3.4 and Lemma 6.5 (all-order cover moments, numbering in v2). The conditional collision bound uses the deterministic interval estimate before Hölder, preserving the full spatial scaling.
2. Independent replica covariance calculation and near/far separation: both the near event and the exponentially decaying mixing annuli retain the factor (epsilon^{2/3}). Arbitrary signs are allowed. Dyadic support localization, relative near-set truncation, and nonlinear Taylor remainder all converge at the required conditional norm scale.
3. Strong signed path-law tangent: conditional Wiener density comparison, Girsanov removal of fixed-window drift, strong continuity under Brownian scaling, exact conditional Bessel-meander density in every (L^q), (q<3), and projection to the shrinking Brownian/Bessel germ while retaining the maximizing time. The strong density exponent can be chosen strictly above two.
4. Strong response field convergence in (L^2_z L^4_S), translation-stationary spatial covariance convolution, approximate identity in (L^2), and nonnegativity of the covariance integral via variance (not pointwise covariance).
5. Global density (L^2) integrability by local Wiener drift growth (exp(Ck^2)), location tails (exp(-c|k|^3)), and interpolation. Successive compact covariance-integral limits are Cauchy by comparison to one nonzero scalar reference; single-passage sharp lower bound proves strict positivity.
6. Scope: fixed interior limit, finitely many fixed endpoints, (C^2) polynomial growth derivatives; no assertion that all source product responses are nonzero, or that a numerical universal constant is known.

Primary references directly checked: [Himwich v1](https://arxiv.org/html/2612.49129v1), [Himwich–Parekh v2](https://arxiv.org/html/2404.16801v2), [Dauvergne–Sarkar–Virág](https://arxiv.org/abs/2010.12994) (conditional maximum decomposition, Theorem 2.15), [Dauvergne](https://arxiv.org/abs/2302.00097), and [Dauvergne–Ortmann–Virág](https://arxiv.org/abs/1812.00309). Fresh exact-topic and older searches found no same coefficient law; priority remains provisional and is not claimed as externally established. Relevant earlier Stone research is credited by immutable repository reference in the manuscript.

The two reviewers independently passed all five main analytical stages above; one specifically checked source numbering and full-strip equivalence, while the other independently reconstructed the covariance-layer and conditional tangent steps. Neither review used numerical simulation to certify the theorem.
