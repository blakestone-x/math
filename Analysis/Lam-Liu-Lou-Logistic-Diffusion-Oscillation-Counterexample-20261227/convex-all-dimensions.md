# Full dimension and convex-domain counterexample to the logistic steady-state oscillation conjecture

Internally audited companion to Lam-Liu-Lou-Logistic-Diffusion-SteadyState-Oscillation-Conjecture-Full-Disproof-AllDimensionsGE2-Smooth-PositiveResources-VanishingNeck-Chambers-Review-20261227.md (15065B). This strengthens the prior manuscript within the same source question and replaces the thin-neck argument by an explicit convex smooth family and flux estimate. Two independent mathematical/source audits passed ([A](convex-audit-a.md), [B](convex-audit-b.md)); priority provisional. No additional conjecture count.

Source King-Yeung Lam, Shuang Liu, Yuan Lou, *Selected Topics on Reaction-Diffusion-Advection Models from Spatial Ecology*, Mathematics in Applied Sciences and Engineering 1(2) (2020), 150–180, arXiv:2004.07978v2 https://arxiv.org/pdf/2004.07978, §2.1 Eq.(2), paragraph before §2.2 printed p4/published p153. It explicitly conjectures that the oscillation (maximum minus minimum) of the unique positive Neumann stationary solution decreases with diffusion for smooth bounded domains and positive C² resources. Source prior He–Ni, Calc. Var. PDE55 (2016),25, already gives failure of minimum-only monotonicity, and Li–Lou, DCDS B24 (2019),4445–4455 DOI10.3934/dcdsb.2019126, proves restricted maximum monotonicity. Neither is claimed new; the source's separate maximum-only monotonicity question remains untouched. Current exact source-ID and broad live repo searches negative other than unrelated models; focused contemporary conventional and indexed archive searches no matching oscillation disproof, provisional.

**Theorem.** For every N≥1 there exist a bounded convex C∞ domain Ω⊂R^N, C∞ strictly positive resource m on its closure, and 0<d_1<d_2, for which the unique positive stationary solution of

 d Δθ+θ(m−θ)=0,   ∂νθ=0,

has osc θ_(d_2)>osc θ_(d_1). When N=1 the domain is an ordinary interval; for N≥2 it is a smooth convex elongated cylinder with two rounded caps. No degeneration is part of the final example. In particular the source conjecture is false in every dimension, even under convexity.

## 1. Explicit fixed smooth convex cap with a prescribed profile

Write x∈R for axial coordinate, y∈R^(N−1) for transverse coordinate. If N=1 take the transverse space to be the single point with measure 1. Denote B={|y|<1} in that space and A=|B|.

For t>0 let

 ψ(t)=int_0^t (t−s) exp(−1/s) ds,

and ψ(t)=0 for t≤0. It is C∞, convex, strictly increasing for t>0 and unbounded. For small h∈(0,1/4), define φ_h(x)=ψ(1−2x/h)/ψ(1). Then φ_h is C∞ convex, vanishes on x≥h/2, is 1 at x=0 with derivative<0 there, and exceeds 1 for x<0. Let

 D={ (x,y): φ_h(x)+|y|²<1 }.

This is a smooth convex half-infinite cylinder, with fixed rounded cap in 0<x<h/2 and straight cylindrical part x≥h/2. Smoothness follows from nonzero y-gradient away from axis, and φ_h'(0)<0 at x=0,y=0. For N=1 it is (0,∞).

As in previous manuscript set V_h=(1−h)²/2 on (-∞,h], V_h=(1−x)²/2 on (h,1], V_h=0 on [1,∞), mollify by a smooth nonnegative even unit-mass kernel of support [−h/4,h/4] to obtain v_h. Then v_h≥0, v_h''≤1 (distributional derivative before smoothing 1_{(h,1)}−(1−h)δ_h), v_h constant on x≤3h/4, zero on x≥1+h/4, and uniformly |v_h'|≤1, v_h≤1/2. Denote v=v_h(x), ℓ=1+h, P=D∩{x<ℓ}. On the curved cap v is constant; on the cylindrical side ∂νv=0 because v depends only on x. On the artificial cross-section x=ℓ v is identically zero in a collar. Hence ∂νv=0 on every smooth face of P, including its planar end. P is a bounded Lipschitz region sufficient for integration by parts.

As h→0 its transverse sections are precisely B except in a cap of length h/2, and the mollified functions converge pointwise a.e. on (0,1) to (1−x)²/2 with derivative −(1−x). Dominated convergence yields

 int_P v → A/6,    int_P |∇v|² → A/3.

