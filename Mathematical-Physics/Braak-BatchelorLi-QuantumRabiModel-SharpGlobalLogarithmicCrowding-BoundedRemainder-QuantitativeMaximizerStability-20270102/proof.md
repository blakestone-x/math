# Sharp bounded remainder and quantitative maximizing-sequence stability for nonnegative Rabi pole crowding

2 January 2027 — independent-audit companion.

## Abstract

The previous global logarithmic coefficient theorem [L27] gives the leading normalized profile of quantum Rabi level counts in all nonnegative shifted unit pole windows. We strengthen its maximum to a bounded-remainder asymptotic, with a precise necessary and sufficient condition for any sequence to come within O(1) of that maximum. The sharp count is (log g)/π+O(1), uniformly over all detunings and moving interval indices. For a sequence to attain it up to bounded error, the barrier-relative physical left endpoint must be bounded and the distance of the normalized detuning below one must be O(1/log g). The proof keeps the exact quadratic coefficient in the saddle travel-time integral, instead of replacing it by a fixed perturbed coefficient. All weak-detuning and scalar/matrix comparison estimates are imported from the independently established global leading-profile manuscript.

## 1. Statement and exact prior scope

For the quantum Rabi Hamiltonian and parity pole counts define

    B_n^s(g,Δ)=#{j:n≤E_j^s(g,Δ)+g²<n+1},
    M_s^+(g)=sup_{Δ∈R,n∈Z_{≥0}} B_n^s(g,Δ),
    μ=|Δ|/g²,
    ξ=n−g²+|Δ|+1/2,
    t=min(μ,1),
    L_g(ξ)=[log g−(1/2)log(2+|ξ|)]_+.

The half-open interval convention and exact parity sign swap under changing Δ to −Δ are those of [BL26] and [N27].

Theorem 1. For either parity s, or varying parity, as g→∞,

    M_s^+(g)=(log g)/π+O(1).                            (1)

The O(1) bound is absolute, independent of the detuning and nonnegative pole index. The lower bound follows from the exact fixed reference path of Batchelor–Li [BL26, Eq. (21)], which already has the coefficient 1/π and bounded remainder. The new statement is the uniform matching upper bound across every parameter path.

Theorem 2. For each fixed c>0 there is a constant C_c so that, for μ≥c, all n≥0 and either parity, for sufficiently large g (depending on c),

    B_n^s(g,Δ)
         = [√(t/(2−t))/π] L_g(ξ)+O_c(1).              (2)

This upgrades the uniform first-order profile [L27, Theorem 4] in all comparable or higher detuning regimes to a bounded error.

Theorem 3. For arbitrary sequences g→∞, Δ=Δ_g, n=n_g≥0 and parity, the following conditions are equivalent:

(a) The count comes within a bounded additive error of the global maximum, equivalently B_n^s(g,Δ)=(log g)/π+O(1).

(b) Both

    |ξ|=O(1),       (1−μ)_+ log g=O(1).                (3)

In this case μ→1 and automatically (μ−1)_+=O(g^-2), because the interval index n is nonnegative.

No claim is made that (2) has a bounded error all the way to arbitrarily weak μ→0; our weak-regime upper bound only needs to exclude such parameters from near-maximizing sequences. The sharp all-real energy maximum is of larger square-root order and is another companion.

[BL26] proves the fixed nonnegative window lower count (log g)/π+O_n(1) along Δ=g²−1/2, and the more general compact barrier-relative coefficient. He [H26] proves Θ_n(log(2+g)) at fixed n uniformly in Δ. [N27] proves the first absolute global logarithmic order, and [L27] identifies the uniform leading coefficient and exact normalized profile (including arbitrary moving indices). We explicitly build on all these distinctions, rather than claim the local bounded remainder as new. The present result is the global uniform O(1) sharpening and quantitative stability.

## 2. Exact ingredients used from the preceding manuscripts

We import only already proved estimates and state them precisely. By the exact tail theorem of Batchelor–Li [BL26, Eq. (7)], for n≥g²+|Δ| the count B≤2. On remaining nonnegative pole intervals, the physical left endpoint E=n−g² satisfies

    −g²≤E≤|Δ|+1,

and a fixed constant enlargement of these bounds covers comparison endpoints. We assume Δ≥0 by the parity swap throughout the proof.

