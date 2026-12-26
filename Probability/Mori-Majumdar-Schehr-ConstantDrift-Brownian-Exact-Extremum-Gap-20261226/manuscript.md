# Exact signed extremum-time gap for Brownian motion with arbitrary constant drift

Author-side candidate, 26 December 2026. F. Mori, S.N. Majumdar, G. Schehr, *Distribution of the Time Between Maximum and Minimum of Random Walks*, Phys Rev E101 (2020)052111, arXiv:2002.12352v3, §VII PDF p25 explicitly asks the drifted Brownian gap distribution, separately from symmetric Lévy flights. Their §III derives drift-zero joint extrema heights/times from three constrained heat propagators, crediting Schehr–Le Doussal, JSTAT (2010)P01009, arXiv:0910.4913. The latter source §1 directly says bias is a straightforward extension and §3 treats general Langevin potentials through RSRG (credit earlier Le Doussal–Monthus cond-mat/0204168). Accordingly, no new claim for the three-block kernel idea, Cameron–Martin transform or general diffusion theory. Our distinct contribution is the explicit normalized all-constant-drift signed gap law in a one-positive-integral double Laplace form, a rigorous thin-layer first-passage derivation of the endpoint-resolved density, and exact independent strong-drift endpoint/gap limits. Conventional exact title/author+drifted BM time gap searches returned the source and adjacent marginal-extreme work (not matching gap transform). Priority provisional; no external review. Concurrent live repo main commit 3227ae3b65c27b004ee905e0fb07cfd2fd0ab17e includes all symmetric walk/stable gap laws and symmetric stable bridge arcs, explicitly reserves drift as separate problem. These prior and contemporaneous efforts are fully distinguished and credited. No asymmetric Lévy walk law asserted. A separate ultraheavy α↓0 companion gives skew stable joint extrema limit, not used here.

## 1. The complete transform and density

Let X(t)=B(t)+c t, 0≤t≤T, standard Brownian variance t, c arbitrary real. Write m=t_min, M=t_max and G=M−m. The source uses τ=−G. For each T>0 extrema times are a.s. distinct and interior, each extremum height unique; standard Brownian facts follow by equivalence of drifted and drift-free Wiener measures on compact horizons. Define, λ>0, ζ≥0,

    K = sqrt(2λ+c²), H = sqrt(2(λ+ζ)+c²),
    I_c(l) = ∫₀ˡ e^{cx} sinh(K x) dx
           = [ e^{cl}(K cosh(Kl)−c sinh(Kl))−K ]/(K²−c²).

Then

    ∫₀∞ e^{−λT} E[e^{−ζG}; G>0] dT
      = ∫₀∞ 2 H e^{−cl} I_c(l)^2
                    /[sinh²(Kl) sinh(Hl)] dl.                (1)

For G<0 and e^{−ζ|G|}, replace c by −c on the right. Equations (1) and reflection determine the entire signed gap law for every c and T>0 by injectivity of the Laplace transform. More directly, the fixed-T density below determines the law without any transform inversion. All integrands after time integration are nonnegative; no conditionally summable spectral rearrangement. At l↓0 the integrand is asymptotic to l/2; at infinity decays exponentially because H>|c|. For c=0 and ζ=0 the integral equals 1/(2λ), as symmetry requires. For general c the two sign transforms sum to 1/λ at ζ=0 by the probability proof below.

For fixed l>0 let p_l(t,x,y) be the standard zero-drift Brownian Dirichlet heat kernel on (0,l):

    p_l(t,x,y)= (2/l) Σ_{j≥1} exp[-j²π²t/(2l²)] sin(jπx/l) sin(jπy/l).

Its inward boundary derivatives in the first and second spatial variables are denoted ∂_x^in, ∂_y^in; at lower endpoint this is ordinary + derivative, at upper − derivative. Put

    A_l(t,x) = ∂_y^in p_l(t,x,0),
    C_l(t) = ∂_x^in ∂_y^in p_l(t,0,l),
    E_l(t,y) = ∂_x^in p_l(t,l,y).

