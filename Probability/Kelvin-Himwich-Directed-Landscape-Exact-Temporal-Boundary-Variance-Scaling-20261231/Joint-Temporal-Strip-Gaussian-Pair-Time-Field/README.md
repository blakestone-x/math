# Joint Gaussian limits for shrinking directed-landscape strips

For a finite family of microscopic temporal intervals (I_j) near a fixed interior time, and smooth observables with signed spatial response densities (w_j), the conditional centered means, scaled by δ^(−2/3), converge jointly to a centered Gaussian field with covariance
**Cov(Gᵢ,Gⱼ) = κ |Iᵢ ∩ Iⱼ|^(4/3) ⟨wᵢ,wⱼ⟩.**
This includes same-strip spatial white noise, nested strips, overlapping strips and disjoint strips. There is a pair-time white-noise representation on Lebesgue space ℝ³, with integrand w(z) 1_I(r) 1_I(t) |r−t|^(−1/3) and prefactor √(2κ/9). Adjacent interval interactions have strictly positive variance when the response is nonzero, and are independent of the two individual interval values.

The proof uses the [exact density-square variance theorem](https://github.com/blakestone-x/math/tree/6194474c42cd4e6678ebe83f549425c172f852b5/Probability/Kelvin-Himwich-Directed-Landscape-Exact-Temporal-Boundary-Variance-Scaling-20261231/Exact-Interior-Leading-Variance-Density-Square), a weighted spatial independent-block central limit argument and temporal sigma-field factorization. It describes conditional explained means, not raw passage values, and is not a claim that the unscaled directed landscape is classical noise. Finite-dimensional Gaussian convergence only.

- `paper.tex`, `paper.pdf`: complete proof.
- `VERIFICATION.md`: independent analytical verification and source scope.

Primary sources: [Himwich v1](https://arxiv.org/abs/2612.49129v1), [Himwich–Parekh v2](https://arxiv.org/html/2404.16801v2). Both same-strip and overlapping-strip conclusions passed independent internal reconstruction. External review pending.
