# Arbitrarily fast almost-sure quantum dispersion in random lacunary crystals

Blake Stone — January 1, 2027

## Abstract

Leclerc–Sabri–Sahlsten proved deterministic arbitrarily fast polynomial dispersion for lacunary long-range crystals and explicitly asked in §1.6(b) whether a random analogue has arbitrarily fast almost-sure dispersion. He subsequently proved pathwise fast dispersion for modulators bounded above and away from zero. We extend the affirmative result to independent bounded nonnegative multipliers whose common characteristic function tends to zero (in particular uniform multipliers, with no positive lower bound). For a sufficiently large fixed integer lacunarity and amplitudes with fixed exponential parameter sufficiently close to one, the full propagator norm decays almost surely as any prescribed inverse power of time. A fourth-moment transfer estimate uses the classical additive-energy bound for convex sets to control four-coordinate cancellations uniformly on all shifted preimage grids. A Wiener-algebra tail split and a complex-strip bound handle the full spatial supremum and all real times. The result is not a claim of arbitrary decay for fixed model parameters, nor a solution of the separate Bernoulli or multiplicative-cascade problems.

## 1. Exact question, statement and scope

Let λ≥2 be an integer and 0<μ<1. Let (c_j)_{j≥0} be independent and identically distributed random variables with values in [0,1]. Assume their characteristic function φ(u)=E exp(iu c_0) satisfies φ(u)→0 as |u|→∞, that is, the common probability law is Rajchman. Every probability law with an integrable density has this property by the Riemann–Lebesgue lemma. In particular the uniform law on [0,1] is allowed. Work on l²(Z), with the symmetric translation-invariant Hamiltonian

    (Hψ)(n)=Σ_{j≥0} μ^j c_j [ψ(n+λ^j)+ψ(n−λ^j)].

It is a bounded self-adjoint operator because the weights are summable. Its Floquet symbol and integral kernel, with normalized Haar measure dm=dθ/(2π), are

    h(θ)=2 Σ_{j≥0} μ^j c_j cos(λ^j θ),
    K_t(n)=∫ exp(−it h(θ)−inθ) dm(θ),
    D(t)=sup_{n∈Z}|K_t(n)|=||exp(−itH)||_{l¹→l∞}.       (1)

The final equality follows by convolution and testing the unit point mass. The adjacency graph has one vertex per fundamental cell, with hopping at the lengths λ^j. Under the Rajchman condition the law has no atoms, by the classical squared-Cesàro Fourier identity, so all c_j>0 almost surely. In particular the graph is connected (length 1) and nonlocally finite almost surely. No spatially varying disorder or finite-range approximation is being identified with this model.

**Theorem 1.** There is an absolute integer λ₀≥2 with the following property. For every integer λ≥λ₀ there exists q_λ with 0<q_λ<1/λ, independent of the common Rajchman law, such that for every 1/λ<μ<1 and every b>0 satisfying

    [log(1/q_λ)−log λ]/log(1/μ)>5b+1,                    (2)

almost surely D(t)=O_{ω,λ,μ,b}(|t|^{−b}) as |t|→∞. The proof permits q_λ≤C λ^{−3/2} with an absolute C.

In particular, for every prescribed positive real b, every fixed 0<μ<1, and every permitted common law, all sufficiently large integers λ give almost-sure decay with exponent b in that single random model. Alternatively fix λ large and choose μ sufficiently close to one. The probability-one statement is for each fixed choice of parameters, with no simultaneous uncountable-parameter claim. For every nonnegative integer k one can choose parameters so that the point spectral measure has a C^k density almost surely, and hence the operator is purely absolutely continuous.