For min first, i.e. 0<u<v<T, min height −a<0, max b>0, l=a+b, terminal coordinate y=X_T+a∈(0,l), the joint density with respect to da db du dv dy is

    (1/4) exp[c(y−a)−c²T/2]
           A_l(u,a) C_l(v−u) E_l(T−v,y).                    (2)

For max first reflect X→−X and exchange roles. Consequently the fixed-T signed gap density for G=d>0 is

    g_c(T,d)=(1/4)e^{−c²T/2} ∫₀∞ dl ∫₀^{T−d} du
          C_l(d)
          [∫₀ˡ e^{−ca} A_l(u,a) da]
          [∫₀ˡ e^{cy} E_l(T−d−u,y) dy],   0<d<T.           (3)

For d<0 use g_{−c}(T,−d). The formula is a genuine density (a.e. suffices); the nonnegative kernel products need no expansion interchange. Scaling G/T law depends only on c√T. The source's opposite sign is obtained by negating d.

## 2. Rigorous thin-layer decomposition, including normalization

We give a first-hitting argument for (2) which validates the constrained-kernel route and fixes its factor 1/4 exactly. For arbitrary smooth compactly supported test φ(a,b,u,v,z) in the open region a,b>0, 0<u<v<T, −a<z<b, let z denote actual terminal height (rather than shifted coordinate). For ε,δ>0 and fixed a,b, take the Brownian path event:

* first hits −a at time u before its first hit of b;
* subsequently first hits b at v<T;
* never exits (-a−ε,b+δ) through time T.

These conditions exactly decompose at the two stopping times. Before u the interval is (-a,b) and exit is at lower endpoint. Between u and v it is (-a−ε,b) and exit at upper endpoint; starting at −a gives lower boundary distance ε. After v it is (-a−ε,b+δ) with starting height b distance δ from upper endpoint. Strict containment vs nonstrict irrelevant since hitting a barrier strictly before T precludes staying on just one side with positive probability (strong Markov and Brownian oscillation), and fixed terminal values have densities.

Consider the expectation of the integral over a,b of φ evaluated at the two stopping times and the terminal z, times the event indicator, divided by εδ. For each fixed continuous path with unique interior extrema, the allowed a,b lie in the rectangle

    max(0,−min X−ε) ≤ a ≤ −min X,
    max(0,max X−δ) ≤ b ≤ max X.

Except endpoints of zero Lebesgue measure, containment and levels-hit are equivalent to membership in this rectangle together with hit order. As ε,δ→0, all first hitting times of the corresponding near-extreme levels converge uniformly over the shrinking rectangle to the true extremum times, by compactness and uniqueness (any contrary sequence has a subsequence yielding a second extremum time). Thus the order eventually agrees with the actual extrema order. Since the true extrema heights straddle zero strictly a.s., the rectangle eventually has area exactly εδ. The test integral converges pathwise to φ evaluated at the actual tuple times 1_{min first}, and is bounded in absolute value by sup|φ|. Dominated convergence yields its expectation.

On the other hand, at zero drift the standard killed heat kernel gives exit density at either boundary equal to half its inward derivative in the endpoint (outgoing probability flux, directly by heat equation conservation and the boundary values zero). Thus the strong Markov property expresses the event's joint density in u,v,z as the product of two such fluxes and the last killed transition density. The first is A_l(u,a)/2. With coordinates translated to lower boundary −a−ε, the second is ∂_y^in p_{l+ε}(v−u,ε,l+ε)/2. As ε→0 this equals ε C_l(v−u)/2+o(ε); the identity follows by integrating the continuous mixed spatial derivative from 0 to ε, where the kernel is zero. The third is p_{l+ε+δ}(T−v,l+ε,z+a+ε)=δ E_l(T−v,z+a)+o(δ), by integrating its inward derivative from the upper endpoint. All limits uniform on compact supports in the indicated open region: lengths l bounded positive, segment times bounded away from zero, and differentiated Fourier sine series converge uniformly there. Extending or restricting the y integration by the vanishing strips causes no issue because φ support is inside the open region. The factor εδ cancels, giving (2) at c=0 with prefactor 1/4. Comparison of the two test integrals proves equality of measures across the whole open region by compact exhaustion; it has all probability of the corresponding order, because Brownian global extrema times are interior distinct and terminal height is strictly between them a.s.

