# Quantitative Gaussian simulation of copywise separable local statistical experiments

January 2, 2027

## Abstract

For the local faithful finite-dimensional model τ+n^{-1/2}Σ_a θ_a X_a and its k-dimensional symmetric-logarithmic-derivative Fisher matrix F, the preceding work proves qualitative compact-parameter Gaussian dominance over arbitrary fully separable measurements across copies. We now supply an explicit uniform polynomial rate and a direct simulation kernel. For every α<1/(k+5), a classical Gaussian shift with mean Fθ and covariance F can simulate the classical outcome law of every finite-outcome SEP POVM on n copies to total variation O(n^{-α}), uniformly for θ in a fixed compact set and uniformly in the measurement. The proof uses exponential concentration of empirical observed information from the exact product-posterior identity, a conditional Gaussian enlargement, complex product likelihood normalization to control its characteristic function, and weighted Fourier inversion. For repeated joint spectral measurement of commuting SLDs the reverse simulation error is O(n^{-α/2}), so their classical experiment approaches the SLD Gaussian experiment at an explicit polynomial Le Cam rate. These rates are sufficient uniform bounds, not claimed optimal.

## 1. Input and statements

We use the notation and basic identities of the accompanying SEP LAN manuscript. The state τ is faithful on a fixed finite-dimensional Hilbert space and the traceless Hermitian tangent matrices X_1,...,X_k are real-linearly independent, so their SLD Fisher matrix 

    F_{ab}=Re Tr τ L_a L_b,     X_a=(τ L_a+L_a τ)/2

is strictly positive definite. For a compact parameter set Θ⊂R^k consider

    ρ_{n,θ}=τ+n^{-1/2} X_θ,    X_θ=Σ_a θ_a X_a.

This is a faithful density matrix for all sufficiently large n, uniformly in Θ. A finite-outcome SEP POVM on n copies may be refined into nonzero positive product effects

    M_z=⊗_{i=1}^n E_{z,i},   Σ_z M_z=I^{⊗n}.                    (1)

Under the reference state τ^{⊗n}, the outcome law is

    ν_n(z)=∏_i e_{z,i},    e_{z,i}=Tr τ E_{z,i}.

Define u_{z,i}∈R^k, W_n∈R^k and V_n in the symmetric matrix space by

    (u_{z,i})_a=Tr X_a E_{z,i}/e_{z,i},
    W_n=n^{-1/2} Σ_i u_{z,i},   V_n=n^{-1} Σ_i u_{z,i}u_{z,i}^T.

All u_{z,i} are uniformly bounded, and so are all V_n. The exact likelihood and its uniform local expansion are

    L_{n,θ}(z)=∏_i (1+θ^T u_{z,i}/sqrt(n)),
    log L_{n,θ}=θ^T W_n-θ^T V_n θ/2+O_Θ(n^{-1/2}).             (2)

The reference posterior states 

    ω_{z,i}=τ^{1/2} E_{z,i} τ^{1/2}/e_{z,i}

obey the exact mixture identity

    Σ_z ν_n(z) ⊗_i ω_{z,i}=τ^{⊗n}.                            (3)

These identities hold for arbitrary fully separable product refinements, not just LOCC. The ordinary Fisher-information covariance cancellation from product effect normalization is due to Gill–Massar [2]; the posterior mixture and full likelihood use in the preceding SEP LAN manuscript give the qualitative exact local Gaussian upper experiment. Here we use them quantitatively.

Denote by G_{F,θ} the normal distribution N(Fθ,F) on R^k. For a classical Markov kernel K from the Gaussian sample space to a measurement outcome space, let ||K G_{F,θ}-P_{n,θ}^M||_TV be the total variation distance between simulated and actual outcome distributions. The prior SEP LAN qualitative result is

    sup_{M SEP} inf_K sup_{θ∈Θ} ||K G_{F,θ}-P_{n,θ}^M||_TV →0.

We prove the following rate.

**Theorem 1.** For every 0<α<1/(k+5) and every compact Θ there exist finite constants C,n_0 depending only on τ, the tangent matrices, Θ and α such that for n≥n_0,

    sup_{M finite-outcome SEP} inf_K sup_{θ∈Θ}
             ||K G_{F,θ}-P_{n,θ}^M||_TV ≤ C n^{-α}.             (4)

