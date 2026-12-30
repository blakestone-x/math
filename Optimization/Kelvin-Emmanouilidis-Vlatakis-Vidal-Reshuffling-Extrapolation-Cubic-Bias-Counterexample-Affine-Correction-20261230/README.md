# Exact quadratic counterexample to cubic reshuffling bias

For F1(x)=x+1 and F2(x)=2x−1, both strongly convex quadratic gradients, the exact limiting epoch mean is m(γ)=γ/[2(3−2γ)]. The two-scale Richardson residual is −2γ²/[(3−2γ)(3−4γ)], genuinely quadratic. Centered Gaussian perturbations do not alter the affine mean.

This contradicts the written mean-bias statements of [Emmanouilidis–Vlatakis-Gkaragkounis–Vidal arXiv:2604.10373v1](https://arxiv.org/abs/2604.10373v1), Lemma 4.5 and Theorem 4.6, under their stated assumptions. It does **not** claim a defect in MSE, convergence or central-limit results, or in another paper version.

The manuscript also gives a corrected exact expansion m(γ)=γu+γ²v+O(n²γ³) for arbitrary affine component matrices, uniform for nγ sufficiently small, with sharp order Θ(n) possible for v. A classical three-level Richardson combination restores cubic order in this affine class. A distinct same-sample equal-step extragradient example also has a nonzero quadratic two-level residual. No general nonlinear or all-affine extragradient result is asserted. Related source: [survey arXiv:2612.42798v1](https://arxiv.org/abs/2612.42798v1), §7.4 and Open Problem 9.

The proof received two independent nonauthor analytical PASS reviews. No external acceptance is claimed.

The matching official [ICLR 2026 proceedings PDF](https://proceedings.iclr.cc/paper_files/paper/2026/file/e725d6cfdd3c1adda95d5f2c5a797154-Paper-Conference.pdf), p. 8 and pp. 44–45, contains the same bias assertions. A separate exact BigInt symbolic enumeration verifies the scalar coefficient formulas over 41,066 labeled permutations plus two extragradient polynomial identities.

## Further audited stationary-law results

- [Affine same-sample extragradient two-coefficient profile](Affine-Same-Sample-Extragradient-Two-Coefficient-Profile/README.md): exact noncommuting coefficients and sharp dataset-size scaling; half-step cancels first-order affine bias.
- [Smooth nonlinear unperturbed stationary bias and centered Gaussian law](Smooth-Nonlinear-Unperturbed-Stationary-Bias-Gaussian-Law/README.md): fixed n,d exact second-order mean and γ^(3/2) small-step centered limit, no Gaussian perturbation or temporal CLT claim.
- [Sharp fixed-finite extrapolation regularity boundary](Fixed-Finite-Extrapolation-Holder-Sharp-Boundary/README.md): Lipschitz oscillatory counterexample and sharp γ^(1+α) for ordinary C^{1,α}, any fixed finite scales/weights; actual inner perturbation only in specific Lipschitz example.
- [Serial FlipFlop centered stationary two-phase variance floor](Serial-FlipFlop-Stationary-Two-Phase-Variance-Floor/README.md): complete pairs γ^(5/2) Gaussian, midpoint γ² finite permutation law, independent joint limits, exact covariance floor; no mean-bias improvement claim.