Finally the Cameron–Martin density for adding constant drift c to a standard Brownian path of duration T is exp(c z−c²T/2). Multiply the zero-drift joint density by this factor to get (2), including all normalization and no further unknown constants. This uses fixed finite T only, no unbounded stopping-time change of measure. Integrate a,b with change (a,b)→(a,l=a+b), then y=z+a, and v=u+d; each Jacobian has absolute value one. This gives (3) and the reflection for negative d.

## 3. Explicit time integrations

The Laplace transform of the zero-drift killed Brownian kernel is

    R_q(x,y)= [2/(k sinh(kl))] sinh(k min(x,y))
                                    sinh(k(l−max(x,y))),
    k=sqrt(2q), q>0.

It solves (q−½∂²)R=δ with zero boundary values: one checks the derivative jump −2 at x=y. The required boundary Laplace derivatives can also be seen directly as limits of the positive first-exit Laplace transform and the divided differences. For clarity, interchanging derivatives with time integral is justified by the reflection Gaussian short-time estimates when the positive spatial separation is fixed. For A_l(t,a) with a∈(0,l), and E_l(t,y), fixed separation from the boundary gives an integrable t^{-k}exp(-dist²/(Ct)) bound as t↓0; uniform exponential decay for t→∞ follows from the series. For C_l(t) points are at opposite boundaries, with strictly positive separation l; its mixed-derivative short-time estimate follows similarly from the image series. Thus

    ∫₀∞ e^{−qt} A_l(t,a) dt = 2 sinh(k(l−a))/sinh(kl),
    ∫₀∞ e^{−qt} C_l(t) dt = 2k/sinh(kl),
    ∫₀∞ e^{−qt} E_l(t,y)dt = 2 sinh(ky)/sinh(kl).

For (1), multiply (3) by e^{−λT−ζd} and integrate over 0<d<T<∞. All factors nonnegative by their inward derivative interpretations. With segment lengths u,d,w=T−u−d, Tonelli separates their Laplace transforms. The first and last have q=λ+c²/2 and k=K; the middle q=λ+ζ+c²/2 and k=H. The spatial integrals reduce to

    ∫₀ˡ e^{−ca}sinh(K(l−a))da=e^{−cl}I_c(l),
    ∫₀ˡ e^{cy}sinh(Ky)dy=I_c(l).

Multiplying the three transform factors with 1/4 gives (1). The elementary I_c formula follows by differentiation. At zero drift, I_0(l)=(cosh(Kl)−1)/K; when ζ=0, change x=Kl and then v=tanh(x/2) to get integral (2/K²)∫₀∞ tanh²(x/2)/sinh x dx=(2/K²)∫₀¹ v dv=1/(2λ). This independently confirms the prefactor.

For fixed ζ≥0, the expectation on the left is continuous in T>0: via Brownian scaling couple normalized paths on [0,1] with tilt c√T; as T→T0, uniform path convergence and a.s. uniqueness at T0 yield convergence of extrema times and distinct order; dominated convergence. Hence the λ transform specifies the function for all T, not just a.e. Then the ζ transform specifies each positive or negative finite measure. Equation (3) already specifies it directly.

## 4. Strong drift: exact independent endpoint and deficit limit

Let c>0 and T fixed, or more generally c²T→∞. Under Brownian scaling (c X(t/c²)) has the law of standard Brownian with unit positive drift on the time interval [0,L] with L=c²T. If U_L and V_L are minimum and maximum times of this scaled process,

    (c² m, c²(T−M)) =law (U_L, L−V_L).

