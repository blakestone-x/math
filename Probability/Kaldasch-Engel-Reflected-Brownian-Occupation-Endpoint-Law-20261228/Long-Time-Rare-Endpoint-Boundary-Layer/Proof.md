# Exact long-time boundary-layer measure of reflected Brownian occupation

Internally audited same-program companion to exact endpoint correction, parent11895B SHA2515f72ef147e85473dcb31d0cc5dcb67d438d1f96d97a6231a9ffc74534bdb7. No additional named problem count. Distinct two-parameter rare-event limit, not pointwise density of the original laws. Pending independent reviews; 

## 1. Result and scope

Source Kaldasch–Engel, arXiv2109.14374v3, Phys Rev E105, 034132 (2022), DOI10.1103/PhysRevE.105.034132, §§VII–VIII claims exact finite-time unimodality, while parent proves fixed-time endpoint CDF square-root asymptotics and correct central Gaussian scaling. Here we identify the joint long-time rare-boundary scale, specifically A_T of order T^-2, i.e. occupation fraction of order T^-3. Let X start0, standard variance-one Brownian motion reflected in [−a,b], a,b>0, and A_T time spent strictly positive. Define

    E_a=π²/(8a²),   κ_a=π²/(4√2 a³).

As T→∞, positive locally finite measures

    μ_T(dx) = T exp(E_a T) P(T² A_T ∈ dx)

converge vaguely on [0,∞) to the explicit measure μ with density on x>0

    ρ_a(x)= (√2/a) Σ_{j=0}^∞ κ_a^j x^((j−1)/2)/
                                   [j! Γ((j+1)/2)].             (1)

The limit has no atom at0. In particular, for every fixed x>0,

    P(A_T≤x/T²) ~ [e^(-E_a T)/T] R_a(x),
    R_a(x)=(√2/a) Σ_{j=0}^∞ κ_a^j x^((j+1)/2)/
                                  [j! Γ((j+3)/2)].              (2)

The positive series is convergent for every x, and R_a(x)∼(2√2/(a√π))√x as x↓0. By reflection same formulas for T−A_T with a replaced by b. Thus the new rare endpoint measure joins the source's exponential wall suppression to persistent square-root mass. For source a=b=1, rate π²/8, scale fraction T^-3, prefactor 1/T. Constants independent of opposite wall b>0 fixed. No pointwise original density asserted; convergence is rescaled locally finite measures, yielding exact CDF for every x>0.

Prior: parent explicitly attributes classical one-dimensional occupation-time resolvents to Kac/Feller and Salminen–Stenlund arXiv1911.10839, JTP34 (2021). Source uses piecewise constant tilted generator and matching equation Eq39 already (imaginary tilt for Fourier). The real positive step-killing spectral ODE below is a standard variant, not a novel identity. Direct searches of exact title, endpoint occupation small fraction, reflected Brownian long time boundary layer T^-2, rare occupation inverse-square and specialist registries yielded unrelated boundary local-time large deviations and standard resolvent work, not exact moving-tilt law (1). No claim of general novel inversion theorem or special-function series. External priority remains provisional.

## 2. Large positive killing: exact eigenvalue and initial coefficient

Work in L²([-a,b],dx) with Neumann ends. Let H_λ=−(1/2)d²/dx²+λ1_(0,b], λ>0. Feynman–Kac gives E_0 e^-λ A_T=(exp(−T H_λ)1)(0). Its compact resolvent and positive simple ground state follow from bounded potential on interval, Sturm–Liouville or positivity of killed reflecting heat kernel. Let e_1(λ),e_2(λ) be its first two eigenvalues and φ_λ a positive ground state of unit L² norm.

As λ→∞, e_j(λ)→E_j^D=((j−1/2)π/a)²/2 for j=1,2: minmax upper by extending zero on positive side of Dirichlet-at0 Neumann-at−a eigenfunctions. For lower choose orthonormal first j eigenvectors; from eigenvalue upper bound their H¹ norms bounded and positive-side mass²≤C/λ. Along subsequences Rellich compactness gives strong L² and weak H¹ limits, preserving orthonormality; limits vanish on [0,b], trace0 at0. For every vector in their limiting j-space, take same coefficient combination of approximating eigenvectors: form lower semicontinuity and spectral bound of that combination give Rayleigh ≤liminf e_j along subsequence attaining liminf. Dirichlet minmax gives e_j^D≤liminf. This establishes limits, in particular a uniform positive gap above E_a for e_2 at large λ.

For λ>E_a, write k=√(2e_1(λ)), ℓ=√(2(λ−e_1(λ))). Ground state on negative half equals C_λ cos(k(x+a)); on positive half equals C_λ cos(ka) cosh(ℓ(b−x))/cosh(ℓ b). Continuity at0 and matching derivative give

    k tan(ka)=ℓ tanh(ℓ b).                                      (3)

