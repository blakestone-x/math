# Robust global thermostat convergence with a controlled negative spectral-residue mass

Mathematical companion, December 26, 2026; two independent internal cold mathematical audits passed. Extends the [spectral-positive thermostat theorem](../README.md); same program, not an additional named source resolution. No external peer review or physical implementation claim.

## 1. Setting and theorem

Retain all source assumptions of Gurevich–Tikhomirov arXiv:1010.4064, DOI10.1007/s10884-011-9227-0, actual linear heat equation on smooth bounded connected Q with Neumann boundary heat flux K times nonideal two-state relay, observed temperature ∫m v, thresholds α<β. Real m∈H¹(Q), K∈H^{1/2}(∂Q), source Condition2.1 net sensor and actuator positive. Source modal equations and regularity, well-posedness and nonaccumulation of switching moments remain prior. Group equal positive Neumann eigenvalues λ and define a=m_0K_0>0, b_λ=Σ_{j:λ_j=λ}m_jK_j, c_λ=|b_λ|/λ, B_+=Σ max(b_λ,0), B_−=Σ max(−b_λ,0). These masses finite by source Eq2.16, Remark2.5. Our additional assumption is
    a > 4 B_−.
There is no bound on the positive mass B_+. This includes but is broader than the nonnegative-residue class and than a small-total-nonconstant-residue perturbation. The inequality is a sufficient condition, not claimed necessary or sharp.

Then the conclusions of the parent theorem continue unchanged: unique actual periodic orbit up to time shift with exactly two switchings per 2s, all admissible H¹ initial states converge to it with asymptotic phase, exponentially converging switching durations and H¹ states at switches, full continuous-time phase convergence in H¹ (not a claimed universal exponential continuous-time H¹ estimate). Half-period is the unique positive root
    a s + 2Σ_λ (b_λ/λ) tanh(λs/2) = β−α,
and full nonconstant initial cycle coefficients are −(K_j/λ_j)tanh(λ_js/2); constant mode fixed by threshold. Source Eq4.9 already supplies the conditional symmetric-cycle equation, not the global proof here.

Let d=a−2B_−>0, Dmax=a+2B_+, τ_min=(β−α)/Dmax, τ_max=(β−α)/d, and
    η=1−[(a−4B_−)/(a+2B_+)] [1−exp(−λ_1 τ_min)] <1.
The oriented clipped-coordinate half-switch map is a global strict ℓ¹ contraction with constant at most η. All constants concern fixed admissible model and gap. No claim of general signed-residue source Remark4.3 resolution or actual thermostat hardware.

## 2. Double orientation and exact hitting equation

For each distinct λ>0 set ε_λ=sign b_λ, choosing +1 if zero. Actual measured modal projection p_λ=Σ_{j:λ_j=λ}m_jv_j satisfies p_λ'=−λp_λ+b_λ u(t). Sign-orient it by ε_λ and orient each phase by relay sign σ∈{+1,−1}: within that phase x_λ=σ ε_λ p_λ evolves by
    x_λ'=−λx_λ+|b_λ|.
Thus box X=∏[-c_λ,c_λ]⊂ℓ¹ is invariant. In these coordinates the **oriented physical sensor increment** remains signed:
    Φ_x(τ) = aτ+Σ_λ ε_λ(c_λ−x_λ)(1−exp(−λτ)).
Absolute convergence of all sums comes from c∈ℓ¹ and Σλc=B_++B_−. Its derivative on X is
    D_x(τ) = a+Σ_λ ε_λ f_λ(τ),
    f_λ(τ)=λ(c_λ−x_λ)e^(-λτ) ≥0.
In particular d=a−2B_−≤D_x≤Dmax=a+2B_+, so actual next opposite threshold Δ is reached uniquely at τ(x)>0, with τ_min≤τ(x)≤τ_max. No premature switching. Note this uses sign orientation correctly; dropping ε in the measured increment would wrongly model the negative transfer residues.

The unflipped coordinate map is H(x)_λ=c_λ+(x_λ−c_λ)e^(-λτ(x)), and next-oriented half-switch map M(x)=−H(x). Both map X into X. The map τ is Lipschitz in ℓ¹:
    |τ(x)−τ(y)|≤||x−y||₁/d,
since fixed-time Φ difference is bounded by ||x−y||₁, and lower slope d holds globally on box.

## 3. Global nonlinear contraction by line-segment derivative

Take any x,y∈X and x(h)=x+h(y−x), 0≤h≤1; write z=y−x∈ℓ¹. The invariant box is convex. The scalar function Φ_{x(h)}(τ) is C¹ jointly along the segment when τ in a neighborhood of [τ_min,τ_max], by dominated termwise differentiation: ∂h terms bounded by |z_λ|, ∂τ by a summable 2λc_λ, continuity uniform; τ_min>0. At each h, D=D_{x(h)}(τ(h))≥d>0, so implicit differentiation (one-sided at endpoints) gives
    τ'(h)= [Σ_λ ε_λ(1−e^(-λτ(h))) z_λ]/D.
Let E_λ=e^(-λτ(h)), and f_λ=λ(c_λ−x_λ(h))E_λ. Coordinatewise differentiating H produces
    dH_λ/dh = E_λ z_λ + f_λ τ'(h).
