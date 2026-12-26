# All-threshold global thermostat cycle convergence for spectrally positive heat transfer

Mathematical manuscript, December 26, 2026. Two independent internal cold mathematical and source audits passed; priority remains provisional. No implementation, physical hardware/test or external contact claim.

## 1. Source and scope

P. Gurevich and S. Tikhomirov, "Symmetric periodic solutions of parabolic problems with discontinuous hysteresis", J. Dyn. Diff. Equat. 23 (2011), 923–960, DOI10.1007/s10884-011-9227-0, arXiv:1010.4064, direct final author PDF https://www.mi.fu-berlin.de/en/math/groups/hysteresis/files/files_gurevich/JDDE2011.pdf, preprint https://arxiv.org/pdf/1010.4064. The actual thermostat model is heat equation in smooth bounded connected Q, Neumann flux K(x)H(sensor), sensor ∫m(x)v(x,t) dx, nonideal relay thresholds α<β (heating +1 at α and cooling −1 at β). Condition2.1 assumes positive net actuator and sensor integrals, and Eq2.18 gives the exact modal ODE. Source §4.2 formula (4.9) already characterizes symmetric cycles subject to no premature switching; source Theorem4.5 and (4.17) provide local stability analysis in a finite guiding system. Remark4.3 (preprint p22) leaves open existence of a choice of parameters/functions with no periodic solutions. We do not resolve that arbitrary signed-residue question. This theorem covers a broad, explicitly spectrally positive subclass and proves unique global attraction for every gap, with a nonlinear contraction rate in the measured modal state, not merely local stability.

Earlier P. Gurevich, "Parabolic problems with hysteresis on the boundary", DCDS 29 (2011), 1041–1084, author PDF https://dynamics.mi.fu-berlin.de/preprints/gurevich/DCDS11.pdf, establishes unique globally attracting periodic solution for sufficiently large gap and for a sensor weight near constant (Theorem5.1 and following; §6.1 identifies small-gap question). Source 2011 JDDE summarizes these prior conditions. Later Enin–Perstneva–Tikhomirov, "Periodic Solutions of Parabolic Equations with Hysteresis in Dimension 1", J Math Sci 260 (2022), 21–32, DOI10.1007/s10958-021-05670-2, proves existence/stability for 1D sensor devices near the boundary. This is distinct from the all-dimensional spectral-residue class below. No claim of first conditional symmetric formula or general heat-relay well-posedness. Direct source identifier 1010.4064 in user's live repo yielded no match. Targeted title, source ID, global thermostat/hysteresis/spectral-positive residues and same-author follow-up searches found those prior results but no exact all-threshold global contraction under aggregated nonnegative residues; specialized archive access incomplete, priority provisional.

## 2. Model and main theorem

Retain source domain and regularity assumptions; Q smooth bounded connected, m∈H¹(Q), actuator K∈H^{1/2}(∂Q), real. Let e_j be an orthonormal real Neumann eigenbasis with eigenvalues 0=λ_0<λ_1≤..., e_0=|Q|^-1/2. Define m_j=∫_Q m e_j, K_j=∫_{∂Q} K e_j. By source Condition2.1, m_0,K_0>0. Set a=m_0K_0. Under mode u(t)∈{+1,−1} the exact coefficients satisfy
    v_0'=K_0 u,   v_j'=−λ_j v_j+K_j u (j≥1).
The measured quantity is y=m_0v_0+Σ_{j≥1}m_jv_j. The nonideal relay switches at the first appropriate opposite threshold, +1 upon α, −1 upon β. The well-posed source trajectory exists globally, with no finite-time switching accumulation (source Theorem2.1; its explicit switch separation estimates are prior).

Group repeated positive eigenvalues into distinct values λ; write
    b_λ=Σ_{j:λ_j=λ} m_j K_j.
Our additional assumption is b_λ≥0 for every positive λ (basis-independent orthogonal spectral projection of the actuator/sensor transfer), not the stronger coordinatewise sign condition in a particular basis. Write c_λ=b_λ/λ. By source Eq2.16 and Remark2.5, Σ_j K_j²(1+λ_j)/λ_j²<∞ and Σ_j |m_jK_j|<∞, so B=Σ_λ b_λ<∞ and Σ_λ c_λ≤B/λ_1<∞. This is a condition on transfer residues, not merely spatial nonnegativity of m and K.

**Theorem.** For every positive gap Δ=β−α and all such m,K,Q satisfying spectral positivity, there is exactly one periodic orbit up to time shift. It has two switches per period 2s, with s the unique positive solution of
    a s+2Σ_λ c_λ tanh(λs/2)=Δ.
