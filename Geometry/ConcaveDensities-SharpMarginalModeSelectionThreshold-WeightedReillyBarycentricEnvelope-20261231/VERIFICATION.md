# Verification and source scope — 2026-12-31

## Claim

For d ≥ 2 and compact convex support K, the universal simultaneous continuous marginal-mode-selection theorem for bounded upper-semicont negative-power densities U⁻ᵖ holds exactly when p ≥ d−1. The positive result also covers log-concave densities. Its homogeneous selector T satisfies T(x)−T(y) ≤ h_K(x−y), yielding a sharp Euclidean Lipschitz estimate and pairwise intersection of the selected hyperplanes. Every 0 < p < d−1 has a compact counterexample to any continuous selector, and the simple unbounded log-concave example shows compact support cannot simply be dropped.

This is distinct from the classical marginal concavity theorem. At nonunique modes only existence of one suitable selector is asserted; the canonical upper-semicont slice representative is used.

## Proof audit

Root, prior-research lane and proof lane independently reconstructed the full weighted positive result (including critical p=d−1) and the sharp counterexample (all d≥2 and p<d−1). Earlier unweighted barycentric derivative was independently reconstructed as well. Written mathematical proof, not a claim of complete Lean formalization.

Specific checks:
- Weighted volume/support differentiation includes the normal density derivative, two boundary W_t terms, and cofactor tangential cancellation.
- The weighted Neumann compatibility is exactly the stationary slice equation; the interior operator and boundary integration have matching weighted signs.
- The −2bW_t boundary integral and affine-multiplier extra boundary terms cancel precisely. At a smooth critical slice J_tt is minus a nonnegative measure's mass and J_st minus its first moment.
- For W=p log U, Hess W ≥ −(dW)²/p and the weighted Neumann equation identifies dW(∇w,1)=Δw, so the energy is nonnegative for p≥d−1. Strong ambient curvature makes the boundary contribution positive, ensuring smooth uniqueness and implicit derivatives, without any curvature constant in the final estimate.
- Outer positive-curvature approximation and smooth Moreau envelopes preserve pointwise and epi-liminf convergence, and reverse Fatou at moving offsets preserves maximizers. The support inequality passes to the limit exactly.
- Subcritical body is convex by concavity of transverse ball supports. Its convex potential has exactly two equal axial peak values. The inverse projection and Jacobian give accurate endpoint expansions; a competing clipped peak must omit O(|ε|) mass, forcing o(|ε|) offset deficit. All maxima switch between distinct one-sided endpoint limits, not just chosen maximizers. Covers the one-dimensional transverse case.
- The unbounded uniform/exponential product has directly computed marginal densities and opposite unique one-sided mode limits.

## Source scope

- Borell (1975) and Brascamp–Lieb (1976) established the ordinary marginal preservation threshold. No novelty is asserted for the ordinary threshold or classical concavity preservation.
- Reilly (1977), Colesanti (2008), and Kolesnikov–Milman (2018) are credited for the classical Hessian/Neumann infinitesimal Brunn–Minkowski method. The weighted affine-multiplier cancellation and mode-derivative barycenter are derived explicitly.
- Mathieu Meyer, *Two maximal volume hyperplane sections of a convex body generally intersect*, Periodica Mathematica Hungarica 36 (1998), 191–197, DOI 10.1023/A:1004637927164. Publisher metadata available; full body and abstract inaccessible. Related sources discuss maximal-section intersection; where directionwise pairwise intersection is established, the anisotropic selector inequality follows directly for compatible choices. No first geometric selector or intersection claim is made.
- Meyer, *Maximal hyperplane sections of convex bodies*, Mathematika 46 (1999), 131–136, DOI 10.1112/S0025579300007622. Actual primary abstract states convexity of the three-dimensional cross-section body (maximal section-volume data).
- Figalli–Jerison (2014) addresses regularity/convexity of marginal functions, not the selection of directional mode locations.
- Focused historical/current and own-repository searches for the exact directional marginal-mode selector, negative concavity parameter, and weighted Reilly mode derivative found no competing precise weighted threshold theorem. Direct live WRS index (14,045 records) exact regex for marginal mode, mode selector, mode hyperplane, negative-concavity mode and Borell mode selection returned zero. These are scoped checks, not exhaustive historical priority certification.

## Artifact validation

Nine pages compiled twice with pdflatex; no warnings, undefined references, or overfull boxes. All pages rendered and visually inspected, LaTeX/Markdown scanned for malformed control bytes.

Exact SHA-256:
- manuscript.tex: f596c83457111d1bdb50c541049abe121b0fd471ecf5dca66e9165764e2c0095
- manuscript.pdf: 374c38348855c27447e593c427901160d583883ad649c3b30ca5a15a152e592c
