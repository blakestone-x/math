# Peak boundary heat flux: exact sharp semidisk theorem and its higher-dimensional counterpart

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [formal-audit.md](formal-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 037939e5a0437d59031593515c14cc91926e20b5d96d479f6ef428eb86555be0. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

**Private candidate for independent mathematical and source/priority audit, 26 Dec 2026.** No claim of externally accepted resolution, physical construction, or first priority.

## Primary target

Zijian Wang, Jeremy G. Hoskins, Manas Rachh and Alex H. Barnett, *The peak heat flux conjecture for the first Dirichlet eigenmode of convex planar domains*, arXiv:2603.16452, https://arxiv.org/abs/2603.16452, https://arxiv.org/pdf/2603.16452. Conjecture 3, Eq. (3), PDF p.2 (zero-index p.1), states that over all bounded convex planar domains,
G(Ω)=||∂νu₁||_{L∞(∂Ω)}/λ₁
has maximum C*=1/[√π j_{1,1}|J₀(j_{1,1})|]≈0.3655840228073865, attained by the semidisk. Here u₁ is the positive L²-normalized first Dirichlet eigenfunction. Their Eq. (5), p.3, equivalent pointwise formulation uses a maximizing point at the origin with inward normal vertical. Their Theorem 2 establishes only a larger universal bound (approximately 1.08676); Theorem 4 proves first variation zero at the semidisk for arc perturbations. Their conclusion p.21 still lists existence of an extremizer as a future direction. Their Remark 1 specifies that the physical long-time flux interpretation assumes fixed first-mode amplitude; constant initial temperature is a different optimization functional.

We give a sharp global comparison, including rigidity, over the full source domain class. The argument also works in any dimension d≥2, with the scaling-correct quotient. The essential boundary normal derivative is defined using the trace from H² regularity; thus all bounded convex nonsmooth domains are included, not just C² domains.

## Theorem

Let Ω be any bounded nonempty open convex subset of Rᵈ, d≥2. Let λ=λ₁(Ω)>0 and u its nonnegative first Dirichlet eigenfunction with ||u||₂=1. Write ν=d/2, j=j_{ν,1} the first positive zero of J_ν, and S=|S^{d−1}|. Then
||∂ₙu||_{L∞(∂Ω)} / λ^{(d+2)/4}
≤ C_d := [2^(ν) Γ(ν+1)]^(−1) × [4d/S]^(1/2) / [j |J_{ν+1}(j)|].
Equality holds exactly for half-balls, up to dilation and rigid motion. For d=2 this is precisely the source C* since S=2π, ν=1, J₂(j)=−J₀(j).

In fact a local assertion underlies the theorem: if a domain is contained in a supporting halfspace at a boundary point where its positive Dirichlet eigenfunction has a first-order inward normal expansion, the same pointwise bound holds there. Convexity ensures such points are almost all boundary points and guarantees the halfspace geometry. This proof does not require monotonicity of eigenvalues under arbitrary domain variation.

## 1. Normalization and boundary regularity

Scale space by √λ and set U_normalized(y)=λ^(−d/4)u(y/√λ), so ||U_normalized||₂=1, eigenvalue is one, and its normal derivative is λ^(−(d+2)/4) times the old normal derivative. Henceforth λ=1, retaining notation u.

A bounded convex open set is Lipschitz. Standard convex-domain Dirichlet H² regularity for Δu∈L² gives u∈H²∩H¹₀ (Grisvard, *Elliptic Problems in Nonsmooth Domains*, 1985, Thm. 3.2.1.2, Miranda–Talenti estimate). The trace of ∇u is perpendicular to the tangent plane almost everywhere, because the trace of u is zero and its tangential derivatives vanish. The boundary is locally a Lipschitz graph, differentiable almost everywhere. We establish the precise first-order expansion needed below at almost every such point.

First u is bounded by the standard elliptic bootstrap or Dirichlet heat-kernel domination. Let M=||u||∞ and D=diamΩ. For any supporting plane with inward unit normal N at p∈∂Ω, put s=N·(x−p), so 0≤s≤D throughout Ω. The polynomial b(x)=M s(2D−s)/2 is nonnegative on ∂Ω and −Δb=M≥u=−Δu. Weak comparison gives 0≤u≤b≤MD s. For any interior x choose a nearest p∈∂Ω; the ball B(x,dist(x,∂Ω)) lies in Ω and is tangent at p, so every supporting plane at p is tangent to that ball, and s=dist(x,∂Ω). It follows that u(x)≤MD dist(x,∂Ω). Standard interior gradient estimate on a ball of radius half that distance then gives a uniform |∇u(x)| bound depending on Ω and M: in that ball u≤(3/2)MD dist(x,∂Ω), and −Δu=u is bounded. Consequently, convexity and integration on line segments yield a Lipschitz representative on closure, with Lipschitz zero extension U to Rᵈ (segments from interior to exterior cross the boundary).

At almost every differentiability point p of a Lipschitz boundary graph, choose local vertical direction e into the domain with N·e>0. By H² regularity and Fubini on vertical lines in the graph chart, for almost every base coordinate the first vertical derivative is H¹ along the local interior interval and its endpoint value agrees with the trace. Likewise the zero trace of u is its endpoint value. The fundamental theorem of calculus therefore gives
u(p+te)/t → ∂_e u(p) = a N·e,
with a=N·Tr(∇u)(p)≥0 by positivity of u.

For completeness, this one-direction limit implies the full blow-up at these points. Set U_r(z)=U(p+rz)/r. These functions are uniformly Lipschitz, vanish at zero, and every sequence r↓0 has a locally uniformly convergent subsequence. Boundary differentiability and convexity imply that each compact subset of {N·z>0} lies in (Ω−p)/r for all sufficiently small r, and the whole scaled domain is inside that halfspace. Indeed the local graph is its tangent linear function plus o(|z−p|); bounded z yields the stated eventual inclusion. Inside the halfspace ΔU_r=−r² U_r, so every limit V is harmonic there; it vanishes on and below the plane, and has at most linear growth globally. Odd reflection in the plane is harmonic on Rᵈ (zero boundary, classical reflection principle or weak integration) and has at most linear growth, hence is affine by interior derivative estimates. Thus V(z)=a' (N·z)₊. Evaluating at z=e fixes a'=a by the vertical trace limit. Every subsequence has the same limit, proving
U(p+rz)/r → a(N·z)₊
locally uniformly. In particular this holds uniformly for z on the unit sphere. No smoothness at exceptional corners is needed. The essential supremum in the theorem is controlled by these almost-everywhere boundary points.

## 2. Positive distribution for the zero extension

For any nonnegative smooth compactly supported ψ in Rᵈ, use ψ min(u/ε,1) as test in the weak equation inside Ω; it has zero boundary trace. With θ_ε=min(u/ε,1), the weak identity is
∫Ω θ_ε ∇u·∇ψ + ∫Ω ψ θ'_ε(u)|∇u|² = ∫Ω u ψ θ_ε.
The second term is nonnegative. Since u>0 in the connected interior, dominated convergence in the other terms as ε↓0 gives
∫Rᵈ ∇U·∇ψ ≤ ∫Rᵈ U ψ.
Equivalently (Δ+1)U≥0 in distributions on all of Rᵈ. This inequality extends to compactly supported nonnegative Lipschitz tests by nonnegative mollification and H¹/L² convergence. The sign is important: the outward derivative is nonpositive, so the boundary contribution in the zero extension is positive.

## 3. First spherical mode and exact Bessel comparison

At a boundary point as in Section 1 rotate and translate to p=0 and N=e_d. Then Ω⊂H={x_d>0}. Define
m(r)=∫_{S^{d−1}∩H} U(rω) ω_d dσ(ω), r>0,
B=∫_{S^{d−1}∩H} ω_d² dσ=S/(2d).
The uniform blow-up gives m(r)/r→a B as r↓0. Moreover m is Lipschitz.

For any nonnegative η∈C_c^∞((0,∞)), use the nonnegative Lipschitz test ψ(x)=η(|x|)(x_d/|x|)₊ in Section 2. Its support stays away from zero. On H the angular mode ω_d has spherical Laplacian −(d−1)ω_d. Since U is zero on the equator and has zero Sobolev trace there, angular integration by parts on the hemisphere yields
∫₀^∞ [−m'(r)η'(r)+(1−(d−1)/r²)m(r)η(r)]r^{d−1} dr ≥0.
Thus in distributions on (0,∞),
(r^{d−1}m')' + r^{d−1}(1−(d−1)/r²)m ≥0.
This may equivalently be obtained by integration of U against Δψ away from the plane; the weak formulation above avoids any need to assign a classical angular boundary derivative.

Let f(r)=r^{−(d−2)/2}J_{d/2}(r). It solves the homogeneous radial equation, has f(r)>0 on (0,j), and
f(r)/r→b:=1/[2^ν Γ(ν+1)]>0.
On (0,j) the Wronskian W(r)=r^{d−1}[f m'−f' m] satisfies W'≥0 distributionally: multiply the displayed differential inequality by the positive smooth f and subtract m times the homogeneous equation. Consequently W has a nondecreasing representative. Also
(m/f)'=W/(r^{d−1}f²)
almost everywhere, with m/f locally absolutely continuous. Since m/f→aB/b is finite at zero, W≥0 there and throughout (0,j). Indeed if W were strictly negative at a point in its monotone representative, it would be bounded above by a negative constant on an initial interval, and integrating (m/f)'≤−c r^(−d−1) would force m/f→+∞ at zero, a contradiction. Thus m/f is nondecreasing and
**m(r) ≥ (aB/b) f(r) for every 0<r<j.**

This is the key sharp estimate. It uses a single angular projection and the positive extension distribution, rather than a pointwise comparison of eigenfunctions on different domains.

## 4. Radial energy, sharp constant, and equality

Cauchy–Schwarz in the hemisphere gives
∫_{S+} U(rω)² dσ ≥ m(r)²/B.
Since ||U||₂=1, integrate on the first radial interval:
1 = ∫₀^∞ r^{d−1}∫_{S+} U(rω)²dσ dr
≥ (a² B/b²) ∫₀^j r^{d−1}f(r)² dr
= (a² B/b²) ∫₀^j r J_ν(r)² dr
= (a² B/b²)(j²/2)J_{ν+1}(j)².
The last classical Bessel identity follows by differentiating r²[J_ν²−J_{ν−1}J_{ν+1}]/2 and using J_ν(j)=0, J_{ν−1}(j)=−J_{ν+1}(j); the lower endpoint is zero by the regular series. Therefore a≤b√(2/B)/(j|J_{ν+1}(j)|)=C_d, yielding the theorem after scaling.

On the half-ball {x_d>0, |x|<j}, the eigenfunction proportional to f(r)ω_d is regular at the origin, strictly positive in the interior, vanishes on its entire boundary and solves −Δu=u. Thus its eigenvalue is the first and it realizes equality at the center of the flat face: its slope is its normalization constant times b, and the radial/angular integrals just computed make that slope exactly C_d. The theorem proves no point can exceed it, so this face center realizes the essential boundary supremum (the normal derivative is continuous on a neighborhood of the face center). This also independently verifies the source's asserted maximizing point without any need for a separate curved-face maximum computation.

For rigidity if G takes its sharp value, choose good boundary points p_k (as in Section 1) with inward derivatives a_k→C_d. In a bounded convex domain we may pass to p_k→p∗ and inward normals N_k→N∗. The limiting plane still supports Ω, since each N_k·(x−p_k)≥0 for all x∈Ω. Choose orthogonal frames R_k with R_k e_d=N_k and pass to a convergent subsequence R_k→R∗. The Lipschitz U is continuous, so the corresponding m_k(r) converge to the angular projection about p∗ with frame R∗ for each r. Taking limits in the pointwise Bessel lower bound gives m∗(r)≥(C_dB/b) f(r). The norm calculation then has equality throughout: no mass at r>j, and for almost every r<j, equality both in the radial lower bound and the angular Cauchy–Schwarz. Hence U(p∗+R∗rω)=(C_d/b) f(r)ω_d on the hemisphere r<j and zero outside, as an a.e. identity; continuity upgrades it everywhere. Since U is strictly positive precisely inside Ω, Ω is that half-ball. This argument works even when the essential supremum is not known beforehand to be attained at a classical differentiability point.

## 5. Prior and scope

Primary source exact all convex domain Conjecture3 directly checked. The source already gives the conjectured half-disk constant and conjectured attaining shape, proves a nonsharp universal bound and restricted first variation, and supplies numerical optimization. Those are explicitly credited. This argument establishes the missing global inequality, existence and uniqueness in the shape class, not a claim of discovering the conjectured constant independently. Classical zero-extension positivity, angular projection, Bessel differential equations and Miranda–Talenti regularity are established techniques.

Live public repo exact 2603.16452 code search returned no match before work. Conventional primary searches for the exact paper ID, named source, peak heat flux semidisk proof/counterexample and indexed aiXiv returned the original source and recent MathDB entry still listing sharp maximum open; no directly matching proof found. Direct specialized aiXiv catalog access has been unavailable via ordinary HTTP in this lane (403 earlier; no bypass). Priority remains provisional; a fresh direct prior audit, especially current Dec2026 archives and independent author follow-up, is needed before any novelty statement.

The all-dimensional scaling bound is a coherent extension of the same proof, not an independent source named problem. This result is a mathematical first-mode boundary-flux estimate under ideal Dirichlet conduction. No claim is made about full transient heat content, constant-initial-temperature peak-flux optimization, convective Robin cooling, material realization, commercial performance or fabricated hardware.
