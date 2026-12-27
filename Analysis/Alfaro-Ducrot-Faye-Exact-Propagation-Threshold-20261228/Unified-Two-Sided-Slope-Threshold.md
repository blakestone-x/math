# Exact logarithmic ignition–bistable threshold for all nonnegative two-sided slope ratios

**Three independent internal mathematical/source audits passed; external priority remains provisional.** Stronger two-phase lower construction supersedes the restricted b≤a derivative-assumption companion as a theorem, while earlier frozen notes retain derivation history. Same source research program. No physical combustion, biological intervention, hardware or implementation claim.

## 1. Primary source and prior

Alfaro–Ducrot–Faye, SIADS19 (2020)1291–1311 DOI10.1137/19M1292187, latest arXiv1910.04016v1 https://arxiv.org/pdf/1910.04016 and author final https://www.math.univ-toulouse.fr/~gfaye/articles/ADF-threhold_final.pdf. Source Assump1.1, Eq1.6 (ball plateau), Prop1.2 usual fixed-height propagation and thresholds, Thm1.3 factor-two logarithmic bounds 1/sqrt(r+) and 2/sqrt(r−). §5.1 numerically proposes ignition coefficient 1/sqrt(1−θ) and observes finite-range cubic scaled slopes 1.53–1.69; explicitly no elaborated guess for bistable coefficient. Official same-author erratum DOI10.1137/20M1385603 https://epubs.siam.org/doi/10.1137/20M1385603 March30 2021, full author-host indexed p1 https://alfaro.perso.math.cnrs.fr/37-quantitative-threshold.pdf#page=1: thanks Grégoire Nadin, original Eq3.5 lacked regularity, bistable Assump0.1 strengthens f(u)≥r−(u−θ) throughout [0,δ−] and fixes proof by linear h, explicitly retains cubic θ<1/2. We credit that existing correction and prior estimates (not claim to repair them). Our new lower and upper use distinct barriers; no uncorrected source Eq3.5 is used, no reliance on either source coefficient inequality.

Classical translating compact Dirichlet eigenfunction subsolutions and KPP speed 2sqrt(b) are prior, e.g. Aronson–Weinberger Adv Math30 (1978)33–76 DOI10.1016/0001-8708(78)90130-5, direct https://memoriam.cse.umn.edu/hfw/Math/AandW78.pdf §§4–5. We use the familiar bump and positive eigenfunction geometry, but add an explicit outer negative phase with different growing amplitude and favorable derivative jump. Matching independent shrinking radial barrier and scalar optimization give phase transition in coefficient. No claim new KPP spreading theorem or first threshold concept.

Conventional exact-source/title and descriptive asymmetric slope/critical-width searches, direct author publication lists and current followups located original, official erratum, Alfaro–Ducrot–Kang2023 nonlocal diffusion, Faye–Zhao2026 fractional diffusion, no matching local two-slope exact coefficient. Indexed specialist WRS/LTS/certXiv/AIProofWatch/Hexagon/aiXiv searches exact ID/title as in preceding notes no hit; no comprehensive direct catalog access. Live repo exact 1910.04016 query zero at program start, concurrent program coordination parent confirmed. Priority remains provisional.

## 2. The theorem

Fixed d≥1, θ∈(0,1), locally Lipschitz f:R→R, zero outside [0,1], f(θ)=0, f>0 on (θ,1). Put g(z)=−f(θ−z). Assume:

(A) Finite two-sided slopes exist:
    a=lim_{w↓0} f(θ+w)/w∈(0,∞),
    b=lim_{z↓0} g(z)/z∈[0,∞).
No derivative continuity or local difference quotient bound required. No ordering between a and b.

(B) Global negative-phase upper comparison 0≤g(z)≤b z for 0≤z≤θ. If b>0, assume g(z)>0 for 0<z<θ and ∫_0^1 f>0 (ordinary unbalanced bistable). If b=0, then g≡0 on [0,θ] (ignition). For b>0, this condition excludes pushed negative reaction violating the indicated linear bound.

(C) Fixed-height propagation property: for each fixed sufficiently small δ'>0, initial (θ+δ')1_{B_R} propagates to1 locally uniformly for R sufficiently large. This is the standard fixed-height result for ignition/unbalanced bistable nonlinearities, e.g. source ADF Prop1.2 and discussion pp3–4 using smooth bistable minorants; we state it explicitly rather than applying the source's corrected local linear assumptions outside their range. No numerical hypothesis.

For u_t=Δu+f(u) on R^d with initial (θ+ε)1_{B_L}, 0<ε<1−θ, write L_ext(ε) for supremum radii with uniform extinction, L_prop(ε) infimum radii with locally uniform propagation to1, exactly source definitions. Comparison gives L_ext≤L_prop. Then

    lim_(ε↓0) L_ext(ε)/log(1/ε)
      = lim_(ε↓0) L_prop(ε)/log(1/ε) = C(a,b),