[N27] proves absolute O(1) counts for all Δ≥4g², as well as the global logarithmic upper bound. In [L27, §5], for every fixed geometric ratio ρ≥4 there are an absolute constant C, a constant C_ρ, and a positive weak-detuning cutoff c_ρ, such that uniformly over 0≤μ≤c_ρ for all sufficiently large g,

    B_n^s ≤ C [1+log g/logρ]
                    + C_ρ [1+√μ log g].              (4)

This is the explicit bound from its geometric-cell sum plus central quadratic-endpoint estimate, with weak-detuning size restricted by the fixed ratio. Importantly C multiplying log g/logρ is independent of ρ. To check uniformity directly from that proof, choose c_ρ small enough that q0=ρ max(Δ/g,g^-1/3)<g/4 for large g, that the central scaled derivatives have the required signs and bounds, and that the outer tail is uniformly convex. Every other step of [L27, §5] then has its displayed uniform constant; it is not only a pointwise or sequence statement. Thus (4) is a finite-g inequality for that fixed cutoff and ratio. For Δ=0 the count is exactly one.

For c≤μ≤4, [L27, §6] proves a scalar cumulative count with O_c(1) error uniformly over the entire relevant range of scaled energies e=(E+1/2)/g² (including bounded physical enlargements):

    N_±(T)= S_±(T)/π + O_c(1),
    S_±(T)=∫_0^∞ √(2(T−V_±(q))_+) dq,
    V_±(q)=q²/2−1/2±√(Δ²+2g²q²).                   (5)

It also proves that if the physical reference energy is separated from the lower barrier by ≥ηg², for a fixed η>0, then the full window count is O_{c,η}(1), by ordinary adiabatic form comparison and uniform action derivative. In this far regime L_g(ξ)=O_η(1).

Near the lower barrier, put e_sep=−Δ−1/2. For any fixed sufficiently small η<c/8, if |ξ|<ηg², the upper band is uniformly positive relative to the scaled energy. The lower-band Schur estimate of [L27, Lemma 3, §6.2] gives exact strict count brackets with physical threshold displacement O_c(g^-2). In particular, for an absolute-in-g C_c, the actual unit-window count is sandwiched between

    [S_-(E+1−C_c g^-2)−S_-(E+C_c g^-2)]/π−O_c(1)

and

    [S_-(E+1+C_c g^-2)−S_-(E−C_c g^-2)]/π+O_c(1).    (6)

The first width is positive for g large. These formulas include the O_c(1) parity trace codimension and scalar count errors and apply even at eigenvalue endpoints by strict cumulative counts. For completeness, the form estimate rests on bounded scaled connection B,B′ and a positive upper gap: integrate the upper derivative cross term by parts using both-component Dirichlet traces (one parity codimension), then absorb it into the gap, leaving lower relative kinetic error O(g^-4) in scaled form and threshold O(g^-4) in reduced energy, i.e. O(g^-2) in physical energy. This is the exact imported lemma, not a new informal adiabatic approximation.

The near-saddle nonnegative constraint implies

    μ≤1+η+O(g^-2),

so κ_μ²=2/μ−1 has fixed strictly positive lower and upper bounds depending only on c. We now show that keeping the exact κ_μ rather than a perturbed coefficient produces a bounded instead of merely sublogarithmic error.

## 3. Exact saddle travel-time estimate with uniform bounded error

Fix c>0 and a sufficiently small η<c/8; take g large and assume c≤μ≤4 and |ξ|<ηg². These assumptions also hold up to enlarging η by a fixed factor still below c/4 when applying the exact estimate at comparison thresholds of (6). Choose a fixed small r0>0 depending only on c, small enough for the estimates below. Write κ=κ_μ. On 0≤q≤r0g the exact derivative

    −V_-'(q)/q = 2g²/R(q)−1
                = κ²+O_c(q²/g²),    R(q)=√(Δ²+2g²q²)   (7)

follows from the inverse square root formula with μ bounded below by c. This also proves the derivative is strictly positive after the minus sign and division by q throughout this near-origin interval, with positive uniform bounds. We require r0 small enough that the O_c(r0²) derivative error has magnitude at most κ²/4. It is fixed independently of g and ξ.

For any threshold T in the near-saddle comparison range, write ζ=T−e_sep. Its classical action derivative, at regular energy, is

    S_-'(T)=∫_{V_-<T} [2(T−V_-(q))]^-1/2 dq.

