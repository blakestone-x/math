# Multivariate convex order under a tail envelope: no least upper bound for any nonzero integrable envelope in dimension at least two

Independently internally audited theorem, not a claim of outside acceptance. Source El Mahdi Khribch and Badr-Eddine Chérief-Abdellatif, *Convex order under a tail envelope*, arXiv:2612.04017v1, Dec 2 2026, https://arxiv.org/html/2612.04017. Section 3, Extensions, lines 658–660 explicitly asks whether the class of centered vectors with Euclidean-norm tail bound has a least upper bound. Their Theorem 1 identifies the scalar least upper law, and their dependent-coefficient Jensen argument in §3 lines 667–673 supplies coordinate domination. Müller–Scarsini 2006 Prop 4.5 (cited by source) establishes that multivariate convex order is not in general a lattice, but does not settle the specific radial-envelope class. This proof uses the source's own scalar theorem and a weighted form of their Jensen argument; it does not claim new convex-order machinery. Our project's probability lane independently obtained the bounded-support endpoint/simplex obstruction (exact private manuscript 7044 bytes); the present anisotropic argument proves the full classification, arbitrarily unbounded and arbitrary atoms included. Source and priority audit of previous manuscripts recorded separately.

## Theorem

Let η:[0,∞)→[0,1] be nonincreasing and right-continuous with finite integral μ. Denote by R≥0 its radius law P(R>t)=η(t), allowing a zero atom. For d≥1 let C_d(η) consist of integrable mean-zero laws on R^d satisfying P(||X||>t)≤η(t) for every t≥0, where ||·|| is Euclidean. Take usual integrable multivariate convex order, comparison for every finite convex f (positive parts may have infinite expectations; affine lower supports make expectations well-defined). Then:

* C_d has at least one integrable centered upper bound, in every d.
* If μ=0, the class is {δ0} and its least upper bound is δ0.
* If d=1, the unique least upper bound M is precisely the source's symmetric law, with P(|M|>t)=2 min(η(t),ρ), where ρ is the unique split level solving ∫ min(η,ρ)=μ/2 when μ>0.
* If d≥2 and μ>0, C_d has no least upper bound.

In particular the negative answer holds for every nonzero bounded or unbounded envelope, every nontrivial continuous or discrete radius, not merely a counterexample for special choices.

## Proof

For μ=0 right continuity and monotonicity imply η≡0, so X=0 a.s. The scalar positive case is exactly the source Theorem 1, not re-proved here. Let M be this law. It has finite mean and is centered by symmetry; E|M|=μ by the split identity. For every X in C_d and every unit u, projection X_u=⟨u,X⟩ is centered and satisfies |X_u|≤||X|| pointwise, hence its law belongs to C_1 and X_u≤cx M. Conversely any scalar Z in C_1 embeds as Zu in C_d, by equality of absolute value and Euclidean norm.

Fix any dimension k≥1 and an orthonormal basis e_i of a k-dimensional subspace. A universal upper bound U for centered vectors in the subspace with the same envelope is k M e_I where I is uniform on {1,…,k}, independent of M. Indeed X=(1/k)Σ_i k X_i e_i, whence for every finite convex f,
E f(X)≤(1/k)Σ_i E f(k X_i e_i)≤(1/k)Σ_i E f(k M e_i)=E f(U).
An affine lower support justifies the inequality for extended expectations. This proves existence in all dimensions together with integrability E||U||=k μ and centering.

Suppose d≥2 and there is an integrable least upper law Y. Fix a unit vector u. Let P⊥ be the orthogonal projection onto u⊥ and choose an integrable universal centered upper law U⊥ in this (d−1)-dimensional subspace by the preceding formula. For every 0<ε<1 define Wε as the mixture of laws
(1−ε) times Law(Mu/(1−ε)) + ε times Law(U⊥/ε).
This notation means probabilistic mixture, not independent sum. It is integrable and centered for each ε. For every X∈C_d pointwise decompose
X=(1−ε)[X_u u/(1−ε)]+ε[P⊥X/ε].
Jensen and the scalar and subspace bounds imply E f(X)≤E f(Wε) for every finite convex f. Here P⊥X remains centered and norm-bounded by the original envelope, so U⊥ indeed applies. Thus every Wε is a multivariate upper bound, and leastness implies Y≤cx Wε.