where the function on all a>0,b≥0 is

    C(a,b) = 1/sqrt(a−b)           if 0≤b≤a/2;
             2 sqrt(b)/a          if b≥a/2.            (2.1)

Both agree at b=a/2. No finite-ε equality L_ext=L_prop is asserted. The result includes ADF ignition for b=0, and exact source cubic with b=a, g(z)=a z−r(1−2θ)z²−r z³, a=rθ(1−θ), θ<1/2. Unlike the source's single r− linear bound across θ, this allows b>a, where their condition cannot hold under finite unequal slopes. The phase diagram is nonvacuous for every pair: e.g. below θ choose f(θ−z)=−b z(1−z/θ), above θ f(θ+w)=a w(1−w/(1−θ)), zero outside. If b>0 choose θ with a(1−θ)²>bθ², so integral f>0; b=0 ignition. Usual fixed-height propagation (C) standard. No extra smoothness assumption needed in proof.

In fact lower bound liminf L_ext/log≥C(a,b) uses only slopes (A) and strict bistable negative sign or ignition sign below θ, not global bound (B) or fixed propagation (C). Global upper comparison is used for matching upper bound.

## 3. Two exact optimizations

For s>0 define κ0(s)=max(0,s²/4−b). Then for any a>0,b≥0,

    sup_{s>0} s/[a+κ0(s)] = C(a,b).                    (3.1)

For s≤2sqrt b, s/a increasing; for s≥2sqrt b, expression s/(a−b+s²/4) whose denominator≥a>0 and derivative sign a−b−s²/4. If b≤a/2 the optimal s=2sqrt(a−b); otherwise s=2sqrt b. b=0 only fast branch, b>a derivative strictly negative in fast branch. Independently,

    inf_{k>sqrt(|a−b|), k>0} (k+b/k)/a=C(a,b).         (3.2)

Derivative sign k²−b. When b≤a/2, boundary k↓sqrt(a−b). When b>a/2, optimum k=sqrt b is strictly greater than sqrt(|a−b|), since either b>a−b or a>0 gives b>b−a; when equal take limiting boundary. For b=0 boundary sqrt a. Strict admissibility k can approximate inf, enabling arbitrary c>C(a,b).

## 4. Lower bound: translating two-phase deficit subsolution

Let z=θ−u, satisfying z_t=Δz+g(z), z_0=−ε inside B_L and θ outside. Actual u between0 and1 by constants, so z bounded. Fix c∈(0,C(a,b)), ℓ=log(1/ε), L=cℓ. Select s>0 so c[a+κ0(s)]/s<1. Choose η>0 sufficiently small, then fixed R large, so

    κ=max(0, λ_R+s²/4−b+η),
    c(a+η+κ)/s<1,                                    (4.1)

where λ_R first Dirichlet eigenvalue of −Δ on B_R (scales R^-2). This follows from strict margin in (3.1) and continuity. By (A) choose δ∈(0,min(θ,1−θ)/2) with
    g(w)≥(b−η)w for 0≤w≤δ,
    g(w)≥(a+η)w for −δ≤w≤0.
The second follows since w<0 and g(w)/w=f(θ−w)/(−w)→a, inequality reverses. These are pointwise slope inequalities only, no derivative assumption.

Take positive first Dirichlet eigenfunction φ_R, normalized φ_R(0)=1, smooth up to boundary, zero there. M_R=sup φ_R finite, m_R=min_{|ξ|=R}(−∂νφ_R(ξ))>0 by strict Hopf lemma and compact sphere (in d1 endpoints). Put β=δ exp(−sR/2)/(2M_R)>0. Choose fixed λ>s+(d−1)/R, fixed D≥(log2)/λ, and define

    T=(L+R+D)/s,
    h(t)=2ε exp[(a+η)t] on [0,T].

Then from (4.1),

    h(T)/(β exp(−κT)) =
      (2/β) exp[(a+η+κ)(R+D)/s] ε^[1−c(a+η+κ)/s]→0.  (4.2)

In particular h(T)→0; ratio h(t)/(βe^(−κt)) increases in t and uniformly tends0 over [0,T]. For small ε therefore h≤δ and h(t)λ<β e^(−κt) exp(−sR/2)m_R uniformly.

For any center y and vector V with |V|≤s, put ξ=x−y−Vt, r=|ξ|. Define the bounded two-phase profile U by

    U(t,x)=β e^(−κt) e^(−V·ξ/2) φ_R(ξ)    if r≤R,
           −h(t)(1−e^(−λ(r−R)))             if r≥R.     (4.3)

