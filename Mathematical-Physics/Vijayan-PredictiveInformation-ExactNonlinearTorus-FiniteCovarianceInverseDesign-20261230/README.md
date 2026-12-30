# Exact information contraction, noise enhancement and inverse covariance design for torus diffusions

[Manuscript PDF](manuscript.pdf) | [LaTeX](manuscript.tex) | [Verification](VERIFICATION.md)

For binary predictive observations in the smooth torus diffusion setting of Vinesh Vijayan, arXiv:2612.19101v1, we establish three exact results beyond the source's fixed-ensemble infinitesimal analysis:

1. For fixed diffusion covariance Q and smooth nonlinear drift, universal contraction at even one positive intensity throughout a horizon interval holds exactly when the deterministic transported observable stays in a single Fourier eigenshell plus constants. Equivalently no ensemble with zero deterministic information can gain positive noisy information. For all covariance directions this characterizes precisely a single harmonic with a constant drift projection along its frequency. Both raw and entropy-normalized information are covered.
2. The maximum noisy information accessible from zero deterministic information has an exact convex-slice binary-channel capacity formula, an explicit affine-distance bound and sharp weak-noise second-order coefficient, with two conditional initial laws of support at most two sufficient. The constant-drift Fourier consequence gives a quantitative spectral variance bound at every positive strength.
3. At finite noise, any prescribed PSD trace-one covariance (including full rank) can be a unique global raw and normalized information maximizer for suitable fixed smooth readout and strictly positive precursor densities, at any fixed effective strength 0 < εt < log(4)/6. An explicit quadratic Frobenius gap is uniform in the prescribed covariance.

The generic less-noisy information order (Körner–Marton), convexity and Fourier tools are classical and credited. It is the dynamical classification and exact finite-strength inverse design that differ from the source, not the classical channel comparison. The source's first-order spectral optimizer is valid and not refuted by the finite-strength example.

No claim for arbitrary discontinuous observations, unbounded drift, fixed-point-mass-only precursor classification, a single readout realizing all prescribed covariances, or arbitrary effective strengths outside the stated design range. Independently internally checked prose proof, not external peer review or a full Lean formalization.