Project onto u using scalar convex tests. The projected law Wε,u is mixture (1−ε)Law(M/(1−ε))+εδ0. It converges to M in W1: couple by independent Bernoulli B with P(B=1)=1−ε, use Zε=B M/(1−ε). Then E|Zε−M|=2ε E|M|→0. Consequently for each real t, since hinge x↦(x−t)+ is 1-Lipschitz, E(Y_u−t)+≤E(Zε−t)+→E(M−t)+. In addition Y centered, as any upper bound dominates δ0 and tests all linear functions of both signs. The scalar stop-loss characterization (source §2.1) now yields Y_u≤cx M. No convergence of expectations of unbounded superlinear convex losses was used.

In the opposite direction, for every scalar Z∈C_1, the vector Zu belongs to C_d; Y≥cx Zu implies Y_u≥cx Z. Hence Y_u is an integrable upper bound of C_1 and scalar leastness gives M≤cx Y_u. Scalar convex order antisymmetry (or equality of all hinge transforms) implies Law(Y_u)=Law(M). Since u arbitrary, every directional projection of Y has this same law.

For any rotation O, ⟨u,OY⟩=⟨O^T u,Y⟩ has law M, thus Law(OY)=Law(Y) by Cramér–Wold. Equivalently, Y is rotationally invariant. Every such law has representation Y=TV with T=||Y||≥0 and V an independent uniform unit sphere direction. To see this without conditional technicalities, apply independent Haar rotation O to Y; conditional on Y=y, Oy is uniformly distributed on the sphere of radius ||y||, and marginal OY has law Y. This gives the representation also at T=0.

Now scalar M is nonzero since E|M|=μ>0. Moreover it has a nontrivial gap away from zero: 0<ρ<η(0). Positivity follows from split integral μ/2>0; if ρ≥η(0), monotonicity would make the integral equal μ, impossible. Right continuity supplies a>0 with η(t)>ρ for all 0≤t<a. The scalar formula then gives P(|M|>t)=2ρ on [0,a). Thus P(0<|M|<a)=0, with positive probability P(|M|>0)=2ρ. This argument handles a crossing through discontinuities and does not require a continuous density.

But in d≥2, for any deterministic r>0, the random variable r⟨u,V⟩ satisfies
P(0<|r⟨u,V⟩|<a)>0
for every a>0, since the sphere has a nonempty open patch where 0<|⟨u,V⟩|<min(1,a/r); normalized spherical measure is positive on such a patch. This is true in dimension 2 as well. Since Y_u has law M≠δ0, T has positive probability of being positive. Integrating the strict conditional positive probability over T>0 shows P(0<|Y_u|<a)>0, contradicting the scalar gap. No least upper law exists.

## Priority and scope

The method is a prior-derived specialization of original source's scalar Theorem 1 and a weighted variant of their coordinate Jensen argument, plus the elementary Cramér–Wold and spherical support obstruction. The separate 7044-byte probability lane simplex proof remains valid for its bounded endpoint class and is subsumed by this result. Source directly current v1; same-author related arXiv2609.02398 (Bernstein MGF) and 2612.31552 (information/estimation comparisons) are distinct. The independent prior audit searched exact title/ID, variance and multidimensional questions, conventional literature and indexed WRS, Diderot, Hexagon, TrueTuring/AIProofWatch/certXiv; no exact extension appeared. This is a provisional novelty gate, not an exhaustive certification.

This fully addresses the literal Euclidean-norm-tail multivariate least-upper-bound existence question; it does not assert nonexistence of upper bounds, minimal upper bounds or a solution for arbitrary unrelated projection-envelope classes with different definitions. All source formula and proof dependencies are explicit. No public edits.