This derivative is genuinely ℓ¹-valued: E≤1, z∈ℓ¹, f summable uniformly by 2B; scalar τ' continuous bounded, dominated termwise difference quotient or coordinate fundamental theorem and Tonelli gives the norm inequality below. Write S=Σ f_λ≥0. Then
    ||H'(h)||₁
      ≤ Σ E_λ |z_λ| + S/D Σ (1−E_λ)|z_λ|
      = Σ [E_λ+(S/D)(1−E_λ)] |z_λ|.
The exact difference controlling this bound is
    D−S=a−2Σ_{λ:b_λ<0} f_λ ≥ a−4B_− >0.
Thus S/D≤1−(a−4B_−)/Dmax, because D≤Dmax and D>0. Also 1−E_λ≥1−e^(-λ_1 τ_min). Each bracket is at most η, independently of h. Integrating over [0,1] (coordinatewise fundamental theorem, then Tonelli of absolute derivatives) proves ||H(x)−H(y)||₁≤η||x−y||₁. Same for M=−H. This avoids assuming the signed map is monotone (it need not be); unlike a local matrix spectral radius argument, it is a uniform nonlinear global contraction across the whole infinite box.

## 4. Actual symmetric solution and global phase convergence

Unique fixed point x^* of M exists by complete box and contraction. At s=τ(x^*), coordinate equation yields x^*_λ=−c_λ tanh(λs/2), so actual heating-start projection p^*_λ=ε_λ x^*_λ=−b_λ/λ tanh(λs/2). Threshold gives source characteristic equation in §1. Its derivative is a+Σ b_λ sech²(λs/2)≥a−B_−>0; it starts at zero and tends to infinity, confirming unique s independently. At that half-period, full modal temperature coefficients −K_j/λ_j tanh(λ_j s/2) are in H¹ by source Eq2.16, and evolve to their negatives then back. Their signed observed projections remain in X after orientation, so the positive slope d proves no premature actual switch. Zero mode determined by threshold as in parent.

For arbitrary initial profile the clipping/perturbation argument in parent transfers verbatim with the signs tracked as follows. Clip the initial signed projections ε_λ p_λ into [-c,c] and evolve with the same actual relay input, unflipped between phases; their difference from actual signed projections is δ_λ(t)=δ_λ(0)e^(-λt), ||δ(t)||₁≤D_0e^(-λ_1t). At an actual switching instant t_n orient both by phase sign σ_n, clipped state x_n∈X. The actual endpoint identity is
    Δ=Φ_(x_n)(τ_n)−Σ_λ ε_λ σ_n δ_λ(t_n)(1−e^(-λτ_n)).
Thus |τ_n−τ(x_n)|≤D_0 e^(-λ_1t_n)/d. By source global existence and no-Zeno, switches continue forever (constant mode drift while nonconstant modes bounded rules out final infinite phase); eventual durations lie in [τ_min/2,2τ_max]. Hence t_n grows at least linearly in n. Clipped actual next oriented state differs from M(x_n) by at most 2(B_++B_−)|τ_n−τ(x_n)| in ℓ¹, because derivative of clipped modal flow bounded by 2λc. Applying global contraction gives exponential convergence to x^* by the same forced geometric recursion, and Lipschitz τ implies |τ_n−s| exponentially small. Summing duration differences produces one limiting phase. The signs ε and σ are norm-preserving as coordinate flips; no division by b or m is needed.

Full H¹ switch states follow exactly the parent recurrence for each j≥1 oriented only by the relay sign:
    z_(n+1),j=−e^(-λ_jτ_n)z_n,j−(1−e^(-λ_jτ_n))K_j/λ_j.
Subtract fixed equation with s; weighted ℓ² contraction factor e^(-λ_1τ_n)<1 uniformly for late n, and forcing bounded in H¹ by C|τ_n−s| since sup_{λ≥λ_1} λ exp(−λ τ_min/2)<∞ and c^full∈H¹. The constant mode is threshold-determined. Hence exponential switch-profile convergence including all invisible modes; phase-aligned continuous H¹ follows semigroup continuity exactly as parent. Every periodic solution has bounded whole-line modal convolution and thus lies in the box after orientation; its switching states are periodic points of contraction and therefore at the fixed point, giving uniqueness. There is no unrestricted sign-indefinite proof outside a>4B_−.

## 5. Prior comparison and scope

The original DCDS large-gap and near-constant-sensor (Theorem5.1 and following) all-gap conditions and JDDE characteristic equation and finite local stability matrix are fully credited in parent. The condition a>4 B_− controls only negative aggregated spectral residues and permits arbitrarily large finite B_+ (the quantitative contraction may become slow). Consequently it is not the absolute-smallness perturbation from near-constant sensor and does not assume a small total actuator/sensor transfer. In the source’s exact relay model the new argument bounds the full nonlinear half-switch trajectory, not just the derivative at a chosen periodic orbit. It reduces to the parent spectral-positive theorem with d=a, Dmax=a+2B_+ and exactly the same η when B_−=0. Targeted conventional prior gate for source 1010.4064 was documented in parent; no claim of exhaustive priority. This is an explicit robustness extension of the same sufficient-condition program, not a first resolution of arbitrary signed source Remark4.3 or a necessary instability threshold.

No real-world device implementation, physical safety or empirical performance inference. Arbitrary delays, thermal losses, nonlinear response, different PDEs, and systems violating the spectral residue bound are outside scope.