It is continuous, matching zero at moving sphere; positive inside, negative outside, with −δ≤U≤δ/2. Inside, direct differentiation in the moving frame cancels drift:
    −V·∇(e^(−V·ξ/2)φ_R)−Δ(e^(−V·ξ/2)φ_R)
       = e^(−V·ξ/2)[−Δφ_R+|V|²φ_R/4].
Thus (∂t−Δ)U=(λ_R+|V|²/4−κ)U≤(b−η)U≤g(U) by κ choice.

Outside write q=r−R≥0, H(q)=1−e^(−λq), so H'>0, H''=−λ H'. Since q_t=−V·e_r, radial Laplacian of H(q) is H''+(d−1)H'/r, and h'=(a+η)h, direct computation gives

    (∂t−Δ)U−(a+η)U
       = −h[−V·e_r+λ−(d−1)/r]H'≤0,

because |V|≤s and r≥R. Since U≤0 near zero, local negative slope inequality gives (a+η)U≤g(U). No subtraction of the growing negative offset within the positive phase is needed; this is why faster b>a and nondifferentiable slopes now work.

At r=R, inner outward radial derivative equals βe^(−κt)e^(−V·ξ/2)∂νφ_R; magnitude at least βe^(−κt)e^(−sR/2)m_R uniformly in direction,V. Outer radial derivative is −hλ. Thus outward derivative jump (outer minus inner) nonnegative by (4.2), uniformly all times, directions, and |V|≤s. The spatial Laplacian consequently has a nonnegative surface measure at the moving sphere. Temporal derivative has no singular surface term because traces of U from both sides coincide, as follows by integrating by parts on each moving region. Hence U bounded distributional subsolution on R^d; locally piecewise smooth, globally bounded, at infinity tending −h(t), no unbounded data. Origin of moving ball smooth, exterior only r≥R>0.

Comparison with z is standard for bounded weak subsolution, bounded solution and locally Lipschitz g: positive-part convex approximation yields distributional ∂t(U−z)_+−Δ(U−z)_+≤C(U−z)_+ with finite Lipschitz constant on common compact range. Whole-space bounded heat comparison gives ≤e^{Ct}heat_t[(U−z)_+(0)] (or standard penalized maximum principle on R^d). There is no demand of compact support in the negative phase; boundedness suffices. Initial ordering in a.e. trace handles indicator. Interface residual has correct inequality; no need C¹ at moving sphere.

For each target x choose e=x/|x| if x≠0, arbitrary unit e at0, and center

    y=[max(L,|x|)+R+D] e,
    V=(x−y)/T.

Then |x−y|≤L+R+D and |V|≤s. At t=0, for every point w∈B_L, |w−y|≥R+D, so U(0,w)≤−2ε(1−e^(−λD))≤−ε=z_0(w). Outside B_L, U(0,w)≤δ/2<θ=z_0(w). Thus initial ordering holds globally; the positive bump lies outside B_L with extra margin. Compare for each such y,V separately to the **same** actual z. At common time T moving center is x; therefore

    z(T,x)≥βe^(−κT)φ_R(0)=βe^(−κT)>0

uniform x, since amplitude/time independent of y,V. This proves uniform u(T)≤θ−βe^(−κT), strictly subthreshold for each ε even if amplitude tends0 as ε→0.

If b>0 and strict bistable sign below θ, spatial constant ODE from this fixed value in (0,θ) decreases to0, hence uniform extinction. If b=0, g≡0 below θ by (B), so solution remains below θ and follows heat equation thereafter. At finite T, u(T)∈L¹ since u0 compact supported and f(u)≤C u on [0,1] by Lipschitz at0, yielding u(T)≤e^{CT}heat_T(u0). Then ||u(T+t)||∞≤(4πt)^−d/2||u(T)||1→0. In either case all c<C(a,b) extinguish. This gives liminf L_ext/log≥C(a,b).

## 5. Upper bound: inward two-phase radial barrier

Fix c>C(a,b). By (3.2) choose k>0, k²>|a−b|, with (k+b/k)/a<c. Choose α∈(0,a) sufficiently close to a so k²>|α−b|, put

    ρ=(b−α)/k,
    v0=k+ρ=k−(α−b)/k>0.

Then ρ<k, and k,ρ both solve ξ²−v0 ξ−(α−b)=0. This includes α<b where ρ positive, and no double root. Choose v>v0 sufficiently close so

    1/k + v/α < c,                                   (5.1)

possible as α↑a and v↓v0 expression tends (k+b/k)/a. All parameters fixed before ε→0. Choose fixed δ∈(0,1−θ) so f(θ+w)≥αw on [0,δ], by (A). Set L=cℓ, A(t)=εe^(αt)≤δ on [0,T], T=log(δ/ε)/α.

