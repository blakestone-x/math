# Unique smooth maximizing curve for the Luce-permutation LIS variational constant: a concave change of variables and a shooting formula

Internally reviewed mathematical manuscript, 25 December 2026. The exact v2 source (23,657 bytes, SHA256 26ea8f6c13919162475069b435e6614dc11949575b7d970a305e47a996471a3b) passed two independent internal mathematical audits; the current version changes review status only. In *The longest increasing subsequences of Luce permutations and permutons*, Jacopo Borga and Victor Dubach, arXiv:2610.30382v2, Section 3.4, immediately after Lemma 3.14 and Remark 3.15, explicitly raise the existence of a unique smooth maximizing curve for their variational LIS constant, and note they have no useful formula. The question remains in current v2. We establish existence and uniqueness on the entire nonincreasing C¹ finite-action class, a constructive two-dimensional ordinary differential equation with unique shooting parameter, and an exact action-finiteness criterion. In particular it covers all profiles in their Theorem 3.13, including weights tending to zero at the right endpoint. This is a deterministic variational theorem, not a new proof of the original probabilistic LIS law; an unconditional near-maximizer localization corollary for regular positive profiles follows when combined with an already established shape/localization theorem. No KPZ fluctuation or Tracy–Widom statement is claimed.

## 1. The problem and results