We claim, uniformly in T in this range for ζ≠0, the two-sided estimate

    S_-'(T) = κ^-1 [L_g(ζ)+(1/2)log_+(1/|ζ|)] + O_c(1).   (8)

Only its integrated version will be used; the ζ=0 logarithmic singularity is allowed.

### 3.1 ζ>0

On the near-origin interval the momentum is everywhere positive. Integrating (7) gives exactly

    2(T−V_-(q))=2ζ+κ² q²+O_c(q⁴/g²).

By smallness of r0 the expression on the right before the error, p0²=2ζ+κ²q², approximates the full momentum square with relative error at most C_c q²/g²≤1/4. The inverse square-root function is Lipschitz on the resulting compact ratio interval. Thus

    |1/√(2(T−V_-(q)))−1/√(2ζ+κ²q²)|
              ≤ C_c (q²/g²)/√(2ζ+κ²q²).

The right hand side is bounded by C_c q/g² for q>0, and its integral up to r0g is O_c(1), uniformly even as ζ↓0. The reference integral is exactly

    ∫_0^{r0g} dq/√(2ζ+κ²q²)
           = κ^-1 asinh(κ r0g/√(2ζ)).

For positive x, asinh x differs from log_+ x by a bounded absolute amount. Since κ is bounded above and below and r0 is fixed, this reference integral equals

    κ^-1 [L_g(ζ)+(1/2)log_+(1/ζ)] + O_c(1).

To see this last equality directly, for ζ≥1 compare log_+(g/√ζ) and L_g(ζ), which differ by at most (1/2)log3. For 0<ζ<1 they equal logg+(1/2)log(1/ζ) and logg−(1/2)log(2+ζ) respectively up to the displayed extra logarithm and a bounded constant; g sufficiently large makes the latter positive. Multiplicative fixed positive factors inside the log_+ change it by at most a fixed additive constant.

### 3.2 ζ<0

If there is no allowed portion before r0g, the near-origin integral is zero, while necessarily |ζ|≥c′r0²g² by the positive derivative bounds in (7). In this case both L_g(ζ) and log_+(1/|ζ|) in (8) are bounded (the latter vanishes for large g), so the desired near-origin estimate holds with O_c(1) error.

Otherwise there is one inner turning radius a∈(0,r0g) with V_-(a)=T, and (7) gives a²≈_c |ζ|. For a≤q≤r0g, integrate (7) from a to q, to obtain *with exact zero at the same turning point*

    2(T−V_-(q))
           = κ²(q²−a²)+O_c((q²−a²)(q²+a²)/g²).

The ratio to reference square κ²(q²−a²) is 1+O_c((q²+a²)/g²), uniformly near a by this factorization, with error at most 1/2 by the fixed small r0. Consequently the difference of inverse momenta is bounded by

    C_c (q²+a²)/[g² √(q²−a²)].

Its integral is uniformly bounded: write q²+a²=(q²−a²)+2a². The first part is at most C(r0g)²/g²; the second gives

    C a² g^-2 arcosh(r0g/a) ≤ C_c,

since x² log(C/x) is bounded on 0<x≤r0. The reference integral is exactly κ^-1 arcosh(r0g/a), whose difference from κ^-1 log_+(g/a) is uniformly bounded for 0<a≤r0g. Since a≈_c√|ζ|, the same elementary split into |ζ|≥1 and <1 as above proves the near-origin part of (8) with ζ negative.

### 3.3 Outer contribution and integrated comparison

On q≥r0g use x=q/g,r=R(q)/g². The exact change of variables from [N27, Eq. (18)] writes the reduced potential as a quadratic in r. On the allowed outer part dx/dr=r/√(2(r²−μ²)) is bounded by a constant depending on the fixed r0,c and the bounded reduced energy range. Hence the derivative contribution there is bounded by the full beta integral for two distinct roots of the quadratic (or zero if no allowed interval). The physical action derivative equals the reduced derivative because S=g² times reduced action with e=T/g² up to the fixed constant half shift in the potential. This outer contribution is nonnegative and O_c(1) uniformly, irrespective of the root gap. Together with the two origin calculations it gives (8) exactly as a two-sided estimate. The allowed set has bounded scaled support by confinement, so there is no omitted exterior tail.

