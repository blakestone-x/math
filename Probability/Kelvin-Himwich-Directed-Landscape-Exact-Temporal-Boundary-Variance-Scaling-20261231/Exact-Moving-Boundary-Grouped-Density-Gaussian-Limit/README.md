# Exact diverging-ratio boundary concentration

Let a strip approach the initial endpoint with distance a = A → 0 and width δ satisfying δ/A → 0. For a finite passage observable Φ(F), put Dₓ = Σ_{i:xᵢ=x} E[∂ᵢΦ(F)], grouping by the distinct initial endpoint positions. If p∂ is the maximizer density of independent unit parabolic Airy₂ and variance-two Brownian motion, then

**Var(E[Φ(F) | strip]) / (δ^(4/3) A^(−2/3)) → κ ‖p∂‖₂² Σₓ Dₓ².**

The centered conditional means, divided by δ^(2/3) A^(−1/3), converge jointly Gaussian with the corresponding grouped coefficient Gram matrix. The terminal reflection groups by final endpoints. The scalar coefficient is positive; arbitrary observables can exhibit grouped cancellation.

This is the missing exact intermediate regime between fixed-interior and finite-ratio boundary laws, not an extrapolation of either. Two successive strong weighted tangents (boundary-distance Brownian, then Bessel/Brownian at relative strip scale) work without any relation between approximation rates. The earlier [global uniform theorem](https://github.com/blakestone-x/math/tree/218c9f18dc15d58ce62d06cd703fba4c44a119a6/Probability/Kelvin-Himwich-Directed-Landscape-Exact-Temporal-Boundary-Variance-Scaling-20261231/Global-Uniform-Crossover) gives order only; the universal constant comes from the [exact interior density-square theorem](https://github.com/blakestone-x/math/tree/6194474c42cd4e6678ebe83f549425c172f852b5/Probability/Kelvin-Himwich-Directed-Landscape-Exact-Temporal-Boundary-Variance-Scaling-20261231/Exact-Interior-Leading-Variance-Density-Square).

- [Proof PDF](paper.pdf), [source](paper.tex).
- [Verification](VERIFICATION.md): two independent analytical checks, source and limitations.

No numeric constant values, finite-ratio Gaussian limit, convergence rate, or full product nonvanishing claim. External review pending.