Let A be the time of the global minimum of Z_s=B_s+s on [0,∞). The Brownian strong law ensures Z_s→∞; A is finite a.s. and unique by uniqueness on finite horizons, which includes all potential minimizers. For each r>0, the first r and reversed last r increments of the interval [0,L] are independent iid standard Brownian with unit positive drift as long as L>2r. Thus the minimum time U_L truncated to the initial segment and the complementary maximum time L−V_L truncated to the final segment are independent copies of A_r, the minimum time over [0,r]. Both differ from actual extrema times only when U_L>r or L−V_L>r. These probabilities are uniformly bounded by P(∃s≥r:Z_s≤0). Conditioning at r and using the standard drifted Brownian ruin probability exp(−2z) for z>0 gives

    P(∃s≥r: Z_s≤0)
      = P(Z_r≤0)+E[e^{-2 Z_r}; Z_r>0]
      =2 Φ(−√r),                                           (4)

where the last equality follows by completing the square in the normal N(r,r) density. For the reverse process Y_s=X_L−X_{L−s} the law is also unit positive drift and its argmin corresponds to L−V_L. Taking L→∞ then r→∞ gives the joint convergence to independent copies A,A′, since A_r→A a.s. The same exponential bound (4) gives uniform integrability of all powers (and all joint mixed moments).

For s≥0 the Laplace transform of A is

    E[e^{−s A}] = 2/(1+√(1+2s)).                            (5)

Here is a direct normalization proof. For depth a>0, first hit −a by unit positive drift has transform E[e^{−s τ_{−a}};τ finite]=exp[−a(1+√(1+2s))], the elementary half-line hitting ODE or exponential martingale. Conditional on this hit, subsequent probability of not crossing −a−ε is 1−exp(−2ε), independently by strong Markov. Integrate a>0 over the event that the global minimum depth is between a and a+ε, with weight e^{−s τ_{−a}}/ε. Pathwise the integration domain shrinks to the true minimum depth (strictly positive a.s.), with length ε eventually, and near-minimum hitting times converge to A (uniqueness and Z_t→∞). The bounded test weight allows dominated convergence. Hence the transform is lim_{ε→0}(1−e^{−2ε})/ε times ∫₀∞ exp[−a(1+√(1+2s))]da, yielding (5). The half-line standard ruin probability used in (4) is the s=0 case.

Therefore for arbitrary c²T→∞ with c>0,

    c²(T−G) ⇒ A+A′,     E e^{−s(A+A′)} = [2/(1+√(1+2s))]². (6)

All nonnegative integer moments converge. In particular E A=1/2 and Var A=3/4 by differentiating (5); hence c²(T−G) has mean→1 and variance→3/2. [Expand 2/(2+s−s²/2+...) =1−s/2+s²/2+...; E A²=1.] Negative c gives the sign-reflected result c²(T+G). This strong-drift first and last endpoint independence is an exact addition, not a Brownian bridge statement or an arbitrary drift-process claim.

Finally for every continuous fixed path x(t) the locations of maximum of x(t)+ct are nondecreasing in c when ties selected consistently: for c1<c2, maximize at t1 and t2, add the two optimality inequalities to obtain (c2−c1)(t2−t1)≥0. By negation, minimum location is nonincreasing; thus G(c) is nondecreasing under the natural common Brownian coupling. This is elementary and credited as such.

## Scope

Equation (2) rigorously normalizes the classic constrained-kernel method via actual stopping times, not a formal path integral. Equation (1)'s elementary positive integral is the explicit all-c signed transform, and (3) its actual fixed-horizon density. Prior RSRG general Langevin block methodology and zero-bias formulas are acknowledged, as is the concurrent outside-session symmetric stable law. Neither a first-past-last Brownian marginal theorem nor a new generic Girsanov identity is claimed. Exact finite-time Brownian transforms do not solve the full nonsymmetric stable increment or run-and-tumble source questions. No external submission, acceptance or novelty settled.