No restriction on the outcome count, local factor norms before normalization, or local implementation tree is imposed.

**Theorem 2.** If all the SLDs L_a commute pairwise (in particular k=1), repeated joint spectral measurement gives a classical experiment E_n with Le Cam distance to G_F on Θ bounded by C n^{-α/2}, for every α as above. More generally a repeated fixed one-copy POVM of positive definite attainable Fisher matrix J gives the same two-way rate to G_J=N(Jθ,J) with J used in the construction. If J is singular, reduce to its support and apply the bound in the smaller number of active parameter directions; the null directions do not change the measured likelihood.

In the commuting-SLD case, composing the reverse kernel of Theorem 2 with (4) gives sup_{M SEP} δ(E_n,P_n^M;Θ)=O(n^{-α/2}), where E_n is repeated joint spectral measurement. This is a quantitative form of the class-relative asymptotic sufficiency condition proposed by Lahiry [3, pp. 38–39]. The rates refer to approximation of classical outcome laws on a fixed compact local parameter set, not computational gate complexity, arbitrary finite-separation states, or the unrestricted quantum LAN rate. We prove the results by explicit kernels from an augmented classical score law.

## 2. Exponential concentration from tensor posterior normalization

For any fixed collection of identical one-copy Hermitian matrix A, with expectation m_A=Tr τ A, local posterior expectation is q_i(z)=Tr ω_{z,i} A. By scalar Jensen in the spectral law of A and (3), for every real t,

    E_{ν_n} exp[t Σ_i (q_i-m_A)]
       ≤ [Tr τ exp(t(A-m_A I))]^n
       ≤ exp(C_A n t²).                                       (5)

The second bound follows from the elementary bounded-variable moment-generating estimate: for a scalar random variable supported in an interval of length R, the second derivative of its tilted log mgf is a variance at most R²/4, so the centered log mgf is at most R² t²/8. No independence of the original measurement's outcome factors is assumed. Chernoff's scalar Markov bound gives, uniformly over all product refinements,

    ν_n{|n^{-1} Σ_i q_i-m_A|>ε} ≤2 exp(-c_A n ε²)              (6)

whenever A is not constant under τ; for a constant score the assertion is immediate. The constants can be chosen uniform for a fixed finite list of matrices.

Apply first to A_h=τ^{-1/2}X_h τ^{-1/2}, where X_h=Σ_a h_a X_a and h∈R^k. Then Tr τ A_h=0 and q_i=h^T u_{z,i}; (5) with t=1/sqrt(n) gives the uniform vector subGaussian estimate

    E exp(h^T W_n) ≤ exp(C ||h||²)  for every h∈R^k.            (7)

In particular tails of ||W_n|| are bounded by C exp(-c R²) at R≥0, by applying one-dimensional exponential Markov bounds to each coordinate and the union bound.

Next set Y_{ab}=(L_a τ L_b+L_b τ L_a)/2 and v_{z,i,ab}=Tr Y_{ab} E_{z,i}/e_{z,i}. The SLD Cauchy–Schwarz inequality implies

    u_{z,i}u_{z,i}^T≤v_{z,i},   Tr Y_{ab}=F_{ab}.

Apply (6) to the finite family A_{ab}=τ^{-1/2}Y_{ab} τ^{-1/2}. Their posterior expectations are v_{z,i,ab}. A union bound over entries, using e.g. ||matrix||≤k max |entry|, shows

    ν_n{||(1/n)Σ_i v_{z,i}-F||>ε} ≤ C exp(-c n ε²)             (8)

with fixed constants, for all ε>0. Since V_n≤(1/n)Σ_i v_{z,i}, it follows that the good event

    G_n={V_n≤F+ε I}

has complement bounded by

    ν_n(G_n^c)≤ C exp(-c n ε²).                               (9)

All inequalities are in the real Loewner order when applied to the symmetric information matrices. This exponential good-event estimate is stronger than the L² covariance estimate used for the qualitative weak-limit argument.

## 3. Conditional Gaussian enlargement and characteristic functions

