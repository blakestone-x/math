# Freidlin–Hu §6.2 ordered random-friction formula: prior-derived homogenization and literal finite-cell correction

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 1093ed405ac347ea97a7191d769b8a418ee5c8934e59264ee1095532e8f92a21.

## Source

Freidlin–Hu arXiv:1203.0603v1, https://arxiv.org/pdf/1203.0603, §6.2 p23 Eq.6.2–6.4 considers uniformly positive bounded stationary ergodic random friction λ(x,ω)=λ(T(x)ω), independent of Brownian motion, in d≥2. After μ↓0 and then noise smoothing δ↓0 they obtain the position diffusion (6.3), and conjecture its ε↓0 homogenization with the printed tensor (6.4): an expectation of ratios of integrals over T^d, including a weighted corrector numerator. The text explicitly expresses uncertainty about the proposed auxiliary problem. The preceding §5 is deterministic periodic and Eq.5.7–5.8 and subsequent simplification are already the correct periodic tensor.

The correct full uniformly elliptic stationary-ergodic overdamped diffusion homogenization follows directly from preexisting stochastic homogenization/invariance principles. Specifically Chiarini–Deuschel arXiv:1410.4483, https://arxiv.org/pdf/1410.4483, Theorem 1.1 and its proof p30 (covariance expression), Corollary 5.1 p31 (general speed measure), already gives it as a direct specialization. Their introduction cites Papanicolaou–Varadhan and Osada for earlier uniformly elliptic results. This note explicitly treats the positive convergence theorem as prior-derived; the distinct correction is to the literal finite unit-cell formula in the fully stationary random setting.

## Correct tensor and proof

For the already-overdamped Eq.6.3 the generator before spatial scaling is
    L^ω f = (1/(2λ(x,ω))) div(λ(x,ω)^{-1} ∇f).
Expansion yields (1/(2λ²))Δf−(∇λ)/(2λ³)·∇f exactly as printed (6.3), with the factor ε^{-1} under composition x/ε. This is the Dirichlet form with matrix a=(1/(2λ))I on L²(λ dx). All elliptic and speed-measure moment hypotheses in Chiarini–Deuschel are automatic under the source's deterministic positive upper/lower friction bounds; we use the smooth source setting, or the canonical diffusion in the bounded measurable Dirichlet-form setting. Uniform ellipticity gives a regular transition kernel, so the source's smooth SDE and form diffusion agree. Applying the quoted theorem and speed-measure corollary gives convergence of ε X_{t/ε²} from the microscopic origin, quenched for almost every environment, to Brownian motion with deterministic covariance.

The macroscopic initial position q in the source is arbitrary and fixed. For annealed laws, the displacement started from q equals in law the displacement from the microscopic origin in the shifted environment T(q/ε)ω, whose marginal law is unchanged; hence the same convergence for every fixed q. This argument alone does not assert quenched convergence along arbitrary moving starts q/ε, and no such stronger claim is needed here.

Write m=Eλ and take the stationary mean-zero potential corrector gradients G_i, characterized by orthogonality of λ^{-1}(e_i+G_i) to the closed space of stationary potential fields. Existence and uniqueness of the gradient follow by minimizing E[λ^{-1}|e_i+G|²] on this Hilbert subspace; ellipticity makes the quadratic norm equivalent. These are the harmonic-coordinate gradients of Chiarini–Deuschel with the opposite sign to their χ. The covariance in our generator convention is
    Σ_ij = (1/m) E[λ^{-1}(e_i+G_i)·(e_j+G_j)]
         = (1/m) E[λ^{-1}(δ_ij+(G_j)_i)].
The second identity is exactly the orthogonality of e_j+G_j to G_i in the weighted inner product. Thus the formula has **ensemble averages separately in numerator and denominator**, not expectation of a finite-cell quotient. The factor two cancels because a=(2λ)^{-1} I and their covariance theorem is 2E[a harmonic gradients product].

The standard variational bounds are
    m^{-2}|v|² ≤ v^TΣv ≤ (E λ^{-1}/m)|v|².
Upper uses zero corrector, lower uses Cauchy–Schwarz and E G=0: |v|²≤Eλ E[λ^{-1}|v+G|²]. These are familiar arithmetic/harmonic coefficient bounds, not a claimed new inequality.

## Exact smooth counterexample to a literal unit-cell reading

Let d≥2, L=200, θ uniform on the circle of length L, and λ(x,θ)=2+cos(2π(x_1+θ)/L). The R^d shift action on θ by x_1 is measure-preserving ergodic; field is smooth, independent of noise, uniformly bounded in [1,3]. It is stationary but not unit-periodic. For transverse coordinate j≥2, the weighted divergence corrector is identically zero: div(λ^{-1}e_j)=0 and its correction gradient is the unique zero-mean minimizing potential correction. This also follows directly by computing the longitudinal transform F and the transverse martingale bracket. The true variance coefficient is n/m with n=Eλ^{-1}=1/√3, m=2, so Σ_jj=1/(2√3). The integral identity ∫_0^{2π}(a+cos s)^{-1} ds/(2π)=1/√(a²−1) for a>1 follows by tangent-half-angle substitution; differentiating in a yields Eλ^{-2}=2/(3√3).

A field not unit-periodic does not intrinsically define a function on the unit torus: if the printed Eq.6.4 is instead naturally read as integration over the representative unit cube [0,1]^d, with the correct transverse gradient zero, it predicts
    E[A_θ/B_θ],  A_θ=∫_0^1 λ(x,θ)^{-1}dx, B_θ=∫_0^1 λ(x,θ)dx.
Let c=λ(0,θ). Since |λ(x,θ)−c|≤2π/L for x∈[0,1], λ,c≥1, we have |A_θ−c^{-1}|≤2π/L and |B_θ−c|≤2π/L. With B_θ≥1,
    |A_θ/B_θ−c^{-2}| ≤ |A_θ−c^{-1}|/B_θ + |B_θ−c|/(B_θ c²) ≤ 4π/L.
Consequently E[A/B] ≥2/(3√3)−4π/200 > 1/(2√3), since their unperturbed gap 1/(6√3)>1/12 and 4π/200<16/200<1/12. This is an exact strict contradiction to the literal finite-unit-cell reading under the source's general assumptions, even granting the intended correctly weighted corrector. It does not refute a reinterpreted formula in which the torus represents a true period cell with matching normalization, nor the convergence conjecture itself. The unweighted tentative auxiliary equation printed after (6.4) is explicitly uncertain in the source; our formula supplies the standard weighted corrector rather than alleging a contradiction to an undefined different choice.

Finally the all-ratio layered white-noise theorem in the separate exact source demonstrates two distinct joint inertial/spatial limits. It also supplies actual sequences of source three-parameter models realizing those different endpoint laws: for each fixed μ,ε, additive smooth drivers converging uniformly to Brownian inputs give pathwise solution convergence on compact intervals by converting to an ordinary equation for μv−W and localized Gronwall (friction smooth and bounded, velocity nonexplosive on finite windows). Choose a sufficiently small smoothing parameter δ separately along each endpoint sequence. This establishes that the source's three regularizations cannot in general be made completely order-independent, without any claim about arbitrary multidimensional smoothing-to-mass ratios.

Scope: no first theorem claim for ordered random diffusion homogenization; no accepted erratum or full arbitrary multidimensional joint crossover. Two independent cold mathematical/source audits passed; prior-derived positive convergence only and no accepted erratum.
