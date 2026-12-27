# Optimal Langevin importance sampling: exact all-dimensional transport characterization

For the source normalized continuous-time reweighted Langevin estimator, the exact infimum of the scalar asymptotic variance is twice the squared Wasserstein-1 transport cost of the centered signed observable measure; shared multi-observable variances have the vector Beckmann analogue. Admissible smooth recovery on R^d and the torus and all limiting optimum sampling laws are characterized. Explicit Gaussian smooth perturbations show log-potential nonconvexity in every d≥2, while normalized density objective is convex. Classical Bouchitté–Buttazzo mass-compliance and OT prior credited; no numerical speed or empirical assertion. Two independent mathematical/source audits passed; external review and priority provisional.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Optimal component balance](Optimal-Remark42-Component-Balance/README.md)

**Exact observation-time extension:** [sharp coth interpolation, transport upper envelope and all optimizing endpoint laws](Exact-Discrete-Skeleton/README.md). Exact diffusion skeleton only.

**Source heuristic correction:** [finite limiting variance alone does not force conditional mean balance](Finite-Variance-Nonoptimal-Counterexample/README.md), an exact nonoptimal counterexample complementary to the true optimal case.

**Collective-variable source direction:** [conditional mixed-norm transport law and unbounded hidden-fiber penalty](Collective-Coordinate-Product/README.md), generalized to [all smooth compact submersions](Collective-Coordinate-Product/General-Smooth-Submersion/README.md). These are exact mathematical variance optimization results, not empirical sampler speedup.