Fix α in the asserted range and choose ε=n^{-α}. Put F_ε=F+2ε I. For each product-refinement outcome z define a covariance matrix

    C_n(z)= F_ε-V_n(z)   if z∈G_n,
            ε I          if z∉G_n.                             (10)

It always satisfies C_n≥ε I and ||C_n||≤||F||+2 for n sufficiently large (use V_n≥0 on the good event). Under the base outcome law ν_n, adjoin an independent standard Gaussian G on R^k and form

    Z_n=W_n+C_n^{1/2} G.

This is a classical randomization of the outcome. Let μ_n be its reference marginal distribution, and let γ_n=N(0,F_ε) be the target centered Gaussian. Their characteristic functions are

    φ_n(ξ)= E exp(i ξ^T W_n - ξ^T C_n ξ/2),
    φ_ε(ξ)=exp(-ξ^T F_ε ξ/2).

Since both covariances are at least ε I,

    |φ_n(ξ)|≤e^{-ε ||ξ||²/2},
    |φ_ε(ξ)|≤e^{-ε ||ξ||²/2}.                                 (11)

Thus both distributions have densities by Fourier inversion and their high frequency tails are directly controlled.

The key additional fact, valid for every real ξ and integer n, is the *complex* likelihood normalization

    E A_n(ξ)=1,   A_n(ξ)=∏_i (1+i ξ^T u_{z,i}/sqrt(n)).        (12)

To prove it expand the left-hand side using ν_n and (1):

    E A_n(ξ)
      = Σ_z Tr [ (τ+i X_ξ/sqrt(n))^{⊗n} M_z ]
      = [Tr(τ+i X_ξ/sqrt(n))]^n=1.

This uses only the polynomial tensor identity and traceless X_ξ. It does not require the complex insertion to be a physical state. It is the complex analogue of the positive likelihood identity in the qualitative LAN argument.

Choose a fixed β such that

    α/2 < β < (1/2-α)/(k+3).                                  (13)

Such a number exists precisely because α<1/(k+5). In particular β<1/[2(k+3)]≤1/8 and 3β<1/2. Also 2β<1-2α since α<1/(k+5)≤1/6. Put R=n^β. For ||ξ||≤R and n sufficiently large, the absolute values of ξ^T u_{z,i}/sqrt(n) are at most 1/2 uniformly in z. The principal complex log expansion gives

    log A_n(ξ)=i ξ^T W_n + (1/2)ξ^T V_n ξ + r_n(z,ξ),
    |r_n(z,ξ)|≤C ||ξ||³/sqrt(n),                               (14)

where the log of the product is interpreted as the sum of the individual near-zero logs (only its exponential is used). In particular, if

    B_n(ξ)=exp(i ξ^T W_n + ξ^T V_n ξ/2),

then, because R³/sqrt(n)→0,

    |A_n(ξ)-B_n(ξ)|
       ≤ C ||ξ||³ n^{-1/2} exp(ξ^T V_n ξ/2).                  (15)

On the good event the contribution to φ_n is exactly e^{-ξ^T F_ε ξ/2} B_n(ξ). Subtract the same prefactor times E A_n(ξ)=1. The triangle inequality and (15) give on ||ξ||≤R

    |φ_n(ξ)-φ_ε(ξ)|
      ≤ C ||ξ||³ n^{-1/2} e^{-ε ||ξ||²/2}
           + ν_n(G_n^c)[1+exp(C R²)].                        (16)

For the first term use F_ε−V_n≥ε I on the good event. For the bad contribution the actual characteristic integrand has modulus at most one, and the prefactor times |A_n| is bounded by exp(CR²) using the deterministic bound on V_n and (14); we do not use the good-event matrix relation there. Equation (9) bounds the bad term by C exp(-c n^{1-2α}+C R²). By 2β<1-2α this is exponentially small in a positive power of n.

Integrating (16) over the ball ||ξ||≤R (even dropping its Gaussian factor) gives

    C n^{-1/2} R^{k+3} + C R^k exp(-c n^{1-2α}+C R²).          (17)

On its complement, (11) bounds the characteristic difference's integral by

    C ε^{-k/2} exp(-ε R²/4)                                   (18)