The action is locally absolutely continuous in T by integrating the pointwise square-root action derivative and Tonelli, including at the barrier. The additional log_+(1/|ζ|) term of (8) has bounded integral on any window of bounded physical length, independent of its location. The function ζ↦log(2+|ζ|) is globally 1/2-Lipschitz, so L_g varies by O(1) across either comparison window of (6). Those windows have widths 1±O_c(g^-2), and L_g≤log g. Integrating (8) therefore gives, for the original negative/positive barrier-relative left endpoint ξ in the near-saddle regime, both action differences of (6) equal to

    κ^-1 L_g(ξ)+O_c(1).

Consequently (6) yields the uniform near-saddle profile with a *bounded remainder*

    B_n^s(g,Δ)= (1/(πκ_μ)) L_g(ξ)+O_c(1).             (9)

No lower approximation to the exact coefficient κ has been inserted, and the estimate includes arbitrarily moving ξ within the near-saddle window; neither ξ bounded nor convergence of ξ is used.

## 4. Comparison for all comparable/higher detunings

When μ≤1 the coefficient κ_μ^-1 is exactly √(t/(2−t)) with t=μ. When μ>1 in the near-saddle regime, nonnegative n implies

    ξ=n−g²+Δ+1/2 ≥ (μ−1)g²+1/2 >0.

Also μ≤1+η+O(g^-2), so by smoothness of κ^-1 near μ=1,

    0≤κ_μ^-1−1 ≤ C_c(μ−1).

Therefore its excess over the truncated coefficient in (2) is bounded by

    (κ_μ^-1−1)L_g(ξ)
       ≤ C_c (ξ/g²)[log g−(1/2)log(2+ξ)]_+
       ≤ C_c.                                        (10)

Indeed for x=(2+ξ)/g²≤1 the product is at most (C_c/2)x log(1/x), universally bounded for x∈(0,1]; for x>1 the positive part vanishes. This directly handles μ just above one jointly with growing ξ, not by discarding that parameter regime. Equations (9),(10) prove (2) throughout the near-saddle region.

For c≤μ≤4 away from the saddle by ≥ηg², the earlier [L27] bound is O_{c,η}(1), and also L_g(ξ)≤C_η. The RHS of (2) is then O_c(1) regardless of which side of μ=1 occurs. We choose η a fixed function of c, so constants are uniform for the full range μ≥c. For μ≥4 the existing absolute count bound applies and ξ≥3g²+1/2 from n≥0 makes L_g vanish. Finally, if n is in the exact imported tail n≥g²+Δ, then B≤2 and ξ≥2Δ+1/2≥2 c g²+1/2, again L_g≤C_c. This completes the proof of Theorem 2 in all detuning/index regimes.

## 5. Global bounded remainder and maximizing scales

Choose the fixed ratio ρ so large that C/logρ≤1/(4π) in (4). Then choose an absolute positive c≤c_ρ small enough that C_ρ√c≤1/(4π). These choices are made once, independently of g. For every 0≤μ<c, (4) bounds the count by

    B_n^s ≤ (log g)/(2π)+O_ρ(1).

Thus for all large g this entire weak-detuning regime has strictly smaller coefficient than the known local lower path and cannot give the maximum or come within a bounded error of it. For μ≥c, Theorem 2 bounds

    B_n^s≤(log g)/π+O_c(1)

because √(t/(2−t))≤1 and L_g≤log g. Since c and ρ are now fixed absolute choices, the constant is absolute. The exact fixed path lower [BL26, Eq. (21)] at n=0 and Δ=g²−1/2 gives B=(log g)/π+O(1) for each parity. Taking the supremum proves (1).

For quantitative stability, suppose first B_n^s=(log g)/π+O(1) along a sequence. The weak-regime exclusion above forces μ≥c eventually, and (2) implies

    √(t/(2−t)) L_g(ξ) = log g+O(1).

Both normalized factors are at most one and nonnegative. Therefore the two deficits log g−L_g(ξ) and [1−√(t/(2−t))] log g are individually O(1). For g large the first deficit condition gives L_g>0 and hence log(2+|ξ|)=O(1), equivalently |ξ|=O(1). On μ≥c, the smooth increasing function f(t)=√(t/(2−t)) equals one only at t=1 and satisfies 1−f(t)≈(1−t) for t∈[c,1]; for example f′ is continuous strictly positive on this compact interval, so the mean value theorem gives both bounds. Hence the second deficit is equivalent to (1−μ)_+ logg=O(1). This proves necessity in (3). When μ>1, its upper excess is O(g^-2) from ξ≥(μ−1)g²+1/2 and bounded ξ.