Ground positivity implies k<k_0=π/(2a) (strictly from no zero at0), and e_1→E_a says k→k_0. Set δ=k_0−k. Using cot(aδ)=1/(aδ)+O(δ), tanh(ℓ b)=1+O(e^-2ℓb), (3) first gives δ=Θ(1/ℓ), then

    δ = k_0/(aℓ)+O(ℓ^-2),
    ℓ=√(2λ)(1+O(λ^-1)),
    e_1(λ)=E_a−κ_a λ^-1/2+O(λ^-1).                            (4)

For precise first-order derivation multiply (3) by aδ: (k_0−δ)(1+O(δ²))=aδℓ(1+O(e^-2ℓb)); since k→k_0>0 yields δℓ→k_0/a and next error O(1/ℓ). Then (k_0²−k²)/2=k_0δ−δ²/2 gives coefficient κ_a=k_0²/(a√2). All estimates for fixed a,b>0.

Normalization: ℓ→∞, C_λ²→2/a because negative cosine squared integral →a/2 and positive side contribution relative C_λ² tends0 (φ(0)/C_λ=cos(ka)=O(ℓ^-1); cosh ratio ≤1, or sharper exponential decay). Also ∫_{−a}^0 φ_λ(x)dx=C_λ sin(ka)/k∼C_λ/k_0. Positive-side integral is ≤C_λ cos(ka)/ℓ because integral cosh ratio=tanh(ℓb)/ℓ. At0, φ_λ(0)=C_λ sin(aδ)∼C_λ k_0/ℓ. Consequently

    √λ φ_λ(0) ∫_{−a}^b φ_λ(x)dx → √2/a.                      (5)

This initial-boundary coefficient, unlike log spectral rate alone, is essential for (2).

## 3. Uniform spectral remainder and moving tilt

Let P_λ be ground-state orthogonal projection. For T≥1,

    E_0 e^-λ A_T
       = e^-T e_1(λ) φ_λ(0)⟨φ_λ,1⟩
         + [e^-H_λ (I−P_λ)e^-(T−1)H_λ 1](0).

The absolute remainder is at most C||1||_2 e^-(T−1)e_2(λ), with C independent of λ≥0. Indeed step killing nonnegative, so Feynman–Kac semigroup at time1 obeys |e^-H_λ f(0)|≤P_1^N |f|(0) where P_1^N ordinary Neumann heat semigroup. Its integral kernel row at0 has finite L² norm (compact interval), giving uniform C. Orthogonal complementary spectral norm is e^-(T−1)e_2, and operators commute with P_λ. This proves the uniform bound in the stronger evaluation-at-point sense; no uncontrolled sum of individual excited coefficients.

For fixed z>0 choose λ=z T². Since e_2→9E_a, the remainder multiplied by T e^(E_aT) vanishes exponentially. Ground exponent (4) gives (E_a−e_1(λ))T→κ_a/√z; coefficient (5) gives T φ_λ(0)⟨φ_λ,1⟩→(√2/a)/√z. Thus

    ∫ e^-zx μ_T(dx)
       =T e^(E_a T) E_0 exp(−z T² A_T)
       → (√2/a) z^-1/2 exp(κ_a z^-1/2), all z>0.             (6)

No interchange of fixed-time and large-time limits used.

## 4. Positive measure inversion

Expand the exponential in (6). Each term z^(-(j+1)/2) is the Laplace transform of x^((j−1)/2)/Γ((j+1)/2) on x>0. Nonnegative coefficients permit Tonelli, so (1) defines a locally finite measure (finite Laplace transform at every z>0), has the transform (6), and is atomless on [0,∞). Series converges locally uniformly on compact subsets of (0,∞) by ratio or Gamma separately even/odd terms, with integrable x^-1/2 near0. To see vague convergence, fix z_0>0 and use finite tilted measures e^-z_0x μ_T(dx); their total masses and all nonnegative Laplace transforms converge by (6) to those of e^-z_0x μ(dx). Standard continuity theorem for finite positive Laplace measures gives weak convergence, hence after removing the tilt on compact sets vague convergence. Since μ has no atom at0 or at x>0, μ_T([0,x])→μ([0,x]) for every x>0 (removing tilt bounded continuous there; interval endpoints continuity sets). Integrate positive series termwise using ∫_0^x t^((j−1)/2)dt=x^((j+1)/2)/((j+1)/2), giving (2). Positivity of R_a(x) makes the probability equivalence legitimate rather than only a zero limit.

The j=0 term gives R_a(x)∼(2√2/(a√π))√x for x↓0, reconciling the exact fixed-time coefficient of parent with its large-T leading j=0 killed-side eigenvalue, though the present proof genuinely treats the joint scale. Limit measure μ is not a probability; its total mass infinite, while original measures have diverging total masses T e^(E_aT). No global weak probability convergence or pointwise density of μ_T asserted. No claim at all x_T varying with T, or source full interior shape theorem beyond parent nonunimodality.
