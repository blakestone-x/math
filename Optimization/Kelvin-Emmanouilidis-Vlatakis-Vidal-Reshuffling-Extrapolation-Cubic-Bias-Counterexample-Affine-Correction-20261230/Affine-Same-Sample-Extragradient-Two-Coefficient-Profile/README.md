# Affine same-sample extragradient: exact stationary bias coefficients

With update step γ and extrapolation θγ (fixed θ≥0), arbitrary affine operators with a strongly monotone average have stationary mean mθ=γuθ+γ²vθ+O(n²γ³) uniformly for nγ sufficiently small. Explicit noncommuting formulas give uθ=(θ−1/2)S⁻¹Σ A_i b_i. Thus θ=1/2 cancels the first-order bias for the entire affine class, but vθ can have magnitude Θ(n) even there. Two-level extrapolation is cubic exactly when vθ=0; classical three-level extrapolation is cubic in the stated uniform range.

This is a same-source companion answering the affine part of [Open Problem 9](https://arxiv.org/abs/2612.42798v1). The same-sample algorithm and affine inner formula are prior [Emmanouilidis–Vidal–Loizou](https://arxiv.org/abs/2403.07148v2), Eqs. 13–14, 64 and §B.2. No algorithm invention, general nonlinear result, earlier SEG theorem refutation or MSE claim. Two independent analytical PASS reviews; see VERIFICATION.md.