At the start of heating its nonconstant modal coefficients are v_j^*=−(K_j/λ_j)tanh(λ_j s/2), and its constant coefficient is uniquely chosen so the measured scalar equals α. At the start of cooling the nonconstant coefficients are their negatives, with constant coefficient chosen so measurement equals β. Every admissible initial H¹ temperature (and admissible initial relay state) converges to this orbit in H¹ with an asymptotic phase shift; the switching durations converge exponentially to s, and the H¹ states at switching times converge exponentially to the two corresponding states. For the continuously parametrized full H¹ profile we assert convergence to the phase-aligned orbit, not a universal exponential rate without stronger temporal modulus assumptions.

On the positively invariant projected box the oriented half-switch map is a global strict contraction in ordinary ℓ¹ on measured eigenspace coefficients. An explicit rate per half-switch is at most
    η=1−a[1−exp(−λ_1 Δ/(a+2B))]/(a+2B) <1.
This may be used as an independent stability certificate for the ideal PDE model. There is no restriction on the threshold gap, modal dimension, or ratio of measured nonconstant residue sum to a; all constants are specific to a fixed admissible sensor/actuator pair.

## 3. Positive observed modal box

Let p_λ(t)=Σ_{j:λ_j=λ} m_j v_j(t). Cauchy–Schwarz and summing over disjoint eigenspaces give Σ_λ |p_λ(t)|≤||m||₂||v(t)||₂, and
    p_λ'=−λ p_λ+b_λ u.
The infinite box X={p∈ℓ¹: −c_λ≤p_λ≤c_λ for all λ} is closed (indeed compact, since c∈ℓ¹), nonempty. Each coordinate stays inside its interval under either relay mode, so X is invariant for projected dynamics. Modes with b_λ=0 simply have a zero coordinate throughout X and cause no difficulty.

At a switching instant take oriented coordinate p=actual p in the heating phase or −actual p in cooling, so in this orientation all curves evolve toward +c. The oriented measured increment over elapsed τ is
    Φ_p(τ) = aτ + Σ_λ (c_λ−p_λ)(1−e^(-λτ)).
The equality follows from constant-mode linear drift and the diagonal ODE; absolute uniform convergence follows c∈ℓ¹ and derivative convergence from Σλc=B. Since p∈X, Φ_p(0)=0, Φ_p'∈[a,a+2B], and Φ_p→∞. Therefore the actual next opposite threshold is reached uniquely at τ(p)>0 solving Φ_p(τ)=Δ, with exact bounds
    τ_min=Δ/(a+2B) ≤ τ(p) ≤ τ_max=Δ/a.
No premature switching or tangency on the box. Let H(p)_λ = c_λ+(p_λ−c_λ)e^(-λτ(p)), the end-of-phase unflipped coordinate. The oriented next-half map is M(p)=−H(p), since the relay then changes sign. Both H and M preserve X.

If p≤q coordinatewise, then Φ_p(τ)≥Φ_q(τ) for all τ, and τ(p)≤τ(q). The coordinate heating evolution is increasing in its initial coordinate and, on X, increasing in elapsed time. Thus H(p)≤H(q). Since both reach the same threshold increment,
    Σ_λ (H(q)_λ−H(p)_λ) = Σ_λ(q_λ−p_λ)−a[τ(q)−τ(p)].
The first quantity is the ℓ¹ distance since coordinates ordered. Evaluate Φ_p−Φ_q at τ(p):
    Δ−Φ_q(τ(p)) = Σ_λ(q_λ−p_λ)(1−e^(-λτ(p)))
                   ≥ [1−e^(-λ_1 τ_min)] ||q−p||₁.
With Φ_q'≤a+2B, the left side is at most (a+2B)[τ(q)−τ(p)]. Substitution into the mass identity proves
    ||H(q)−H(p)||₁ ≤ η ||q−p||₁.
For arbitrary p,q choose coordinatewise min p∧q and max p∨q, still in X. Monotonicity sandwiches both images between the images of these extrema, and their initial ordered difference equals ||q−p||₁. This proves the same bound for any p,q and hence for M. No differentiability or linearized Poincaré derivative is used.

Also for every p,q∈X,
    |τ(p)−τ(q)|≤||p−q||₁/a,
by the uniform lower slope a and |Φ_p(t)−Φ_q(t)|≤||p−q||₁ for fixed t. The bound η is strictly less than1 even if B=0; then X is a singleton, and formulas remain valid.

## 4. Unique cycle on box, all modes and all gaps

