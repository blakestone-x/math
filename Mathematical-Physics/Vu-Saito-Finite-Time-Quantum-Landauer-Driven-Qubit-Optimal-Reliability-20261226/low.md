# Full exact-duration heat–fidelity frontier for bounded-gap Ohmic driven qubits, including low targets

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `355e1748850edb84abe4c3b54547fd4fba04d2826e3000022da9ab7644bd9388`. No external peer review or settled priority.

Independently internally audited mathematical companion to *Vu-Saito-All-Coherent-Controls-High-Fidelity-Heat-Pareto-Exact-Classical-Reduction-Bounded-Ohmic-Gap-Optimization-Companion-20261226.md* (16803B), independently audited high-fidelity main. Same Vu–Saito arXiv2106.05743v3 Eq11–12 model, initially maximally mixed qubit, arbitrary measurable axis/gap controls, bounded allowed gap E_-≤E≤E_+ and endpoint quenches. This extension proves prescribed-duration all-target optimizer in the remaining low target range; it does not extend to finite slew, other baths without the required monotonic g, nonmaximally mixed input, or physical-device operation. No new named solve count. Independent audit required.

## Theorem

Use the notation and heat convention of the companion:
s(E)=tanh(βE/2), Γ(E)=αE coth(βE/2), g(E,R)=Γ(E)(s(E)−R). Gap E_-=0 has continuous Γ(0)=2α/β and the already-established full-target result. Suppose henceforth E_->0, and T>0 fixed. Write
R_lo(T)=s_-(1−exp(−Γ_- T)), R_hi(T)=s_+(1−exp(−Γ_+ T)).
Then the least possible heat **over all controls with no target restriction whatsoever** is E_-R_lo(T)/2. Constant gap E_- and fixed axis realizes this. If target fidelity at least (1+R_*)/2, with R_*∈[0,1), then:

(a) for R_*≤R_lo(T), the same constant gap along target ground axis is heat-optimal and attains fidelity (1+R_lo(T))/2 (possibly overshooting the target).
(b) for R_lo(T)<R_*≤R_hi(T), the scalar radius-minimization formula in the earlier companion attains exact T, ends at R_*, and is globally heat-optimal among all coherent controls. At R_*=R_hi(T) this is constant E_+; otherwise choose λ>0 so time integral equals T.
(c) for R_*>R_hi(T) no feasible control.

Thus the full constrained heat–fidelity frontier for all squared fidelities is exact. The Pareto-undominated curve consists of the scalar exact-target minimizers in [R_lo(T),R_hi(T)] (points below the left endpoint are dominated); at minimum this interval contains every undominated attainable objective pair. Source combined objective Eq12 for any mixing weight λ_source∈[0,1) can therefore be minimized over this single compact feasible interval using the scalar cost formula, with constant E_- at its left endpoint. No assertion of a closed numerical optimal radius for each λ_source.

## Proof of exact unconstrained heat lower bound

Let arbitrary admissible control produce radius R(t)=|r(t)|, R(0)=0, heat Q(t) on [0,T]. Denote c(t)=r·g_axis/R for R>0. The audited companion gives:
(i) Q'=(EΓ/2)(s−Rc);
(ii) Q'≥(E/2)R' pointwise a.e., including nonnegative angular/dephasing term;
(iii) entropy production βQ'+S'(R)R'≥0 (S decreasing).
The radius is AC, R≥0, full rank. At R=0, (i) holds with Rc=0, and R'=0 a.e. on its zero set. In Ohmic model g(E,R) is strictly increasing in E for 0≤R<1, as independently shown earlier (g_E=α(1−R f')>0 with 0≤f'<1).

Case 1: R(t)≤s_- throughout. Then since c≤1 and s≥s_-, the heat derivative is nonnegative, and
2Q'(t)/E_- ≥ Γ(E)(s(E)−R) = g(E,R) ≥ g(E_-,R).
Also when R'>0, (ii) and E≥E_- give 2Q'/E_-≥R'. If R'≤0 the same inequality follows from nonnegative Q'. Let C(t)=2Q(t)/E_-. It follows that C'≥R' a.e., C(0)=R(0)=0, so C≥R pointwise; and since g_-(u)=Γ_-(s_-−u) is decreasing affine on the *whole real line*, C'≥g_-(R)≥g_-(C). Multiplying this scalar differential inequality by e^{Γ_-t} and integrating yields
C(t)≥s_-(1−e^{−Γ_-t})=R_lo(t).
In particular Q(T)≥E_-R_lo(T)/2. This argument does not require C≤s_-.