Fix h small so int_P v <(3/4) int_P|∇v|². For sufficiently small epsilon>0 put

 u=1+epsilon v,    d_1=3/(4epsilon),
 m_0=u−d_1 Δu/u.

Then m_0≥1/4, u≥1, m_0=u=1 for x≥ℓ, smooth, ∂νu=0 on D. At d_1 the stationary equation holds exactly. On P use integration by parts and boundary derivatives zero to get

 I:=int_P(m_0−1)
   =epsilon [int_P v−(3/4) int_P |∇v|²/(1+epsilon v)²] <0,

for epsilon sufficiently small. Fix these parameters. The geometry and m_0 are fixed henceforth. Choose M>max(1,sup_D m_0).

## 2. Cap-flux obstruction at a sufficiently large but finite diffusion

We show that for all sufficiently large d there is NO smooth bounded positive solution of the half-cylinder logistic equation on D with Neumann boundary and resource m_0 satisfying 1≤z≤M. In other words every possible half-cylinder limit in the broader bounds 1/4≤z≤M must dip below 1 somewhere. No general half-cylinder existence or uniqueness theorem is invoked.

Suppose z solves the equation and 1≤z≤M. For x≥ℓ define its transverse mean

 b(x)=A^-1 int_B z(x,y) dy.

Neumann side condition, integration of the equation and m_0=1 give

 d b''(x)=A^-1 int_B z(x,y)(z(x,y)−1)dy ≥ b(x)−1 ≥0.       (1)

For N=1 this is the same ODE with b=z. Since b is bounded convex on the halfline, b'≤0, b'(x)→0, and b has a limit at infinity. That limit must be 1: if >1, (1) gives a fixed positive lower curvature and contradicts boundedness. Multiply (1) by b'≤0 and integrate from ℓ to R, then R→∞. This gives

 b(ℓ)−1 ≤ sqrt(d)|b'(ℓ)|.                                      (2)

Indeed d(b'(R)^2−b'(ℓ)^2)/2 ≤ ((b(R)−1)^2−(b(ℓ)−1)^2)/2, and both terms at R tend zero. Flux through the fixed patch P gives

 d A b'(ℓ)=int_P z(z−m_0),                                      (3)

because every other boundary face of P has homogeneous Neumann data. Thus |b'(ℓ)|≤C/d with C independent of d and of z by boundedness 1≤z≤M, while the sign b'(ℓ)≤0 forces int_P z(m_0−z)≥0.

Now suppose contrary to the claim there is an unbounded sequence d_j→∞ with respective solutions z_j≥1 on D and z_j≤M. Equation (2)–(3) gives b_j(ℓ)→1. On every fixed compact neighborhood in closure D, the functions z_j satisfy fixed smooth Neumann boundary geometry and Δz_j=d_j^-1 z_j(z_j−m_0) uniformly bounded (indeed tending uniformly zero). Standard local interior and smooth-boundary W^(2,p) Neumann estimates for p>N, with uniform L^p bound and fixed cutoffs, give local C^1 precompactness (for instance in C^(1,α) at smaller α). A diagonal subsequence converges locally uniformly in closure D to a harmonic z∞, with z∞≥1. On the transverse section at x=ℓ, its mean is 1 by uniform convergence on that compact section, including its smooth-boundary side. Since z∞≥1, its value is 1 at all points of the section; in particular an interior point of connected D. Strong harmonic minimum principle forces z∞≡1 on D. Therefore int_P z_j(m_0−z_j)→I<0 by bounded convergence, contradicting nonnegative sign from (3). This proves the claim uniformly over all half-cylinder candidates in [1,M].

Choose a fixed d_2>d_1 sufficiently large that the claim holds. We never subsequently send d_2 to infinity in the bounded-domain construction.

## 3. The explicit finite convex domains and resource

For L>2ℓ let

 Ω_L={ (x,y): φ_h(x)+φ_h(L−x)+|y|²<1 }.

The defining function is convex C∞, so Ω_L is open, convex and connected. It has exactly two copies of the above fixed rounded cap at x=0 and x=L, and a straight unit-radius cylinder between x=h/2 and x=L−h/2. It is bounded. On the boundary away from the axis gradient in y is nonzero, and at the two axis endpoints the axial gradient is respectively φ_h'(0) and −φ_h'(0), nonzero. Thus the entire boundary is C∞. When N=1, Ω_L=(0,L).