The contraction theorem gives a unique p^*∈X with M(p^*)=p^*, and all oriented switching iterates converge geometrically. For τ(p^*)=s the equality −H(p^*)=p^* solves
    p^*_λ=−c_λ (1−e^(-λs))/(1+e^(-λs))
          =−c_λ tanh(λs/2).
The threshold equation reduces exactly to a s+2Σ c_λ tanh(λs/2)=Δ. This continuous function is zero at s=0, strictly increasing since a>0 and residues nonnegative, unbounded; unique s. The formula is the source's Eq4.9 after grouping, not claimed new; the global contraction is new mechanism.

Reconstruct all nonconstant source modes v_j^*=−K_j/λ_j tanh(λ_j s/2), belonging to H¹ by source spectral bound. Each mode at end of heating equals −v_j^*, and one cooling phase of same duration returns to v_j^*. In the constant mode choose v_0^α=(α−Σ m_j v_j^*)/m_0. Then at end of heating measurement is β by threshold equation; constant coefficient has risen by K_0 s and cooling returns it. Throughout a phase projected coefficients in their box ensure strict monotone sensor toward opposite threshold, so this is an admissible actual source solution with exactly those switches. The profile is symmetric around (α+β)e_0/(2m_0) in time half-period, source-known symmetry confirmed. Zero residue at some eigenspace does not imply its individual modal forcing is zero; the reconstruction explicitly retains all such invisible modes.

## 5. Arbitrary admissible initial H¹ state, without assuming it lies in the box

Fix any source initial condition and relay state. Let t_n be successive switching times after discarding a possible partial first phase. Existence of infinitely many switches follows since bounded nonconstant modal weighted contribution and nonzero constant-mode slope eventually force opposite threshold if a relay is held indefinitely; source no-Zeno theorem ensures t_n→∞. One can use source quantitative bounds on interswitch durations directly; below we also obtain eventual bounds from spectral positivity.

Define auxiliary measured modes p^c_λ(t) by clipping initial p_λ(0) into [−c_λ,c_λ] and evolving according to the *same actual relay input* u(t), not their own relay. They remain in X, and difference
    δ_λ(t)=p_λ(t)−p^c_λ(t)=δ_λ(0)e^(-λt)
satisfies ||δ(t)||₁≤D_0 e^(-λ_1 t), D_0=||δ(0)||₁<∞. Indeed initial p∈ℓ¹ and c∈ℓ¹. The oriented actual coordinate during a phase differs by σδ from the clipped coordinate. At a true switching instant with orientation σ_n, put x_n=σ_n p^c(t_n)∈X, and τ_n=t_(n+1)−t_n. Endpoint thresholds give the exact identity
    Δ = Φ_(x_n)(τ_n) − Σ_λ σ_n δ_λ(t_n)(1−e^(-λτ_n)).
No monotonicity of the actual early-time temperature is presumed; this identity follows simply from its modal solution and the actual endpoint thresholds. Therefore
    |Φ_(x_n)(τ_n)−Δ|≤D_0 e^(-λ_1 t_n),
and the slope lower bound of the clipped map gives
    |τ_n−τ(x_n)|≤(D_0/a)e^(-λ_1 t_n).
In particular eventually τ_n∈[τ_min/2,2τ_max], since τ_min>0 and τ_max finite. Thus t_n≥cn−C for some c>0 (after finitely many initial switches). Conversely upper bound controls total times. This proof need not differentiate actual measured trajectories at the relay switches.

Under the actual switching duration, the clipped next oriented state is
    x_(n+1),λ=−c_λ−(x_n,λ−c_λ)e^(-λτ_n).
The difference from M(x_n) is at most
    Σ_λ 2λ c_λ |τ_n−τ(x_n)| ≤ (2B D_0/a)e^(-λ_1 t_n),