Case 2: R exceeds s_- somewhere. If final R(T)≥s_-, apply the previously audited record-radius entropy comparison to target radius s_- (at most T). It does not require the original direction to match a target axis: the proof uses only final radius≥s_-. The resulting monotone aligned path traverses [0,s_-], and its heat is 1/2∫_0^{s_-} E(r)dr≥E_-s_-/2. Thus original Q(T)≥E_-s_-/2>E_-R_lo(T)/2. If R(T)<s_-, let t0 be the last time R=s_-; exists by AC continuity, and after t0 radius strictly below s_-. Apply the very same record-radius comparison on prefix [0,t0], whose final radius is exactly s_-. It gives Q(t0)≥E_-s_-/2. After t0, (i), c≤1 and s≥s_->R imply Q'≥0 almost everywhere (so no claim heat was nonnegative earlier when R exceeded s_-). Therefore Q(T)≥Q(t0)≥E_-s_-/2. This proves universal minimum without losing the possible negative-heat stretches in high-radius excursions.

Constant axis and gap E_- evolves R'=Γ_-(s_-−R), R(0)=0, giving exactly R_lo(t), Q=E_-R_lo(T)/2. This both attains unconditional heat minimum and proves (a). Endpoint Hamiltonian values may be set by instantaneous quenches as in main, with unchanged state and zero heat.

## Active-time issue for target below s_-

The earlier theorem proves global reduction for **time at most T** for every radius target, and exact scalar flow solution. For R_lo(T)<R_*<s_-, the time of constant minimal allowed gap to hit R_* is
T_-(R_*)=−Γ_-^{-1}log(1−R_*/s_-)>T
by strict increasing scalar solution. Therefore scalar at-most optimizer lies in active time region whenever feasible: if T>Tmin choose λ>0 so T(λ)=T by preceding continuity and endpoint limits; if T=Tmin choose E_+. Thus at-most optimum is already exact T, no padding or holding below equilibrium needed. It provides lower bound for all exact-T controls and is attained by exact-T aligned control. At R_*=s_- or larger existing high-fidelity theorem handles all feasible T. At R_*=R_hi(T), parent max-gap reliability theorem gives feasible unique scalar E_+ and exact heat value, larger impossible. This proves (b),(c), including equality R_*=R_lo covered by (a).

For weighted objective βT λ_source Q−(1−λ_source)F in source Eq12, no control with fidelity below F_lo=(1+R_lo)/2 is better than constant gap at F_lo because that control also minimizes heat. No feasible F above F_hi. For any other attainable pair, the radius-constrained solution at its actual fidelity threshold weakly dominates its heat and attains exactly that same fidelity in active region. Hence full weighted optimum reduces to min over [R_lo,R_hi] of βT λ_source Q_min(R)−(1−λ_source)(1+R)/2. This minimum exists: one can either use the continuous scalar optimizer cost formula (g bounded away from zero on compact λ interior, and at endpoint E_+ uniform saturation), or directly lower semicontinuity of value via convex occupation formulation in radius. For clarity, a simple endpoint argument: at R=R_lo, constant E_- yields minimum; as R decreases to R_lo from above, choose a constant gap E(R) determined by R(T;E)=R. This map strictly increasing because g increasing in E, continuously dependent on E, so E(R)→E_-. Its heat gives an upper bound approaching Q_lo; unconstrained lower gives continuity there. At R_hi, analogous gap→E_+ upper, while any optimal radial control to R arbitrarily close R_hi must satisfy ∫_0^R(1/g(E,r)−1/g(E_+,r))dr≤T−Tmin(R)→0; on positive-speed compact radii, difference for E≤E_+−η uniformly bounded below by η times uniform lower positive derivative of 1/g in magnitude, so E→E_+ in measure. Bounded gap means costs converge. On interior (R_lo,R_hi), λ selected in compact positive interval locally by time comparison at neighboring λ values (strict decrease unless all radius gaps at endpoints; any plateau still permits sandwich values approaching same unique pointwise minimizer); hence cost continuous by compactness and uniqueness. Alternatively only inf over interval suffices for exact optimization value and does not require this continuity. No unproved uniqueness of global scalarized radius.

## Attribution and scope

Vu–Saito source Eq11–12 numerical multiobjective frontier, original conjecture λ=0 only. Earlier high-target companion gives global coherent-detour removal via record entropy; classical scalar heat functional prior Liu et al arXiv2412.04883 and radial drift prior Mukherjee et al arXiv1307.7964 credited. New here is cumulative heat argument for arbitrary final radius and exact T with a positive gap lower bound, plus active-time low target handling. Preliminary direct source search found no exact all-duration argument, priority provisional. No source paper accepted erratum, experiment or hardware inference.
