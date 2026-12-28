# Brownian torus occupation transport: full sharp constant for every admissible dimension and power

**Internally audited full affirmative answer to Question 1** of Mariani–Trevisan, *Wasserstein Asymptotics for Brownian Motion on the Flat Torus and Brownian Interlacements*, SPA 183 (2025), 104595 ([primary paper](https://arxiv.org/html/2307.10325v2), §1.3(1)). The expected scaled optimal transportation cost has an actual limit equal to the Brownian interlacement constant throughout the authors' stated admissible regime: d=3 with 0<p<1/2, d=4 with 0<p<1, and d≥5 with every p>0.

- [Concave costs](Concave-Costs.md): exact local occupation Laplace convergence via soft capacity, stationary plan extraction, and cube-boundary mass repair.
- [Full all-admissible-powers theorem](All-Admissible-Powers.md): for p>1, the extracted lower bound uses the prior interlacement cost identity of Goldman–Huesmann–Trevisan–Wachtel, *Equality of the ordinary and boundary asymptotic costs for the random matching problem*, Nov 27 2026 ([Cor. 8.10](https://hexagonmath.org/pdf/2611.01214v1)); at p=1 a tangential-flux repair removes the remaining gap without assuming stationary transport uniqueness. The source upper bound and thermodynamic constant are prior. Huesmann–Goldman–Trevisan [arXiv:2409.08612v2](https://arxiv.org/html/2409.08612v2) explicitly conjectures the corresponding actual torus lower route, not claimed as a prior proof.

**Evidence:** [concave first audit](Audit-Concave-Prior.md), [second audit](Audit-Concave-Geometry.md), [all-powers first audit](Audit-Full-Prior.md), [second audit](Audit-Full-Geometry.md). Each manuscript passed two internal mathematical/source audits; the p=1 repair was independently reconstructed. External priority and peer acceptance remain provisional. This answers the expected sharp constant in Q1, not concentration, weighted manifolds, or other source questions.

## Additional source questions

- [Question 3](Question3-Concave-Rate-Correction.md): both proposed orders fail in the stated concave regimes. The noncritical expected order √T and Gaussian dual Hölder norm law follow from **Neil Deo's 2023 Besov occupation Donsker theorem** with elementary moment control ([mandatory attribution](Question3-Deo-Prior.md)). The distinct critical result is Θ(√T log T), not the proposed √(T log T). [Two audits](Audit-Q3-Prior.md), [geometric/probabilistic review](Audit-Q3-Geometry.md). No critical constant or limit distribution claim.
- [Question 4 partial](Question4-Probability-and-Moments.md): exact convergence in probability and L¹ for all source-admissible powers, all finite moments in d≥5 and the stated low-dimensional ranges. [Two audits](Audit-Q4-Geometry.md), [probability review](Audit-Q4-Probability.md). The source's stronger unrestricted almost-sure convergence is **not** established by this companion.

- [Question 4 sharp almost-sure lower bound](Question4-Almost-Sure-Lower.md), via quantitative multiwell soft capacity, spatial local interlacement law and pathwise stationary extraction; [two independent audits](Audit-Q4-Almost-Sure-Prior.md), [probability audit](Audit-Q4-Almost-Sure-Probability.md). The full high-dimensional almost-sure upper is established by the audited companion below.

## Full Question 4: high-dimensional almost-sure concentration

[Full almost-sure proof](Question4-Full-Almost-Sure.md) gives the source's missing upper bound for d≥5 and all p>0. Combined with the sharp lower, the normalized transport cost converges almost surely to the sharp constant on a common event for every p>0, in exactly the high-dimensional range asked about. The proof uses maximal occupation block moments, quantitative growing-support Laplace covariance, and a dyadic transport repair; two independent mathematical audits passed ([geometry](Audit-Q4-Full-Geometry.md), [formal methods prose](Audit-Q4-Full-Formal.md)). Direct live WRS, Diderot, Luminary and conventional prior screening found no matching full actual-torus almost-sure theorem; earlier Prop. 6.1 and interlacement stationary equality explicitly credited. No added low-dimensional almost-sure upper or external acceptance claim.

## Question 2: weighted smooth positive compact flat torus

[Exact expected weighted coefficient](Question2-Weighted-Flat-Torus.md), for every exponent in the source’s original dimension-dependent ranges: the limit equals the homogeneous interlacement constant multiplied by the integral of the density to power 1−p/(d−2). Two independent mathematical/source audits passed ([prior](Audit-Q2-Weighted-Flat-Prior.md), [hypercube](Audit-Q2-Weighted-Flat-Hypercube.md)); earlier [GHTW interlacement stationary identity](https://hexagonmath.org/2611.01214v1) and Q1 dependencies credited. This proof addresses the smooth strictly positive flat-torus case only; the separate Gaussian result follows below.

### Gaussian Ornstein–Uhlenbeck, exact coefficient

[Full Gaussian OU Q2 within the source’s applicable subcritical range](Question2-Gaussian-OU.md): the predicted expected coefficient is exactly c(I,d,p)(2π)^{d(1−α)/2}α^(−d/2), α=1−p/(d−2), d≥5 and 0<p<d−2, or d=3,4 and 0<p<(d−2)/2. Two independent mathematical/source audits ([hypercube](Audit-Q2-Gaussian-OU-Hypercube.md), [formal](Audit-Q2-Gaussian-OU-Formal.md)). No a.s. claim or arbitrary noncompact density result; the full compact manifold case is established in the next companion.

### Every closed compact weighted Riemannian manifold, full source powers

[Exact expected coefficient for every connected smooth closed compact weighted Riemannian manifold](Question2-Full-Compact-Manifolds.md): c(I,d,p) ∫ρ^(1−p/(d−2)) dv_g in all source dimension-dependent exponent ranges, with smooth positive stationary density and geodesic transport cost. Two independent mathematical/source audits ([geometry](Audit-Q2-Full-Compact-Geometry.md), [prior](Audit-Q2-Full-Compact-Prior.md)). This proves the compact portion of Q2 and, together with separate OU proof, the specific noncompact Gaussian example. Arbitrary noncompact weights, boundaries and nonreversible dynamics remain outside scope.