Let f:[0,1)→(0,∞) be C¹, finite and nonincreasing. Define

    A_f(u)=∫_0^1 sqrt(f(t) u'(t) exp(−f(t)u(t))) dt,
    K(f)=sup_u A_f(u),

over all finite-valued nonnegative nondecreasing right-continuous functions u on [0,1). The derivative is the almost everywhere derivative of a monotone function; jumps and singular parts contribute nothing directly to the integrand, just as in the source. Endpoints at 1 need not be finite. Multiplying f by a positive constant leaves K unchanged by inverse rescaling u.

For each integer k define I_k={t∈[0,1): k≤−log f(t)<k+1}, p_k=Leb(I_k). Empty bins contribute zero. The nonempty bins are intervals up to endpoint conventions and the set of lower k is bounded since f≤f(0).

**Theorem.**
1. K(f) is finite if and only if Σ_k sqrt(p_k)<∞. More explicitly, with universal positive constants,

    sqrt(1−e^(−1)) exp(−e/2) Σ sqrt(p_k)
        ≤ K(f) ≤ sqrt(e) Σ sqrt(p_k).

If the sum diverges, the variational supremum is infinite, and an admissible finite-valued-on-[0,1) increasing curve realizes infinite action.
2. Whenever K(f)<∞, the supremum has a unique maximizer among all admissible right-continuous monotone functions. It belongs to C¹([0,1)), obeys u*(0)=0, u*'(t)>0 for all t<1, and u*(t)→∞ as t↑1.
3. Put a(t)=f'(t)/f(t)≤0. For each T∈(0,1) there is a unique c_T>0 such that the solution of

    v'=a(t)v log v−q,
    q'=2a(t)(1+log v)q,
    v(0)=1, q(0)=c_T                                  (1)

satisfies v(t)>0 for t<T and v(T)=0 by continuous extension. It has q>0 and finite positive limit at T. The map T↦c_T is strictly decreasing. Its limit c*=lim_(T↑1)c_T is strictly positive whenever K(f)<∞. The same solution of (1) with q(0)=c* exists on all [0,1), and

    u*(t)=−log v(t)/f(t),       K(f)=∫_0^1 sqrt(q(t)) dt. (2)

This characterizes the maximizer and constant via ordinary scalar bisection in the initial q value and compact-interval ODE integration; the tail error in the action from t≥T is bounded by the explicit log-bin sum of §2. It does not assert a simple elementary closed-form expression for arbitrary f.

The source Theorem 3.13 assumes f positive finite nonincreasing C¹, −log f convex, and expected LIS of order sqrt(n). Its logarithmic-block criterion yields precisely Σ sqrt(p_k)<∞ in this regime. Our deterministic theorem does not need log-convexity; the probabilistic translation uses the prior LIS theorem within its own assumptions.

## 2. Finiteness and uniform endpoint control

For each I_k, let b_k=e^(−k). There f∈(b_k/e,b_k] up to endpoints. For any admissible u,

    sqrt(f u' e^(−fu)) ≤ sqrt(b_k u' e^(−b_k u/e)).

Cauchy–Schwarz on I_k, and the monotone change-of-variable inequality for the absolutely continuous derivative of u, give

    ∫_(I_k) sqrt(f u' e^(−fu)) dt
      ≤ sqrt(|I_k|) sqrt(∫_(I_k) b_k u' e^(−b_k u/e) dt)
      ≤ sqrt(e p_k).                                  (3)

The last integral is at most ∫_0^∞ b_k e^(−b_k z/e) dz=e. For a monotone u that is not absolutely continuous, this substitution bound follows by integrating the nonnegative derivative of the increasing primitive Ψ(u) (or its measure-valued derivative); jumps and singular portions only enlarge the total primitive increment beyond the AC part. The same proof applies to each truncated bin I_k∩[T,1), giving the uniform tail action bound

    R(T)=sqrt(e) Σ_k sqrt(Leb(I_k∩[T,1))).               (4)

When Σ sqrt(p_k)<∞, dominated convergence of the countable sum gives R(T)→0 as T↑1, uniformly over every admissible curve. This holds also when f vanishes at 1.

For the reverse bound choose one monotone curve which on the interior of each positive-length bin I_k increases linearly from e^k to e^(k+1), with harmless boundary conventions chosen right-continuously. Empty or zero-length bins can be skipped by jumps between consecutive nonempty intervals; because the bins are ordered by k, this preserves monotonicity. At every t<1 only finitely many nonempty bins have been passed (f(t)>0); the chosen function is finite there, and any endpoint jump can be made right-continuously. On the interior of each bin,

    f u≤e,     f u'≥(1−e^(−1))/p_k.

Hence its action on that bin is at least sqrt(1−e^(−1)) exp(−e/2) sqrt(p_k). Summing proves the lower bound, including infinite action when the sum diverges. Degenerate endpoint conventions do not affect these integrals. K(f)>0 always.

## 3. The concave transform and admissible competitors

Write

    v(t)=exp(−f(t)u(t))∈(0,1],   b(z)=z log z, b(0)=0.

On every compact interval inside [0,1), v has bounded variation, since u is monotone bounded there and f is C¹. Its singular derivative (including jumps) is nonpositive, because u has nonnegative derivative measure and the transformation decreases in u; the smooth f contributes only an absolutely continuous term. For the AC derivative,

    J(v)=−v'_ac+a(t)b(v)=f(t)u'_ac exp(−f(t)u(t))≥0.     (5)

Thus A_f(u)=∫sqrt(J(v)). For two admissible curves v_1,v_2 and 0<θ<1, their pointwise mixture v_θ=θv_1+(1−θ)v_2 is again of the required form with an admissible nondecreasing u_θ=−log v_θ/f. Indeed for t_2>t_1 and r=f(t_2)/f(t_1)∈(0,1], monotonicity gives v_i(t_2)≤v_i(t_1)^r. Concavity of z↦z^r yields v_θ(t_2)≤v_θ(t_1)^r, which is the equivalent condition u_θ(t_2)≥u_θ(t_1). Right continuity and nonnegativity are preserved.

Since b is strictly convex on (0,1] and a(t)≤0, the map (v,v'_ac)↦J is concave. Its square root is increasing and strictly concave on [0,∞). Therefore the transformed action is concave on the convex feasible set, with equality only if the J values agree almost everywhere and the b convexity equality also holds wherever a(t)<0. This transform avoids the apparent nonconvexity of the original f u' exp(−fu) expression.

## 4. Finite-horizon optimizer by shooting

Fix T<1 and restrict to 0≤t<T, with endpoint at T allowed to diverge in u. On [0,T], a is continuous bounded, say −M≤a≤0. Consider (1) with q(0)=c>0. Local existence and uniqueness hold while v>0 by standard ODE theory: the vector field is continuous in t, locally Lipschitz in (v,q) for v>0. q stays positive since its differential equation is multiplicative, and v≤1 until it reaches zero, because at v=1 its derivative is −q. Moreover

    q(t)≥c exp(2∫_0^t a(s) ds)≥c exp(−2MT)>0           (6)

since log v≤0. On any compact region with v bounded below, q has bounded growth rate and no finite explosive endpoint. Thus the only possible obstruction to extending to T is approach to v=0.

### 4.1 Ordering and hitting

For c_2>c_1>0, the solutions satisfy

    v_2(t)<v_1(t),   q_2(t)>q_1(t)

for t>0 before either hits zero. The v order begins immediately from v'_i(0)=−c_i. While v_2≤v_1, 

    (log(q_2/q_1))'=2a(t)(log v_2−log v_1)≥0,

so q_2/q_1≥c_2/c_1>1. If v curves could first touch later, the difference derivative at that time would point strictly back into this order, since the q difference is strictly positive. This proves order throughout. Furthermore w=v_1−v_2 satisfies

    w'≥−M w+(q_2−q_1),

because z↦a(t)b(z) has derivative a(t)(1+log z)≥−M for 0<z≤1. By (6) and the ratio bound, q_2−q_1 has a deterministic strictly positive lower bound on the interval, so w stays bounded below by a positive multiple of 1−e^(−Mt) for t>0 (interpret M=0 by continuity). Thus if the higher-c solution hits zero at a positive time, the lower-c solution is still strictly positive then. Hitting times are strictly ordered whenever both are in [0,T].

Near v=0, q has the positive lower bound (6), while |a v log v|→0 uniformly. Hence once v is small enough it decreases strictly with v'≤−q/2. Along that final portion,

    |dq/dv| = |q'/v'| ≤4M |1+log v|.

The right side is integrable at zero, so q has a finite positive limit as v→0, and the zero is reached in finite time with a finite strictly negative limiting velocity. These estimates are uniform for c in a small compact neighborhood of any fixed positive c. They prove continuous dependence of hitting times locally: first use ordinary continuous dependence until just before the zero, then the uniform small-v estimate bounds the remaining duration by a constant times the small current v; it also bounds q there. More explicitly, one may extend the continuous coefficient a a short distance beyond T if necessary for this argument, without changing any pre-T solution. In particular the sets of c values which hit strictly before T and which stay strictly positive through T are open.

Small positive c stay away from zero by ordinary continuous dependence on the solution c=0, v≡1,q≡0 over the compact interval. Large c hit strictly before T: while v>0, v'≤M/e−c e^(−2MT) by (6), so with c large the derivative is bounded above by a large negative constant and v cannot survive to T. The preceding two nonempty open sets cannot partition the connected c>0 line. A c outside both must have v→0 exactly at T (no other obstruction as observed). Strict ordering gives uniqueness, called c_T. The finite positive q limit and v(T)=0 follow from the small-v estimates. Comparing horizons T_1<T_2 now gives c_(T_1)>c_(T_2): the longer-horizon solution is positive at T_1 while the shorter hits zero there, and the ordering argument prohibits its having equal or larger c. The coefficient a is the same on the overlapping intervals.

For this shooting solution define u_T(t)=−log v(t)/f(t), t<T. It starts at zero, is C¹, satisfies u_T'=q/(f v)>0 by (5) and the first ODE, and diverges as t↑T since f(T)>0 and v(T)=0. Its action is ∫_0^T sqrt(q)dt, finite because q has finite endpoint limit.

### 4.2 Dual certificate for the finite maximum, including singular competitors

Set ℓ(t)=1/(2sqrt(q(t)))>0 for the shooting solution. Its second ODE is equivalent to

    ℓ'=−a(t)(1+log v(t))ℓ.                              (7)

For a general admissible competitor ~v and its ~J≥0, the pointwise supporting inequalities of sqrt and convex b, using a≤0, give almost everywhere

    sqrt(~J)−sqrt(q)
       ≤ ℓ[-(~v'_ac−v')+a(1+log v)(~v−v)].          (8)

This also holds if ~J=0. On a compact interval ending at r<T, integrate by parts with the BV function Δ=~v−v (right-continuous). Since the singular derivative d~v_sing is nonpositive, one obtains

    ∫_0^r -ℓ Δ'_ac dt
       = −[ℓ Δ]_0^r + ∫_0^r ℓ' Δ dt + ∫_(0,r] ℓ d~v_sing
       ≤ −[ℓ Δ]_0^r + ∫_0^r ℓ' Δ dt,                    (9)

taking r at continuity points of ~v if desired, which suffices when tending to T. Equation (7) cancels the remaining integral in (8). Thus

    ∫_0^r (sqrt(~J)−sqrt(q))dt
        ≤ −ℓ(r)(~v(r)−v(r))+ℓ(0)(~v(0)−1).

As r↑T, v→0 and ℓ has a finite positive limit. The competitor ~v(r) has a nonnegative limit there because it is exp(−f u) with monotone u and f(T)>0. Since ~v(0)≤1, the right-hand limit is nonpositive. The actions are finite on [0,T) by the finite-horizon version of (3), so monotone convergence of their two nonnegative integrals is applicable to the difference. Hence every competitor has action at most the shooting solution's, including all possible jumps and singular derivative parts. Denote the true finite-horizon supremum by K_T. This proves

    K_T=∫_0^T sqrt(q_T(t)) dt.                           (10)

It is not merely a necessary Euler-Lagrange condition; the concave tangent certificate gives global optimality. Uniqueness on the full domain will be shown separately in §6, and the same reasoning or (9) yields uniqueness for this finite horizon.

## 5. Passage to the endpoint of the source domain

Now assume Σ sqrt(p_k)<∞. Since a shooting maximizer may diverge at T<1, it need not be an admissible full-horizon curve. However, for each r<T truncate u_T at r and keep it constant on [r,1). This is an admissible full-horizon curve with action tending to K_T as r↑T. Thus K_T≤K(f). Conversely for any full-horizon competitor its action up to T is at most K_T and its remaining action is at most R(T). So

    0≤K(f)−K_T≤R(T)→0.                                  (11)

Let c*=lim_(T↑1)c_T≥0 by monotonicity. It is strictly positive. Otherwise, for any fixed t<1, ordinary continuous dependence on the initial zero-q solution over [0,t] gives v_T→1 and q_T→0 uniformly there as T↑1. Hence ∫_0^t sqrt(q_T)→0. For any T>t, the tail action from t to T is at most R(t), by exactly the same log-bin bound (4), even for a curve diverging at T. Taking T↑1 in (10)–(11) would imply K(f)≤R(t) for every t<1, so K(f)=0 on sending t↑1, contrary to the positive lower bound of §2.

Solve (1) from c*. It exists with v>0 and q>0 on every compact time interval [0,t] with t<1: choose T_0∈(t,1). Then c*≤c_(T_0), and the comparison gives v*≥v_(T_0)>0 on [0,t] and q*≤q_(T_0) there. Formula (6) gives positive lower bound and there is no explosion on this compact interval. Thus the solution extends to all [0,1). Continuous dependence gives v_T,q_T→v*,q* uniformly on each [0,t], for T sufficiently near 1. Define u*=−log v*/f, so u* is C¹, positive increasing from zero, with u*'=q*/(f v*)>0. For any t<1, the finite-horizon action K_T differs from its truncated integral up to t by at most R(t). Use compact convergence, (11), and then R(t)→0. This gives precisely K(f)=∫_0^1 sqrt(q*)=A_f(u*), proving attainment and formula (2). The argument works for an unbounded logarithmic derivative near 1, since ODE compact control is local and endpoint integrals have the uniform log-bin estimate.

Finally u*(t) must tend to infinity as t↑1. If instead L=lim u*(t)<∞, fix T close to 1, set I=∫_T^1 f(t)dt>0, and leave the optimal curve unchanged before T. Replace its tail by the increasing function

    u_alt(t)=u*(T)+(∫_T^t f(s)ds)/(f(T) I),   T≤t<1.

The original tail action is at most sqrt((L−u*(T)) I) by Cauchy–Schwarz and e^(−fu)≤1. The alternative obeys f(t) u_alt(t)≤f(T)u*(T)+1 and u_alt'=f(t)/(f(T)I), so its tail action is at least

    exp(−(f(T)u*(T)+1)/2) sqrt(I/f(T)).

This is larger for T sufficiently near 1: L−u*(T)→0, f(T)≤f(0), and the exponential lower factor stays bounded away from zero if L finite. Contradiction to attainment. Hence u*→∞. This also means the corresponding rank-coordinate curve F∘u* has endpoint 1 at t↑1 in the source notation F(y)=∫(1−e^(−yf(t)))dt, while starting at 0. No assertion that v*(t) must tend to zero when f(t) itself tends to zero is needed.

## 6. Uniqueness for the full nondecreasing right-continuous domain

Suppose another admissible ~u attains K(f) and form ~v=exp(−f~u). The mixture with v* at any fixed θ∈(0,1) is admissible as shown in §3, and the transformed concavity implies its action is at least K(f); maximality gives equality. The nonnegative pointwise integrand gap must therefore be zero almost everywhere (all actions finite). Strict concavity of sqrt implies

    J(~v)=J(v*)=q* a.e.,

and strict convexity of z log z where a(t)<0 further gives ~v=v* a.e. on that open subset. From (5), the AC derivative of ~v solves

    ~v'_ac=a ~v log ~v−q*,

while its singular derivative is nonpositive. Its initial value ~v(0)≤1=v*(0). Thus a scalar comparison shows ~v≤v* throughout [0,1). To justify the comparison including jumps, on each compact interval both functions are bounded below by positive constants (u bounded there, f bounded), so z↦a z log z is uniformly Lipschitz there. The difference Δ=v*−~v solves in BV measure notation

    dΔ=c(t)Δ dt+dκ,

where κ is the nonnegative measure −d~v_sing and the difference quotient c(t) is bounded on the compact interval (set it to a convenient bounded derivative at equality). Variation of constants for linear scalar BV equations, obtained by multiplication by exp(−∫c), gives

    Δ(t)=e^(∫_0^t c)[Δ(0)+∫_(0,t] e^(−∫_0^s c)dκ(s)]≥0.

This also shows that any strict positive Δ at some time remains strictly positive at all later times less than 1. Therefore if ~v differs from v*, there is a time t0<1 after which Δ is everywhere positive. If a is negative at any later time, continuity of a gives an open interval of strict negativity and the equality requirement ~v=v* a.e. there is violated. Otherwise a=0 identically after t0, so f is a positive constant on that terminal interval. By §5 u*→∞, so v*→0 there. But with a=0 the difference equation becomes dΔ=dκ≥0, so the positive difference cannot shrink; this would force ~v negative before 1, impossible. In either case contradiction. Consequently v*=~v everywhere, including the starting point and all possible right-continuity choices, and hence u*=~u. This proves uniqueness among all the original admissible curves, not just smooth critical points.

## 7. Consequences and scope

For f constant, a=0 gives q_T=1/T and v_T=1−t/T, so c*=1, u*=−log(1−t)/f and K(f)=1, agreeing with the uniform permutation law. For general f the shooting characterization is a well-conditioned monotone specification of the initial c on each finite interval in the mathematical sense of unique ordered hits and continuous dependence; numerical precision for arbitrary input profiles and arbitrary singular endpoints is not asserted.

The variational optimizer for the source's rank coordinates is φ*(t)=F(u*(t)). It is unique, starts at (0,0), strictly increases C¹ locally, and reaches (1,1) at the terminal limit. The source conjectures that longest subsequences should concentrate around this curve once uniqueness is established. We do not assert a new general probabilistic localization theorem in this note. However, for f bounded away from zero on [0,1), apply the independent-score stratified shape/localization result of C. D. Long, Hexagon 2612.00080v1, Section 6, which localizes optimal chains around the set of maximizing curves for continuous compact row densities. Make the increasing score change z=1−e^(−c u) with c>0 strictly below inf f; the row density for Exp(f(t)) is f(t)/c (1−z)^(f(t)/c−1), continuously extending to zero at z=1 for continuous f on [0,1] (the monotone f has a positive limiting value there). The action is invariant under this increasing coordinate change, and the present smooth unique optimizer reaches full endpoints. Thus its maximizing path set is a singleton in the usual monotone graphical/path sense: any jumps or skipped vertical segments at an interior time correspond to a right-continuous monotone function with jumps, already ruled out; horizontal/path reparameterizations have the same geometry. There is one additional path-domain boundary: the compact path class may reach z=1 at an interior time T<1 and stay there. In the transformed variable this is v=0 on [T,1), interpreted by continuity with 0 log 0=0 and J=0 on that tail. The same monotone compatibility inequality v(t₂)≤v(t₁)^r holds for v≥0. Such a curve has action at most K(f): truncate its extended score u at M and take M→∞, or use the preceding finite-horizon upper bound on [0,T] by restriction and limits. Its convex mixture with v* is strictly positive before 1, hence admissible in the original class, and concavity of J followed by strict concavity of square root improves the weighted mean action strictly on the positive-length tail, where J=0 and q*>0. Thus it cannot maximize. An initial vertical piece is likewise represented by v(0)<1 and was excluded by uniqueness. Long's Theorem 7.2 then supplies localization in compact score coordinates, and the increasing continuous rank transform associated with the score marginal gives localization in rank coordinates (empirical marginal distribution converges uniformly under that theorem's independent-score setting). This bounded-positive corollary credits the exact prior theorem; no claim here for degenerate f→0 endpoint localization, moderate deviations, fluctuation exponent or law.

## 8. Primary and prior comparisons

[1] J. Borga and V. Dubach, *The longest increasing subsequences of Luce permutations and permutons*, arXiv:2610.30382v2, https://arxiv.org/html/2610.30382v2 , Theorem 1.7/3.13, Lemma 3.14 equation (26), and explicit stated open unique C¹ maximizer after Remark 3.15 in Section 3.4. This source establishes the variational long-subsequence law, and we do not claim it as new. Its assumptions for that probabilistic law include −log f convex and expected LIS order sqrt(n); our purely deterministic result is broader as described.

[2] C. D. Long, *Stratified Hammersley laws for Luce permutations*, Hexagon 2612.00080v1, https://hexagonmath.org/pdf/2612.00080v1 . Sections 2–6 establish row-stratified shape, viscosity equation, and preparatory localization; Theorem 7.2 supplies localization conditional on maximizing-path uniqueness; sections 8–11 give Luce/endpoint profile extensions. The full text contains conditional uniqueness language but no explicit solution of [1]'s C¹ optimizer conjecture or the transform (5). The localization corollary above is explicitly a consequence of that prior theorem combined with the present optimizer theorem.

[3] Z. He, WRS-P012132-v1 Dec22 2026, *A weight formula for decreasing subsequences in monotone Luce arrays*, and WRS-P007184-v1 Dec10 on geometric LDS two-point behavior. These deal with the different decreasing-subsequence questions and cite the related Long profile results; no unique maximizing increasing-action curve in their examined scope.

Exact current source v2 and Long PDF were checked directly. Direct WRS exact source search found the two related LDS papers [3]; targeted 'Luce longest increasing subsequence variational optimizer' returned zero. Conventional exact-source/unique optimizer/variational mechanism checks and internal exact-ID GitHub search located the source and related papers but no matching optimizer theorem. These checks are provisional, not exhaustive priority certification. Ordinary ODE theory, supporting hyperplane concavity, BV integration by parts, and Cauchy–Schwarz are classical. The explicit transform and global shooting/certificate are the proposed distinct result. Independent review: the Predual2 review of v1 (5,049 bytes, SHA256 f169c2c919e57c7a14f9fff5e0128dff62a1d87385a5d088390f771265c353c0) and the subsequent v2 localization-only delta both passed; Predual3 independently reviewed the complete v2 (6,828-byte review, SHA256 5887c6d35c499f7b1ec7c174a24366b2dd2bc4349f8c022255a8f9ba14418e0b) and also passed. Review records accompany this manuscript in its repository packet. No Lean or external peer review; these internal audits do not certify priority.

**End of manuscript.**