Take L_j=2j+1 for large integers j>ℓ. On Ω_(L_j) set m_j(x,y)=m_0(x) on x≤ℓ, extend identically 1 up to x=j, then use a C∞ increasing axial transition from 1 to M on [j,j+1], identically flat at both ends, and set m_j=M for x≥j+1. Thus 1/4≤m_j≤M, smooth on closure.

The function w=1+epsilon v(x) is an exact positive smooth subsolution at d_1: it solves equation with m_0 on x≤ℓ and equals 1 elsewhere where m_j≥1. Its normal derivative vanishes on both caps (constant there) and cylindrical sides. Positive subsolution comparison, already proved by the ratio identity in the parent, and constant supersolution M yield for every j

 1≤θ_(d_1,j)≤M,    osc θ_(d_1,j)≤M−1.                         (4)

Existence and uniqueness of these positive bounded-domain logistic states follow from positive constant sub-/supersolutions and the ratio proof: if u,w solve the same d,m problem, d div(w²∇(u/w))=(u/w)(u/w−1)w³, with zero normal derivative of the ratio. Multiplying by (u/w−1)_+ proves comparison; identical sign for subsolution on left yields its comparison too.

## 4. At the fixed d_2, left and right caps enforce increased oscillation

Set z_j=θ_(d_2,j), so 1/4≤z_j≤M. At the left cap and every fixed finite axial length the domains Ω_(L_j) coincide exactly with D for j sufficiently large and resource equals m_0 there. Local smooth-boundary elliptic estimates as above yield a subsequence converging locally uniformly (and locally in C^1) to a solution z_L on D, with Neumann condition, resource m_0, and 1/4≤z_L≤M. The fixed choice of d_2 in §2 implies there exists an interior point x_*∈D with z_L(x_*)<1. The property is interior because if z_L were ≥1 in interior it would be ≥1 on closure by continuity. Set gap δ=1−z_L(x_*)>0.

At the right cap translate/refelect the axial coordinate by x↦L_j−x. Every fixed finite axial length again coincides exactly with D, but now the local resource is identically M. Taking a further subsequence, the reflected solutions converge locally uniformly to a positive Neumann solution z_R on D with constant resource M and bounds 1/4≤z_R≤M. We prove z_R≡M without any uniqueness assertion for general unbounded half-cylinder equations.

On the straight cylinder x≥ℓ, its transverse mean b_R satisfies

 d_2 b_R''=A^-1 int_B z_R(z_R−M)≤0.

A bounded concave function on a halfline is nondecreasing, so b_R'≥0. On the other hand flux across P as in (3) gives

 d_2 A b_R'(ℓ)=int_P z_R(z_R−M)≤0.

Both signs force b_R'(ℓ)=0 and the integral zero. Since z_R≥1/4 and ≤M, it follows z_R=M on P by continuity. Concavity then gives b_R'(x)≤b_R'(ℓ)=0 for x≥ℓ while nonnegativity still holds; hence b_R≡M there. The bound z_R≤M forces z_R=M on every transverse section. Thus z_R≡M on D. This handles N=1 identically.

At the fixed interior point x_* on the left, z_j(x_*)→1−δ. At any fixed interior point of the reflected right cap, the original translated evaluations converge to M. For all sufficiently large j in the common subsequence, minimum of z_j≤1−3δ/4 and maximum≥M−δ/4, giving

 osc θ_(d_2,j) ≥ M−1+δ/2 > M−1 ≥ osc θ_(d_1,j).

Choose one finite such j. This is a single fixed smooth convex domain Ω_(L_j) and strictly positive smooth resource m_j, with two finite diffusion parameters. No weakly coupled topology, singular cross section, vanishing lower resource, negative growth or variable diffusion is needed.

## 5. Scope

This fully refutes the exact source conjecture in every dimension, including the one-dimensional interval case and convex smooth domains, strictly strengthening the earlier smooth-neck proof. Both proofs and prior source remain separately preserved. The new mechanism is the half-cylinder transverse convex/concave flux inequality, uniform large-d obstruction and two-cap compactness, not a claim of new elliptic theory. No prescribed-domain-for-all-domains counterexample claim; the constructed long domain depends on m and chosen d_2. No assertion on whether maximum alone is monotone or on experimental ecology. Independent audit should focus on Neumann flux signs, the large-d uniform exclusion, smooth convex cap construction, and two local limits. No public edits.