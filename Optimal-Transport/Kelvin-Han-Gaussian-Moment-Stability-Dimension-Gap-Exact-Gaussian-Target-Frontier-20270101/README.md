# Gaussian moment stability, missing dimensions, and an exact Gaussian target frontier

This manuscript extends Han's [Gaussian moment stability, §5.6](https://arxiv.org/html/2612.50625v1) from simplex laws to arbitrary square-integrable targets, and determines new quantitative and exact results in the dimension-deficient regime.

- Universal transport coercivity: E|A−T(W)| ≤ C k^(1/4)√(σΔ), where W is standard Gaussian, T its Brenier map to η, σ the centered root-second-moment and Δ half quadratic transport excess. Both orders are sharp for the same-source coupling comparison.
- Arbitrary probability kernels on a Gaussian source of dimension n with target affine dimension k≤n: the static moment deficit controls mean conditional W₁ distance to the fixed-initial-energy Gaussian-smoothed Brenier model. The same model has q<2 and tail-dependent W₂ estimates. A rare-tail binary example proves the absence of a uniform W₂ modulus using just bounded second moment and vanishing deficit.
- If k>n, the normalized static moment deficit has a strictly positive relative gap for every fixed nondegenerate target and every nonmaximal initial energy, quantified by a local Gaussian-weighted Hessian spectral constant. A second explicit bound uses the target second-moment tail.
- For a centered Gaussian target with covariance square-root eigenvalues b₁≥⋯≥b_k>0 and n<k, write S=Σ_{i≤n}b_i and L=Σ_{i>n}b_i. The exact supremum of the nuclear cross moment at initial profile energy s is S for 0≤s≤L and √(S²−(s−L)²) for L≤s≤S+L. It is attained exactly for s≥L. The nonattained plateau is approached by measurable Gaussian bit splitting that preserves both the target and initial profile exactly.

The scope is the **static moment deficit and frontier**, not total variation or finite-time energy deficit stability. The sharp dimension order concerns same-source transport, not best rotated model. The source conditional coupling and equality classification, classical Gaussian correlation/covariance and generative PCA tools, related coercivity literature, and OpenAI #374 are explicitly credited. No claim of exhaustive priority, Lean formalization or external acceptance.