Define radial F(|x|)=∫_{S^(d−1)} exp(v ω·x) dσ(ω), normalized surface probability (two signs d1). Smooth, ΔF=v²F, F(0)=1, F'(r)>0 r>0 by sign symmetry, F'/F≤v, and log F(r)/r→v, F'/F→v by exponential tilt concentration: caps cosine>1−η have fixed positive mass, tilted probability cosine≤1−η≤e^(−vrη/2)/mass{cosine>1−η/2}.

Set B=v/[4(k−ρ)]>0, C0 sufficiently large B e^{C0}>2θ. Initial radius R0=L−(ℓ+C0)/k>0 small ε by (5.1). Define R(t)>0 by

    F(R(t))=F(R0)e^(−v²t) on [0,T].

Existence, uniqueness, C¹ follow since log F(R0)−v²T divided by ℓ tends v(c−1/k)−v²/α>0, and F increasing from1 to∞. In particular R(T)→∞. R'=−v²/(F'/F)≤−v. For small ε uniform F'(R)/F(R)≥v/2, (d−1)/R(t)≤v−v0 since R(t)≥R(T).

Inside r=|x|≤R(t) define

    U_in=θ+A(t)[1−F(r)/F(R(t))].

It lies in [θ,θ+δ], smooth at origin, boundary θ. Since reciprocal F(R(t)) evolves at rate v² and ΔF=v²F, (∂t−Δ)U_in=α(U_in−θ)≤f(U_in).

Outside r≥R(t) let q=r−R(t)≥0 and define

    Z(q)=B(e^{kq}−e^{ρq}),    U_out=θ−A(t)Z(q).

Z≥0, Z'>0 since k>ρ,k>0 (obvious if ρ≤0; otherwise k exp(kq)>ρ exp(ρq)). Z''=v0 Z'+(α−b)Z. On 0≤U_out≤θ, global bound (B) gives f(U_out)=−g(AZ)≥−b A Z. Direct outside derivatives give

    (∂t−Δ)U_out
      =−A[αZ−R'Z'−Z''−(d−1)Z'/r]
      =−A[bZ+(−R'−v0−(d−1)/r)Z']
      ≤−b A Z≤f(U_out).

Glue U_in and max(0,U_out); the glued U is continuous, nonnegative, bounded ≤θ+δ<1, uniformly compactly supported on [0,T] for each ε, since outer clipping radius≤R0+Z^−1(θ/ε). Moving inner interface at r=R(t) derivative jump outer minus inner is −A B(k−ρ)+A F'/F≥−A v/4+A v/2>0. At clipping outer endpoint derivative jumps from −A Z'<0 to0. Both give nonnegative spatial Laplacian surface measure, no singular time derivative because traces match continuously. Thus bounded weak subsolution, comparable to actual u. Same comparison as §4; alternatively positive-part energy on ball containing support.

At t=0, U≤θ+ε everywhere. For r≥L, q≥(ℓ+C0)/k, so
    ε Z(q)≥ B[e^{C0}−e^(ρ C0/k) ε^{1−ρ/k}]≥θ
for small ε since ρ<k even when positive. Thus U=0 outside B_L and initial ordering. Compare through T. At T, A(T)=δ and R(T)→∞, so for each fixed R, eventually on B_R, U(T,x)≥θ+δ/2 (F bounded on B_R while F(R(T))→∞). Choose R fixed sufficiently large by (C), then original u(T) dominates fixed-height propagating plateau. Autonomous comparison gives u→1 locally uniformly. Hence all c>C(a,b) propagate. Upper limit and ordering with lower §4 establish both exact limits.

## 6. Scope and significance

The phase transition at b=a/2 reflects switch from positive deficit bump traveling faster than its nominal KPP spreading speed but exponentially decaying, to a nondecaying bump traveling at near 2sqrt b; upper radial gluing produces exact dual scalar infimum. The lower proof explicitly separates positive bump and negative background, which removes an artificial derivative-continuity restriction and works also for b>a. The outer second root in the upper construction can be positive: strict k²>|α−b| avoids double root and guarantees v0>0, ρ<k, positive Z'. This is crucial rather than treating b>a heuristically. All signs and interface measures explicit.

For source cubic b=a, normalized coefficient 2 independent of θ, contrasting apparent θ-dependence of finite ε fits; no accusation of wrong numerical observations. Ignition b=0 exact source 1/sqrt a. For other b/a provides continuous exact family, not a first-discovery priority claim. All negative-phase global comparison and fixed-height propagation assumptions explicit. No unrestricted pushed negative phase or exact finite-ε sharp threshold equality, no stochastic or physical extrapolation. Independent reviewers must check especially translating negative exterior and normal derivative jump at all times, and upper positive-root pair when b>a.