Conversely, suppose the two bounds in (3) hold. They imply μ→1 since the upper excess is automatically O(g^-2) from the same nonnegative-index relation. Thus μ≥c eventually, and f(t)=1−O(1/logg), L_g=logg+O(1). Applying (2) gives B=(logg)/π+O(1). By (1) this is precisely the condition of lying within bounded additive error of the full parameter maximum. This proves Theorem 3.

The necessary rates (3) are stronger than the normalized optimizer criterion in [L27, Theorem 4]: achieving the best leading coefficient only requires subpolynomial barrier-relative |ξ|, while achieving that coefficient with bounded absolute loss requires bounded |ξ| and the specified one-sided μ rate.

## 6. References and exact priority

[BL26] Murray T. Batchelor and Zi-Min Li, *Spectral rigidity beyond Braak's conjecture in the quantum Rabi model*, arXiv:2611.38075v1, 26 November 2026, https://arxiv.org/html/2611.38075v1 . Their compact barrier-relative counting law and exact local (log g)/π+O_n(1) path, Eqs. (21),(25), are explicit antecedents. Exact high-index tail (7) is imported.

[H26] He, *Uniform logarithmic crowding in fixed shifted Rabi windows*, WRS-P006651 v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P006651/v/1/ . Their actual fixed-index Θ_n theorem for uniform detuning is already credited; its fixed finite windows neither imply nor assert a bounded-remainder sharp maximum over arbitrary moving nonnegative n.

[N27] *Optimal logarithmic crowding in all nonnegative pole intervals of the quantum Rabi model*, 2 January 2027, immutable https://github.com/blakestone-x/math/blob/27c7e64743ac605fa1e36d941cb9d24697704188/Mathematical-Physics/Braak-BatchelorLi-QuantumRabiModel-OptimalUniformLogarithmicNonnegativePoleIntervalCrowding-AllDetunings-20270102/proof.md. Exact global upper order, already proved.

[L27] *The exact global logarithmic crowding coefficient in nonnegative Rabi pole intervals*, same date immutable https://github.com/blakestone-x/math/blob/0ec37aba90740dc4db5b54a00a25cbcb7e0ec1f8/Mathematical-Physics/Braak-BatchelorLi-QuantumRabiModel-ExactGlobalLogarithmicCrowdingCoefficient-WeakDetuningAdiabaticLocalization-20270102/proof.md. Exact sharp normalized coefficient and full uniform leading profile, explicit as stated in §2; the present improvement uses its exact Schur and counting estimates, keeps the exact saddle travel coefficient with an integrable error, and sharpens the resulting uniform maximum and near-maximizer equivalence.

The older own December 26 local-spacing packet, https://github.com/blakestone-x/math/tree/60fe06b002fc13891444a2e309762eec992dc3ba/Mathematical-Physics/Batchelor-Li-Rabi-Separatrix-Quartic-Local-Spacings-20261226, explicitly excludes arbitrary simultaneous paths and does not contain the present global bound. No first local bounded-remainder claim is asserted.

## 7. Verification and current scope gate

All three independent cold audits reconstructed the entire bounded-remainder proof (19,069-byte mathematical draft): root, prior, and discovery. The exact near-turning-point factorization for both signs of the barrier-relative energy, integrable logarithmic window average, uniform exclusion of weak detuning from near-maximizing sequences, and both quantitative stability directions were independently checked. The final current prior gate included the two independent normalized statement-only WRS (14,045 records) and AIRR (5,391 records) searches for the preceding global sharp profile, and a fresh focused search for the bounded-remainder strengthening. The closest primary records were the fixed-index WRS-P006651 (actual Theorem 1, 10 December 2026), Batchelor–Li's local asymptotics, and WRS-P007208 (unrelated nonnegative-sequence moment counting). No matching global moving-index bounded remainder was found. The full scope remains nonnegative shifted pole windows, not all real energies. This manuscript is frozen after all three HARD audits, scoped current-prior GREEN, and both exact parent pins.