for large n. The standard Gaussian-tail integral estimate (18) follows by splitting the exponent into two halves and bounding one half by its value at R, while integrating the other half over all of R^k. Since 2β>α, this also is exponentially small in a positive power of n. Fourier inversion for the two densities therefore gives the uniform sup-norm estimate

    sup_z |f_{μ_n}(z)-f_{γ_n}(z)| ≤ C n^{-ζ},
    ζ=1/2-β(k+3)>α,                                           (19)

up to the negligible exponentially small terms. Constants depend only on the fixed data, dimension and the chosen α,β, and not on the measurement.

## 4. Weighted total variation and direct simulation kernels

The reference law μ_n is uniformly subGaussian. Indeed from (7) and the bounded covariance C_n,

    E exp(h^T Z_n)
       =E exp(h^T W_n+h^T C_n h/2)
       ≤ exp(C ||h||²).

The target reference γ_n is likewise uniformly subGaussian. For any fixed B≥0 both distributions consequently have uniformly bounded exponential moments of B||Z||, and the weighted tail obeys

    ∫_{||z||>S} e^{B ||z||} dμ_n(z) ≤ C_B exp(-c_B S²),

and similarly for γ_n. This follows by the coordinate Markov tail bound and Cauchy–Schwarz with the bounded moment of exp(2B||Z||); constants may be adjusted for small S.

Let B be a bound on ||θ|| in the compact Θ. Choose S=√(C_3 log n) with C_3 large enough that the weighted tails are O(n^{-ζ}). On ||z||≤S, (19) gives an upper bound on the integral of the weighted density difference by

    C n^{-ζ} S^k e^{B S}
           = n^{-ζ+o(1)}.

Since ζ>α, the sum of the interior and tail bounds is O(n^{-α}). In particular, for the Gaussian likelihood

    g_{ε,θ}(z)=exp(θ^T z-θ^T F_ε θ/2),

we have uniformly in θ∈Θ,

    ∫ g_{ε,θ}(z) |f_{μ_n}(z)-f_{γ_n}(z)| dz ≤ C n^{-α}.       (20)

The quadratic prefactor in g is bounded (indeed at most one), so this is precisely the weighted variation estimate just proved. The weighted reference f_{μ_n} need not integrate to one; the estimate is for finite measures and is still valid.

Under the base joint law of refinement outcome z and the adjoined Gaussian Z_n, choose a regular conditional probability kernel R_n from the Gaussian variable Z_n to the finite outcome set. Such a kernel exists (it can explicitly be computed from the finite mixture of strictly positive covariance normal densities and reference weights ν_n). We show that R_n applied to the *actual target Gaussian shift* G_{F_ε,θ}=N(F_ε θ,F_ε) simulates the measurement at local parameter θ.

First compare that normalized Gaussian input measure g_{ε,θ} dγ_n to the tilted augmented reference measure g_{ε,θ} dμ_n. Applying R_n changes the total variation of finite signed measures by at most the total variation before application, so (20) proves their output laws differ in L¹ by at most C n^{-α}. The output of R_n from the tilted augmented reference measure has outcome density relative to ν_n exactly

    m'_θ(z)= E[g_{ε,θ}(Z_n)|z]
           = exp(θ^T W_n + θ^T(C_n-F_ε) θ/2).                (21)

On the good event C_n=F_ε−V_n, this coincides with g_θ(W_n,V_n)=exp(θ^T W_n-θ^TV_nθ/2). By (2), its difference from the actual likelihood L_{n,θ} on this event is at most C n^-1/2 times that approximate likelihood. Its expectation is at most C n^-1/2 using the uniform exponential moment of W_n. On the bad event both m'_θ and L_{n,θ} are bounded by C exp(B||W_n||) uniformly in θ: the covariance terms are deterministically bounded, and the local expansion (2) holds on all outcomes. Cauchy–Schwarz, (7), and (9) therefore bound the bad-event contribution to the L¹ difference by C exp(-c n ε²/2). Thus

    E_{ν_n}|m'_θ-L_{n,θ}| ≤ C(n^{-1/2}+exp(-c n ε²/2)),        (22)