The source is G. Leclerc, M. Sabri and T. Sahlsten, *Arbitrarily Fast Quantum Dispersion in Long-Range Crystals*, [arXiv:2608.27326v2](https://arxiv.org/pdf/2608.27326v2), §1.6(b), explicitly considering iid hopping multipliers w_{λ^j}=μ^j X_j and asking whether arbitrary polynomial dispersion holds almost surely when λ is sufficiently large relative to μ^{-1}. Their deterministic Theorems 1.1–1.2 are prior and use a much more general dynamical Fourier-decay mechanism. Zixuan He [5], WRS-P004515-v1, 10 December 2026, actual Theorems 1–2, subsequently proves pathwise fast dispersion for any positive amplitudes with deterministic upper and lower consecutive-ratio bounds and an exponential logarithmic rate, including deterministic or random geometric modulators bounded away from zero, and bounded positive multiplicative factors. His final section explicitly leaves weaker factor conditions open. The present iid Rajchman theorem removes the lower-bound assumption on multipliers: positive near-zero values are allowed and the ratios need not have a uniform positive bound. In the overlapping bounded-away-from-zero case this is an alternative proof and a more explicit sufficient grid exponent, not a first affirmative result. The present result replaces the deterministic coefficients by independent Rajchman multipliers and gives the arbitrary-prescribed-exponent conclusion. It does not assert that all parameter pairs in their deterministic theorem work in the random model, does not settle atomic-law or multiplicative-cascade variants in that paragraph, and does not claim exponential time decay. Our preceding random full-frequency power-law companion [3] gave sharp rough and critical polynomial exponents; its geometric Fourier-block estimate is not applicable to the lacunary indices λ^j. Here the new step is an additive-combinatorial cancellation estimate on the preimage grid of an expanding map.

## 2. Uniform four-coordinate cancellation on lacunary grids

We use the classical Garaev–Konyagin additive-energy bound for a finite strictly convex set A of reals, that is, one whose increasing listing has strictly increasing consecutive gaps:

    E(A)=#{(a₁,a₂,a₃,a₄)∈A⁴:a₁+a₂=a₃+a₄}
         ≤ C_E |A|^{5/2}.                              (3)

This is stated explicitly, with attribution and exact definition, by Schoen–Shkredov [2], arXiv:1105.3542, p.1. No new energy theorem is claimed.

For an integer λ≥2, let the four shifted grids have real offsets x_i∈[0,2π], i=1,2,3,4. For d_i∈{0,...,λ−1}, set

    u_i(d_i)=cos((x_i+2πd_i)/λ),     ε_i∈{−1,1}.

The signs will later be two positive and two negative, but the counting lemma holds for every fixed sign pattern.

**Lemma 2.** With an absolute C₀, uniformly over all offsets and signs,

    #{d∈{0,...,λ−1}⁴: Σ_i ε_i u_i(d_i)=0}≤ C₀ λ^{5/2}.   (4)

**Proof.** Each grid of angles is equally spaced in [0,2π], including possible endpoints. Partition it into at most four consecutive blocks by the quadrant boundaries 0,π/2,π,3π/2,2π (assign each boundary to one adjoining block, so each angle is assigned once). On each quadrant the cosine is strictly monotone, except derivative zero at possible endpoints which does not compromise strict monotonicity, and it has constant strict curvature sign on the interior. Thus the sampled values within each block are distinct. Successive differences are strictly monotone: this follows by integrating the strictly monotone first derivative over consecutive equal-sized subintervals. After ordering the values increasingly and, if necessary, negating them and reversing the ordering, the resulting set is strictly convex in the definition of (3). Translation, reflection and sign do not change additive energy. Blocks of size at most two also obey (3) upon increasing its absolute constant. This argument treats any repeated cosine values in different blocks as separate preimage choices, without pretending that the entire grid is a set of distinct values.

Fix one block for each coordinate and absorb ε_i into its values A_i. Write r_{A+B}(s) for the number of pairs from A×B summing to s, and r_{A−A}(s) similarly. All sums here are finite, over the possible real values. The standard pairing identity, obtained by equating a+b=a'+b', gives

    Σ_s r_{A+B}(s)^2=Σ_s r_{A−A}(s)r_{B−B}(s)
                    ≤ [E(A)E(B)]^{1/2}.

The number of four-term zeros for the four blocks is

    Σ_s r_{A₁+A₂}(s) r_{A₃+A₄}(−s)
       ≤ [E(A₁)E(A₂)E(A₃)E(A₄)]^{1/4}
       ≤ C_E λ^{5/2},

by Cauchy–Schwarz and (3). Sum over at most 4⁴ block choices to obtain (4). Since each grid index occurs in exactly one block, multiplicities across blocks are included. □

For every fixed λ, put M_λ=min(λ⁴, ceil(C₀ λ^{5/2})). There exists η_λ>0 such that the same upper bound M_λ holds uniformly for the strict inequality

    |Σ_i ε_i u_i(d_i)|<η_λ.                              (5)

Indeed otherwise there would be offsets and signs with at least M_λ+1 near-zero grid quadruples at tolerances tending to zero. Pass to a subsequence on which the offset vectors converge in the compact cube [0,2π]^4, the signs are fixed, and a fixed subset of M_λ+1 quadruples witnesses the violation (the choices are finite). Continuity gives M_λ+1 exact zeros at the limit, contradicting (4). This proves a uniform strictly positive tolerance, with no need to estimate it explicitly. If the bound M_λ=λ^4 the claim is immediate, though we will choose λ much larger. Define

    q_λ = M_λ/λ⁴ + λ^{−2}.

For all sufficiently large λ this satisfies q_λ≤C λ^{−3/2}<1/λ. Fix this λ from now on.

Let T:(R/2πZ)^4→(R/2πZ)^4 multiply every angular coordinate by λ. This map preserves normalized Haar measure d m₄. Its elementary transfer operator is

    (L g)(x)=λ^{−4} Σ_{d∈{0,...,λ−1}⁴} g((x+2π d)/λ).

For any nonnegative measurable g and f, direct partition of the integration domain into inverse branches gives

    ∫ g(x) f(Tx) dm₄(x)=∫ (L g)(x) f(x) dm₄(x).         (6)

Write F(x)=Σ_i ε_i cos x_i. For s≥0 set g_s(x)=|φ(2sF(x))|≤1. By the Rajchman assumption, choose a finite s₀≥1 depending on η_λ and the law so large that |φ(z)|≤λ^{−2} whenever |z|≥2s₀η_λ. Then (5) implies for every s≥s₀,

    ||L g_s||∞≤ M_λ/λ⁴ + λ^{−2}=q_λ.                    (7)

Indeed a fraction at most M_λ/λ⁴ of the inverse branches have |F|<η_λ, where simply use the bound one, while every other branch has |2sF|≥2s₀η_λ. This is the step that gains more than one inverse factor of λ per active level. It makes no assertion about characteristic functions of atomic common laws.

## 3. Fourth moments uniformly in the spatial index

For J≥0 truncate the symbol to

    h_J(θ)=2 Σ_{j=0}^J μ^j c_j cos(λ^j θ),
    K_{t,J}(n)=∫ exp(−it h_J(θ)−inθ) dm(θ).

Expanding the fourth absolute moment produces an integral over four angle variables with two signs plus and two minus. The extra spatial Fourier factors have modulus one, including when n=0. Independence of c_j gives

    E |K_{t,J}(n)|⁴
      ≤∫ Π_{j=0}^J g_{t μ^j}(T^j x) dm₄(x),             (8)

for t≥0, and this bound is uniform in all integer n. For completeness, one expands K² over two coordinates and its complex conjugate over the other two; the law of each c_j is integrated against the sum of its four cosine coefficients, yielding φ at argument ±2t μ^j F(T^j x). Taking absolute values gives (8).

If t μ^j≥s₀ for j=0,...,J_*≤J, each corresponding g obeys (7). Discard all remaining factors, which are bounded by one. Repeated application of (6) from the earliest factor gives

    E |K_{t,J}(n)|⁴ ≤ q_λ^{J_*+1}.                      (9)

Explicitly the first integration is at most q_λ times the integral of the remaining factors, with each T iterate one smaller. Iterate this inequality until no factors remain. This is a deterministic bound from the transfer operator; independence beyond the original c_j is neither assumed nor needed between expanding-map iterates.

Put a=log(1/μ)>0 and γ=log(1/q_λ)/a. On a dyadic time block [T,2T] with T=2^m≥2, choose the same truncation

    J=J(T)=floor(log T/a).

Then 1≤T μ^J<μ^{-1}, so for t∈[T,2T] all but a fixed number of the first J+1 levels satisfy t μ^j≥s₀. More precisely j≤J−C suffices for a fixed integer C with μ^{−C}≥s₀; if this index bound is negative we can enlarge the constants on finitely many early blocks. It follows from (9) that for every t in the block and every n,

    E |K_{t,J(T)}(n)|⁴ ≤ C_{λ,μ,law} T^{−γ}.          (10)

The multiplicative constant from finitely many discarded levels is harmless. No distributional regularity rate such as polynomial decay of φ is needed, merely its limit zero.

## 4. Full spatial supremum and continuous time

A high-frequency tail of the Hamiltonian is handled at constant cost in Wiener algebra, not by discarding its Fourier coefficients at a prescribed small error. For a periodic function f with absolutely summable Fourier coefficients put ||f||_A=Σ_{n∈Z}|fhat(n)|. The inequality ||fg||_A≤||f||_A||g||_A follows from convolution, so ||exp(f)||_A≤exp(||f||_A) for f∈A. For t∈[T,2T] and J=J(T),

    t||h−h_J||_A ≤ 2t Σ_{j>J} μ^j
                  = 2t μ^{J+1}/(1−μ) ≤ 4/(1−μ).

As exp(−ith)=exp(−ith_J) exp(−it(h−h_J)), its Fourier coefficients are convolutions. Therefore, for every realization and every such t,

    D(t) ≤ exp(4/(1−μ)) sup_n |K_{t,J}(n)|.              (11)

The coefficient sequence of exp(−ith_J) is also in Wiener algebra; the inequality can equivalently be obtained by absolutely convergent Fourier convolution. The full (untruncated) supremum is thus controlled without increasing the number of levels as the desired decay exponent increases.

We next bound large modes of the low symbol by a complex-strip estimate. Since μλ>1, for |y|≤λ^{-J} and 0≤j≤J we have λ^j |y|≤1. From the elementary imaginary-part formula for the cosine at θ+iy, the bound sinh z≤Cz for 0≤z≤1, and the geometric sum,

    |Im h_J(θ+iy)| ≤ C λ^{−J} Σ_{j=0}^J (μλ)^j
                  ≤ C_{λ,μ} μ^J.

The constant is uniform over θ,y and all realizations. Since t μ^J≤2μ^{-1} on the time block,

    |exp(−it h_J(θ+iy))|≤C_{λ,μ}                       (12)

on this strip. The finite symbol is entire and 2π-periodic. Shifting the Fourier contour to y=−sgn(n) λ^{-J}, with periodic vertical sides cancelling because n is an integer, gives

    |K_{t,J}(n)| ≤ C_{λ,μ} exp(−|n| λ^{−J}).            (13)

The argument uses no bound on the real part of the symbol and no approximation of the truncated propagator. Choose a fixed B>b+1. For |n|>B λ^J log T, (13) is O(T^{-B}) uniformly in t∈[T,2T]. Thus there are only O(λ^J log T)=O(T^{log λ/a} log T) relevant modes for this block, regardless of the desired b (apart from a constant factor).

There is a deterministic uniform Lipschitz bound in time,

    |K_{t,J}(n)−K_{s,J}(n)|≤ ||h_J||∞ |t−s|
                         ≤ [2/(1−μ)] |t−s|.           (14)

Take a time mesh of spacing at most T^{-b} on [T,2T], with O(T^{b+1}) points. By Markov's inequality and (10), for any relevant mode and mesh time,

    Pr(|K_{t,J}(n)|>T^{−b})≤ C T^{4b−γ}.

A union bound over all modes and mesh times shows the probability of any failure on the mesh is at most

    C (log T) T^{log λ/a+5b+1−γ}.                     (15)

Under (2) the exponent is strictly negative, so (15) is summable over dyadic T. The first Borel–Cantelli lemma gives almost surely that only finitely many blocks have any mesh failure. Independence across blocks is not used. On the remaining blocks, (14) extends the bound O(T^{-b}) to all t; (13) handles all excluded modes. Apply (11) and T≤t≤2T to obtain D(t)=O(t^{-b}) for all sufficiently large positive t. Negative times follow by complex conjugation and Fourier reflection because h is real. This proves the main conclusion of Theorem 1.

## 5. Spectral regularity and choice of parameters

For λ chosen sufficiently large, q_λ≤C λ^{-3/2}<1/λ, so κ_λ=log(1/q_λ)−log λ≥(1/2)log λ−log C→∞. Thus for any fixed a=log(1/μ)>0 and prescribed b>0, every sufficiently large integer λ satisfies μλ>1 and (2). Alternatively, for a fixed sufficiently large λ one can choose any

    0<a<min(log λ, κ_λ/(5b+1)),     μ=e^{-a}.

Then μλ>1 and (2) holds. This verifies the entire quantifier statement, including the source's large-lacunarity formulation at fixed μ: arbitrarily large b is obtained by choice of fixed parameters, with the common law remaining fixed if desired. There is no claim of superpolynomial dispersion in a fixed model. The compactness tolerance η_λ and law threshold s₀ affect constants and finite starting times, not the exponent.

The point spectral measure for δ₀ is ν=h_*m, with Fourier transform K_t(0). Take b>k+1 for a fixed nonnegative integer k. The already proved almost-sure bound implies ∫ (1+|t|)^k |K_t(0)|dt<∞: near the origin use |K_t(0)|≤1, and at infinity the claimed integrability. Fourier inversion for finite measures then supplies a continuous density of ν with k continuous derivatives, differentiation being justified by dominated convergence. Every scalar spectral measure is absolutely continuous because after Fourier transform the operator is multiplication by h; the scalar measure of a vector ψ has the form h_*(|ψhat|² m) and is dominated in the sense of absolute continuity by h_*m. Thus the spectral conclusion holds for the same parameters and proves Theorem 1 completely.

The proof attacks the random lacunary part of the open paragraph directly. It is distinct from the deterministic source results and from our prior all-frequency rough random dispersion. It uses no Gaussian approximation, central limit theorem or local-time input. The only distribution assumption is vanishing characteristic function at infinity. In particular it does not establish this conclusion for Bernoulli hopping (whose characteristic function does not vanish), nor for multiplicative random amplitudes, whose dependence across levels would break (8). Those remain separate questions.

## References and exact prior scope

[1] Gaétan Leclerc, Mostafa Sabri and Tuomas Sahlsten, *Arbitrarily Fast Quantum Dispersion in Long-Range Crystals*, [arXiv:2608.27326v2](https://arxiv.org/pdf/2608.27326v2), actual §1.6(b) random/multiplicative hopping question; Theorems 1.1–1.2 deterministic arbitrarily fast polynomial dispersion explicitly credited.

[2] Tomasz Schoen and Ilya D. Shkredov, *On Sumsets of Convex Sets*, [arXiv:1105.3542v1](https://arxiv.org/pdf/1105.3542), actual p.1 convex set consecutive-gap definition and attribution to Konyagin and Garaev independently of E(A)<< |A|^{5/2}; §2 defines the exact convolution energy used above. We use this earlier classical theorem, not the stronger new sumset estimates of their paper.

[3] Blake Stone, *Random, generic and periodic long-range crystals: spectral types, dispersion, and exact transport phases*, January 1, 2027, [immutable companion](https://github.com/blakestone-x/math/blob/3ea989871bea0aa59631b2262360da3f6f11873b/Mathematical-Physics/KernerPostSabriTaufer-NonlocallyFiniteCrystals-Problems9-2-and9-7-GenericSingularContinuous-SmoothSpectralEngineering-20270101/RandomGenericPeriodic-ExactSpectralTransportPhases/paper.md). The full-frequency iid power-law model and its transport mechanism differ from the lacunary random model addressed here.

[4] Joachim Kerner, Olaf Post, Mostafa Sabri and Matthias Täufer, *The curious spectra and dynamics of non-locally finite crystals*, Communications in Mathematical Physics (2025), DOI 10.1007/s00220-025-05346-x, [arXiv:2411.14965](https://arxiv.org/pdf/2411.14965), the original long-range crystal model.

[5] Zixuan He, *Quenched dispersion and second-moment transitions for positive lacunary hopping*, WRS-P004515-v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P004515/v/1/paper.pdf. Actual Theorems 1–2 give the pathwise ratio-bounded and strictly-positive bounded-modulator/product results. The distinct current result is the iid Rajchman family without a uniform lower amplitude bound, and the convex-energy proof. No first-claim for the overlapping subclasses, atomic-law or fixed-parameter superpolynomial claim.