by derivative bound for clipped modal heating flow. Hence
    ||x_(n+1)−p^*||₁ ≤ η||x_n−p^*||₁ + C e^(−c' n).
By summing the elementary inhomogeneous geometric recursion, the left state error decays exponentially in n (choose any rate strictly larger than max(η,e^−c'), still <1, when equal roots would yield polynomial n). The actual oriented p differs by exponentially small δ, so also converges exponentially. Lipschitz τ then gives |τ_n−s| exponentially small. Since switches alternate, t_n−ns tends a finite phase constant up to indexing (Σ|τ_n−s|<∞), with exponentially decaying remaining error. No assumption that the actual observed initial state ever enters the box exactly was used.

## 6. Full H¹ states, phase and periodic uniqueness

The source modal regularity identity ||v||_{H¹}²=Σ(1+λ_j)|v_j|² and Eq2.16 imply c^full_j=K_j/λ_j defines a vector in nonconstant H¹. At t_n, let z_n,j=σ_n v_j(t_n), j≥1, and let z_j^*=−c^full_j tanh(λ_j s/2), the same reference for either orientation. The exact phase recurrence is
    z_(n+1),j=−e^(-λ_jτ_n) z_n,j −(1−e^(-λ_jτ_n)) c^full_j.
Subtract the fixed relation with s; in weighted ℓ²,
    ||z_(n+1)−z^*||_{H¹} ≤ e^(-λ_1 τ_n)||z_n−z^*||_{H¹}
         + ||[(e^(-λ_jτ_n)−e^(-λ_js))(z^*_j−c^full_j)]_j||_{H¹}.
Eventually τ_n,s≥τ_min/2. The absolute scalar difference is bounded by |τ_n−s|sup_{λ≥λ1} λ exp(−λ τ_min/2), finite; z^*−c^full∈H¹. Hence the forced term is exponentially small, and the first coefficient is uniformly <1. This proves exponential convergence in H¹ at switches for all nonconstant modes, including measurement-invisible eigenspaces, without dividing by a small m_j or K_j.

The constant mode at switches is determined by actual y=α or β minus its nonconstant sensor contribution; m_0>0 and m∈L² yield exponential convergence of the respective constant modes. Inside a phase, the orbit formula has a bounded semigroup factor and additive c^full_j(1−e^−λ_j t), and zero mode affine in time with slope ±K_0. Thus comparing at equal elapsed phase time to the corresponding extension of the reference phase, H¹ differences stay uniformly bounded by the previous switch-state error. As τ_n−s→0, the reference extension over any small extra elapsed interval converges in H¹ to its endpoint by strong continuity of the Neumann semigroup on H¹. The same strong continuity makes the reference periodic trajectory uniformly continuous over its period. Since t_n−ns converges to a limiting phase, these estimates imply actual v(t) tends in H¹ to that single phase-shifted periodic function. The phase shift depends on initial state. The theorem deliberately does not claim a uniform continuous-time exponential H¹ rate solely from the cited boundary regularity.

Finally every periodic trajectory must have alternating switches: otherwise constant mode drifts indefinitely. Its projected coordinates belong to X because each is the unique bounded whole-line solution of p_λ'=−λp_λ+b_λu under its periodic input, with |p_λ|≤b_λ/λ by convolution from −∞. Thus oriented projected switching states cycle under the strict contraction; every such finite periodic sequence equals p^*. Indeed a contraction has no nontrivial periodic points, applying the iterated inequality to the unique fixed point. Hence all dwell times equal s. Every invisible and visible full nonconstant mode is then uniquely determined by periodic forcing, and the constant mode by a threshold. This gives exact uniqueness up to time shift, not merely local uniqueness of two-switch cycles. It also follows independently from the established global convergence.

## 7. An admissible sensor design class; limitations

Spectral positivity is broad and basis independent, but not implied by arbitrary nonnegative physical source and sensor shapes. A mathematical way to ensure it is to choose sensor as heat-smoothed boundary actuator: for δ>0 take m_j=e^(−δ λ_j) K_j for all modes, including m_0=K_0>0. Source boundary spectral summability implies this is an H¹ (indeed smooth interior) weight, and each residue b_λ=e^(−δλ)Σ_{j:λ_j=λ}K_j²≥0. For a nonnegative nontrivial boundary actuator K, this weight is nonnegative: equivalently m(x)=∫_{∂Q} heat_kernel_N(δ,x,z) K(z) dσ(z), the positive Neumann heat kernel evaluated up to boundary for positive time, by eigenfunction expansion. This is also seen from duality pairing with the positive Neumann semigroup's boundary trace. The sensor can be normalized by a positive scalar without altering spectral positivity. No requirement that it be near its mean; the result holds for every positive smoothing scale and any gap. This is an ideal mathematical sensor-design criterion only, not an instrumentation recommendation or experimental validation. Other pairs with summed spectral positivity also qualify.

Conclusions rely on nonempty connected smooth source geometry, positive m_0K_0, all aggregated nonconstant residues nonnegative, exact nonideal relay without extra delays, and the source linear heat equation. No arbitrary signed residue, generic nonlinear thermostat, delayed relay, radiation/convection device, finite implementation robustness, or literal resolution of source Remark4.3 for general signed parameters is claimed. The problem of arbitrary sign-indefinite sensor–actuator transfer remains open here. The conditional source characteristic equation, existence for large thresholds/near-constant weights, and finite linearized matrix are recognized prior; distinct content is global nonlinear contraction, all gaps and all admissible initial states under the explicit spectral sign hypothesis, with exact measured and full-modal phase convergence.