uniformly on Θ and all measurements.

Combining (20)–(22) gives a Gaussian-to-refinement-outcome kernel R_n with uniform total variation simulation error O(n^-α) for G_{F_ε,θ}. The small perturbation from F to F_ε costs O(ε)=O(n^-α) in total variation of these Gaussian shifts uniformly on Θ. For example their Gaussian relative entropy is O(ε²) by the explicit formula for the covariance and mean terms: F is fixed positive definite, every eigenvalue perturbation of F^{-1/2}F_ε F^{-1/2} is O(ε), the function x-1-log x is O((x-1)²) there, and the mean difference 2ε θ is uniformly O(ε). Pinsker's inequality gives the required total variation estimate. Therefore one can simply supply the sample from G_{F,θ} to R_n and incur the same order of error. Coarsening outcomes back to the original SEP measurement contracts total variation, proving (4).

This construction gives a direct kernel rather than an existence-only compactness argument, although the dimension of its stored outcome representation may still grow with the measurement and n. All constants remain independent of the number of outcomes.

## 5. Reverse simulation for repeated SLD and fixed POVM experiments

Suppose first that the SLDs commute and measure their common spectral projections on each copy. Under τ reference these scores are independent and identically distributed, bounded and have mean zero and covariance F. Thus the empirical second-moment matrix V_n concentrates on both sides of F:

    ν_n{||V_n-F||>ε} ≤ C exp(-c n ε²).                          (23)

One can apply the bounded-variable mean estimate to each entry of u_i u_i^T, using independence here, followed by the entrywise union bound.

Replace the good event in Section 3 by the stronger event ||V_n-F||≤ε. It still gives (9), and on it

    ε I≤C_n=F_ε-V_n≤3 ε I.

Define C_n=εI off it as before. All the preceding characteristic, density, weighted variation and likelihood estimates hold without any changes: they used only the good-event upper relation V_n≤F+εI and exponential probability of its complement. In particular (20) and (22) remain valid.

From the actual measured outcome z, simulate Z_n directly by the conditional Gaussian N(W_n,C_n) of (10). We compare its law under the parameter θ to the normalized Gaussian target. Under the joint reference law, tilting by g_{ε,θ}(Z_n) produces marginal augmented reference g_{ε,θ} μ_n, and outcome density m'_θ from (21). Conditional on outcome z, the tilted Gaussian law is exactly N(W_n+C_n θ,C_n). This follows by completing the square or from Gaussian likelihood tilting. Replacing the tilted outcome density m'_θ by the actual L_{n,θ} has L¹ cost (22). On the good event, the TV distance between N(W_n+C_n θ,C_n) and N(W_n,C_n) is bounded by

    (1/2) sqrt(θ^T C_n θ) ≤ C_Θ sqrt(ε)

by the equal-covariance Gaussian relative entropy formula and Pinsker. On the bad event its contribution can be bounded by the exponentially small weighted outcome mass using the same uniform exponential moment and Cauchy–Schwarz estimates as (22). Thus the actual outcome-to-Z_n simulation differs from g_{ε,θ} μ_n in total variation by at most

    C(n^{-1/2}+sqrt(ε)+exp(-c n ε²/2)).

Together with (20) and the O(ε) Gaussian covariance perturbation estimate, this yields a uniform reverse simulation error O(sqrt(ε))=O(n^{-α/2}). The other direction is already (4). Taking their maximum proves the Le Cam rate in Theorem 2.

For an arbitrary repeated finite POVM with positive definite classical Fisher matrix J, its independent bounded scores under τ have covariance J. The likelihood representation (2) and complex normalization (12) still hold, and the independent bounded-variable estimate gives (23) with J in place of F. Thus run the same construction, with F replaced by J, the two-sided good event ||V_n-J||≤ε, and use the direct bound (7) for the score mgf (ordinary independence suffices; (3) also holds). Every step of Sections 3–5 then gives the same forward and reverse rates to G_J. No upper information relation to the SLD matrix is needed because the measurement is fixed.

If J is singular, each local score under that repeated measurement lies in ran(J): for a null vector h, J h=0 implies E (h^T u)^2=0, so every positive-probability outcome has h^T u=0. Nonzero POVM effects have positive probability by faithfulness. Thus the full measured likelihood does not depend on parameter components in ker(J). Restrict to the active Euclidean subspace ran(J), where J is positive definite, and apply the bound with its dimension in place of k (if the rank is zero the experiment is exactly parameter independent). This proves the stated singular case without a singular Gaussian relative entropy estimate.

## 6. Source scope

The qualitative SEP LAN result and definitions are in the accompanying manuscript *Copywise separable local asymptotic experiments: uniform Gaussian dominance and observable Fisher information* (January 2, 2027; immutable pin to be supplied after release). Its proof uses compactness, weak likelihood limits and a Skorokhod coupling. The current quantitative construction is different: it gives an explicit conditional Gaussian smoothing and posterior kernel and controls it using the full complex polynomial normalization. It also uses the stronger exponential concentration following from the same posterior identity. This proves a uniform rate for the whole class of finite-outcome fully separable measurements across copies.

[1] Jonas Kahn and Mădălin Guţă, *Local asymptotic normality for finite dimensional quantum systems*, Communications in Mathematical Physics 289 (2009), 597–652, https://arxiv.org/abs/0804.3876 . Established unrestricted collective quantum LAN, with a quantum-classical Gaussian limit. The rate and experiment comparison here concern a different restriction, and do not claim to improve collective QLAN.

[2] Richard D. Gill and Serge Massar, *State estimation for large ensembles*, Physical Review A 61 (2000), 042312, https://arxiv.org/abs/quant-ph/9902063v2 . Section IV.D and Eqs. (60)–(63) explicitly obtain the product POVM score covariance cancellation in the ordinary Fisher context. The new quantitative construction is not a first finite-copy Fisher-information statement.

[3] Samriddha Lahiry, *Classical Sufficiency in Quantum Statistical Experiments*, arXiv:2609.29348v1, September 24, 2026, https://arxiv.org/abs/2609.29348 . The actual concluding discussion pp. 38–39 introduces class-relative post-processing deficiency, asymptotic sufficiency, and the further challenge of controlling separable/local measurement classes in a LAN approach. The commuting-SLD case of our companion manuscript gives the qualitative sufficiency statement in that precise formulation, and the present explicit rate and conditional construction give its quantitative strengthening. His exact invariant spectral and displaced-thermal reductions are distinct and credited.

Classical Gaussian total variation estimates, Fourier inversion, the scalar bounded-variable mgf inequality, and Pinsker's inequality are standard analytic tools. The contribution is their combination with the exact complex multilinear normalization of arbitrary SEP effects and the good-event covariance correction, not any new general Fourier or Gaussian inequality.

No claim of an optimal deficiency rate, arbitrary finite-separation SEP Chernoff formula, or noncommuting multiparameter attainability of the full SLD Gaussian is made. Independent proof and exact current prior checks are pending.

## Final freeze and immutable dependency
The qualitative companion is now published at https://github.com/blakestone-x/math/blob/4b3a09d47f0eb35b00267c728f5952ddf788a7e1/Mathematical-Physics/GillMassar-KahnGuta-CalsamigliaHayashi-CopywiseSeparableLocalAsymptoticExperiments-UniformGaussianDominance-ExactAttainableFisherRegion-20270102/proof.md (verified main). Independent prior and discovery reviewers reconstructed the complete quantitative mathematical core (21,551 bytes), including posterior concentration, exact complex normalization, Fourier frequency split, tail-weighted total variation, posterior augmentation and reverse fixed-measurement support reduction. Director independently reconstructed §§1–5 and confirmed the same. Fresh registry screen at 06:48 UTC: WRS 14,045 records, AIRR 5,356 records, no exact quantitative copywise separable LAN or Gaussian deficiency match. Direct current narrow searches no exact result, with Lahiry's explicit class-relative program credited above. Own exact repository gate at 785674b1adf117c8a8615d872f3315915b500786 found only the intended local moderate-deviation parent, and the subsequent qualitative pin above is the explicit parent; no duplicate quantitative theorem surfaced. Final mathematical content unchanged, with parent citation and editorial receipts only.
