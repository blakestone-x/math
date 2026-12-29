---
title: "Smooth positive tensor certificates for planar convex order and ellipsoids"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "We adapt Tian's recent polytopal tensor criterion to smooth convex domains with positive interior and boundary densities. A uniform Jensen gap is equivalent to the existence of a smooth positive tensor vanishing at the boundary with exact double divergence and flux, comparable to distance times the identity. A quantitative planar hinge argument, including control of the interior dip in roof approximation, shows that all planar centroid-matched convex domains have the required gap. Consequently every smoothly bounded such planar domain admits the tensor requested by Denis Serre. All ellipsoids, in every dimension and at any eccentricity, also admit it. We give a further explicit radial formula and exact radial positivity criterion."
---

# Source problem and contribution

Denis Serre's August 2023 answer to MathOverflow 447678 [1] asks for a symmetric, positive definite interior tensor, continuous and zero on the boundary of a planar convex domain satisfying

$$
\operatorname{div}\operatorname{Div} A=-1/V,\quad (\operatorname{Div} A)\cdot\nu=-1/S .
$$

Here V and S are area and perimeter. The volume and surface centroids must agree. We prove that they are sufficient for every bounded convex planar domain with smooth boundary; indeed A is smooth on a neighborhood of its closure and vanishes linearly in a uniformly elliptic sense. The argument also applies to every ellipsoid in every dimension d≥2.

This result relies centrally on Chenxiao Tian's December 2026 Theorem 1.2 [2], which establishes the uniform-gap criterion for polytopes and develops the collar peel, finite-site interpolation, positive boundary allocations and segment kernels. These methods are explicitly adapted, not claimed as ours. Our smooth-domain extension establishes smoothness through the curved boundary. For the planar input we build on Nazarov's known centroid-matched convex Jensen inequality and projection single-crossing argument [1,3], obtaining a uniform gap by a quantitative hinge and roof proof. Schubr's known ellipsoid convex-order theorem and Gamma martingale coupling [4] supply the ellipsoid input. The final smooth-tensor conclusion is distinct from those scalar inequalities. Bołbotowski–Bouchitté [5] give a related weak positive Hessian-stress measure representation; we do not claim novelty for the weak measure construction. Prior-art searches found these close precursors, but not a matching full smooth planar strong tensor theorem. Priority remains provisional.

In the following, n or ν_normal denotes the outward unit normal; ν without qualification denotes the boundary probability measure. Div is the row-wise tensor divergence. A:B is the Frobenius matrix pairing, and inequalities of symmetric matrices are quadratic-form inequalities.

# Theorem 1. Smooth-domain uniform-gap criterion (weighted, any d≥2)

Let Ω⊂R^d bounded convex open with nonempty interior and C∞ boundary. Let μ=m dx, ν=ρ dσ be probabilities, where m smooth strictly positive on neighborhood closure, ρ smooth strictly positive on boundary. Let b=bar μ. Define for convex continuous f on closure
 L(f)=ν f−μ f, J0(f)=μ f−f(b).
The following conditions are equivalent.

**(A)** There exists ε>0 with L(f)≥ε J0(f) for every continuous convex f.

**(B)** There is smooth symmetric tensor A on Ω, positive definite at every interior point, integrable, satisfying ∫Ω A:D²f=L(f) for every f smooth on neighborhood closure.

**(C)** There is such A smooth up to closed boundary (indeed extendible to smooth field on neighborhood), A|∂=0, div Div A=−m in Ω, Div A·ν_normal=−ρ on boundary, and the quantitative bound

$$
c\,\operatorname{dist}(x,\partial\Omega) I\le A(x)\le C\,\operatorname{dist}(x,\partial\Omega) I
$$

for fixed 0<c<C.
Necessary balance of barycenters is forced by (A)/(B). This is smooth-domain adaptation of Tian [2], Theorem 1.2, exact analytic source attribution, not claim his original theorem. Detailed proof below clarifies all modifications.

# 1. Normalization, compactness and necessity

Every condition forces equal barycenters by affine tests both signs. Then subtract supporting affine plane of f at b, so normalized f≥0 and f(b)=0, preserving L,J0 and J(f)=νf−f(b). J=L+J0, so (A) equivalent L≥γJ for some 0<γ<1. For normalized f, radial integration about b and f(b+r(z−b))≤r f(z) give μ f≤C J, and for Ω_a=b+a(Ω−b), μ mass of f outside Ω_a≤C(1−a)J, using m bounded, support h_b bounded, ρ positive lower bound. Also sup and Lipschitz norm of f on any fixed compact interior subset are bounded by C_K J: choose enlarged convex compact interior region, apply Jensen mean on balls contained in Ω (radius lower bounded) using μ lower density, then bound secant slopes by interior depth. These arguments apply arbitrary continuous convex f; smooth approximations can use finite max affine minorants on compact then convolution (global finite max convex), obtaining uniform approximation on closure. Subtract support at b if needed.

Assume (B), if no uniform gap, take smooth normalized convex f_j with J(f_j)=1, L(f_j)→0 (uniform approximation and renormalization preserves this). Then μ f_j→1. Local interior equi-Lipschitz bounds yield locally uniform subsequential convex limit f≥0,f(b)=0. On every compact interior ball, A≥c_ball I gives ∫ trace D² f_j≤L(f_j)/c_ball→0 because Hessians PSD. All Hessian entries dominated by trace, so D²f=0 distributionally on connected Ω. Thus f affine; minimum0 at interior b ⇒ f≡0. Radial collar bound then μ f_j→0 (first fix a close1, pass limit inside Ω_a, then a→1), contradiction. Thus (B)⇒(A). (C)⇒(B) integration by parts. Remains (A)⇒(C).

# 2. Thin collar transport (Tian, adapted to smooth boundary)

Let r(x)=dist(x,∂Ω), D=diam Ω. It is concave because distance to boundary for convex Ω is inf of distances to supporting hyperplanes (or interpolate contained balls). Choose center ball B⊂⊂Ω and smooth probability ψ compact supported there, positive on open ball, covariance PD. Choose smooth 0≤χ≤1 equal1 on r≤η/2, zero on r≥η, η small; smooth distance in collar from C∞ boundary. For x with χm dx mass, sample p independently with density ψ, represent x=p+u(z−p), z∈∂Ω, 0<u<1. Polar Jacobian dx=h_p(z)u^(d−1)du dσ, h_p=(z−p)·n(z)>0. Send x to p or z with probabilities 1−u,u. Joint density w(p,z,u)=ψ(p) h_p(z) u^(d−1) χ(x)m(x) against dp dσ du. Denote interior target τ with density ∫(1−u)w dσdu in p; boundary target ν1 with density ∫u w dPDu in z. Both smooth, τ compact interior support. It preserves conditional mean x. Concavity r(x)≥(1−u)r(p), so on support of w, 1−u≤η/c_B with c_B=min_B r>0. Since weights bounded and ρ lower bound positive, ν1≤Cη ν, τ total mass≤Cη. On normalized f, 0≤(τ+ν1−χμ)f≤Cη J(f) by convexity and compact interior bound on f|B. Choose η small relative γ. Residual λ=(1−χ)μ+τ and β=ν−ν1 are positive finite measures of equal mass M and same first moments; λ smooth density l compactly supported inside Ω, β smooth strictly positive boundary density, and (β−λ)f≥(γ/2)J(f).

# 3. Finite interior simplex interpolation and smooth positive boundary allocations (Tian method)

Cover supp l by finitely many small simplices of diameter ξ in fixed compact interior enlargement, take smooth partition of unity subordinate to their interiors near supp l. Multiply each partition function by corresponding affine barycentric coordinate; aggregate sites v_i. Obtain smooth nonnegative p_i on neighborhood supp l, ∑p_i=1, ∑p_i v_i=x; l p_i extend smoothly by zero outside. Let m_i=∫ l p_i dx, discard zeros. α=Σ_i m_i δ_(v_i) equal mass and mean to λ, and Jensen plus local Lipschitz bound gives 0≤(α−λ)f≤C ξ J(f). Choose ξ small, so β−α≥γ/4 J in convex tests.

Existence of measurable allocations q_i≥0, ∑q_i=1, ∫q_i(1,z)dβ=m_i(1,v_i): moment vectors form compact convex set by weak-star in L∞ finite product; for test affine forms a_i the support function equals ∫max_i a_i(z)dβ (pointwise maximize over simplex), while target moment evaluation Σm_i a_i(v_i)≤∫max_i a_i dα≤∫max_i a_i dβ by convex order. Separation gives membership. To make q_i positive, move sites v_i'=(v_i−δ b_β)/(1−δ) away from b_β=(∫z dβ)/M, same weighted first moment, still compact interior for δ small; cost increase ≤Cδ J by Lipschitz. Uniform gap permits α'≤cxβ. Solve allocations q_i' at shifted sites and set q_i=(1−δ)q_i'+δ m_i/M, restoring original moments and giving positive uniform lower bound per i.

Make q_i smooth on closed C∞ boundary using chart mollification and partition of unity (or heat smoothing on compact smooth ∂Ω preserving constants and positivity). Approximate in L1(β), preserve pointwise sum1, and same lower bounds. To restore exact moments after smoothing, let u(z)=(1,z), G0=∫u u^T dβ (PD since boundary spans affinely, density positive on all open patches); residual e_i=m_i u(v_i)−∫u ~q_i dβ; sum e_i=0 and e_i arbitrarily small. Add correction e_i^T G0^{-1}u(z) to ~q_i; then moments exact, sum still1 and positivity retained by sufficiently small uniform correction. Denote k_i(z)=q_i(z)β_density(z)/m_i smooth positive. Coupling dπ(x,z)=Σ l(x)p_i(x) k_i(z) dx dσ(z) has marginals λ,β and E[z|x]=x. This is purely finite moment separation; no general Strassen theorem required.

# 4. Stress densities, smoothness globally up to boundary, and linear ellipticity

For fixed interior p, output x=p+r(z−p), z endpoint, 0<r<1. Define first matrix density:
 

$$
A_1(x)=\int_B \frac{(z-p)\otimes(z-p)}{h_p(z)r^{d-1}}
[\int_0^1 w(p,z,u)G(u,r)du]dp .
$$

Here G(u,r)=min(u,r)(1−max(u,r)).
Second:


$$
A_2(x)=\int_{K'} \frac{(z-p)\otimes(z-p)}{h_p(z)r^{d-1}}
(1-r)\sum_i l(p)p_i(p)k_i(z)dp .
$$


 where K' compact interior containing support l. A_i PSD. Definitions and integration use radial Jacobian. First pairs with D²f to give τ+ν1−χμ by Green chord interpolation, second gives β−λ by Taylor remainder and mean-preserving π. Hence A=A1+A2 has ∫A:D²f=L(f).

Smoothness stronger than polytopal prior: for p in compact interior support, R(p,ω) radial exit length smooth jointly in p and unit direction (transverse supporting tangent, h_p≥δ>0; implicit function theorem) with all derivatives bounded. Put w_vec=x−p, ω=w_vec/|w_vec|, z=p+Rω, r=|w_vec|/R. Amplitudes smooth in p,z,r, including r=1 by explicit


$$
\int wG=(1-r)\int_0^r uw\,du+r\int_r^1(1-u)w\,du .
$$

Extend smoothly r>1 within neighborhood. The w in this integral is joint density, not displacement variable. All p derivatives at fixed w_vec of integrands bounded O_j(|w_vec|^(1−d)) near zero, because r powers have derivatives of same singular order (r derivatives in p O(|w_vec|)), all other factors smooth bounded with compact p support; no angular derivative under fixed displacement. Change integration to w_vec=x−p so x derivatives are p derivatives at fixed w_vec. Integrable domination and bounded supports yield A smooth on neighborhood closure by differentiation under integral. At boundary r=1 each term zero, hence A|∂=0. This is the substantive smooth-boundary adaptation; no polytopal vertex issue.

Lower bound from A1 (Tian's argument): for every p∈B,z, take u with 1−u∈[η/(8D),η/(4D)], η small. Then x_in=p+u(z−p) has distance to boundary≤|x_in−z|≤η/4, χ=1, m positive lower, u bounded away0, h_p bounded below. Green G(u,r)≥min(u,1−u) r(1−r). Therefore ∫ wG≥c_η ψ(p)h_p(z)r(1−r). Substitute into A1, obtain
 A1(x)≥c∫ ψ(p) r^(−d)(1−r)(x−p)^(⊗2)dp≥c' r_dist(x) Covψ,
since r≤1, 1−r≥r_dist(x)/D, and ∫ψ(x−p)²=Covψ+(x−E p)². Thus A≥c dist I. Smoothness plus zero boundary gives upper bound C dist I (take closest boundary point, mean-value estimate of A along segment inside convex closure). Both uniform. Finally integrate by parts twice, A=0 boundary yields interior divdiv−m and flux−ρ exactly by arbitrary smooth tests, as in radial theorem. Thus (A)⇒(C). QED.

# Theorem 2. Every planar centroid-matched convex body has uniform Jensen gap

Let K⊂R² compact convex with interior, μ=normalized area, ν=normalized arclength, equal barycenters b. Then there exists ε_K>0 such that for every continuous convex f,


$$
(\nu-\mu)f\ge\epsilon_K(\mu f-f(b)).
$$

This quantitatively strengthens Nazarov's known Jensen inequality, using his primary geometric single-crossing result and roof representation (fully credited); not claiming first proof of Jensen inequality. It is new sufficient input to Theorem 1.

# 1. Uniform gap on hinges from Nazarov single-crossing

For unit direction e define support interval [l(e),u(e)] and projected CDF difference D_e(s)=ν{e·x≤s}−μ{e·x≤s}. Nazarov [1,3] proves there is t0 such that D≥0 below t0 and D≤0 above t0, strictly positive near left endpoint, strictly negative near right in the interior (endpoint atoms possible when K has flat support faces; choose ≤ vs < no difference for integrals). Equal means gives ∫_l^u D(s)ds=0. Therefore every proper hinge f_(e,t)(x)=(e·x−t)_+, l<t<u, has L(f)>0: its gap equals gap for counterhinge (t−e·x)_+ because difference affine, and latter gap ∫_l^t D positive (if t≤t0 by left positivity, else negative tail using zero integral and right negativity). J0(f)>0 for proper hinge by strict Jensen for this hinge at interior mean (volume on both sides ensures positive difference; can use explicit E positives and negatives).

Need inf ratio L/J0 positive uniformly over t,e. Let r0>0 with ball(b,r0)⊂K. For t near upper support, δ=u−t≤r0/2, f(b)=0, and radial integration from b implies positive f(x) only for radial r≥1−δ/r0, while f(b+r(y−b))≤r f(y). Thus μ f≤C δ ν f uniformly e,δ using support heights bounded. For small δ, L/J0=(νf−μf)/μf≥1 (μf>0 proper cut). Near lower endpoint use opposite hinge (L,J0 invariant under affine shift). Else proper cut parameters belong compact set with δ to both endpoints bounded below; L,J0 continuous in e,t and strictly positive, so ratio minimum ε>0. Hinges outside support affine or zero, both functionals0. Thus uniform gap for every hinge, and by linearity for affine plus finite positive sums of hinges.

# 2. Extend hinge gap to arbitrary convex f: roof approximation AND center dip correction

One may first reduce to f globally convex Lipschitz (finite max affine) by uniform approximation of continuous convex f on K via affine minorants (closed epigraph separation + finite compact subcover). At the end pass uniform limits in linear functionals. Choose outer convex polygons P_n⊃K Hausdorff converging (support halfplanes along dense normals); subdivide edges into boundary sample points of max spacing→0, including corners. On P_n define convex roof F_n(x)=min Σ α_i f(v_i) over convex representations x=Σα_i v_i by sample points. Thus F_n convex polyhedral, ≥f everywhere in P_n by Jensen. Boundary values ≤linear interpolation between adjacent samples, and ≥f, hence uniform difference→0 on ∂P_n by Lipschitz/global continuity on common compact. On ∂K same uniform difference: ray from interior b through y∈∂K meets ∂P_n at z_n=b+(y−b)/r_n where r_n→1 uniformly because B(b,r0)⊂K and P_n⊂K+δB⊂b+(1+δ/r0)(K−b). Then by convexity 
 F_n(y)≤(1−r_n)F_n(b)+r_n F_n(z_n)=f(y)+o(1)
uniformly, since F_n(b) bounded by max sample f and z_n→y; F_n≥f. Therefore ν(F_n−f)→0 when restricted to K.

Each roof F_n is affine plus finite sum of positive hinges on its polygon, as in Nazarov's MO argument. Precise proof: lower hull graph of finite boundary sample values projects to a polyhedral subdivision with all vertices among boundary samples (no interior sample), triangulate each face using boundary vertices, thus each internal edge is a full polygon chord (endpoints on boundary, no other extent within polygon). Across each interior edge, gradients of F_n jump by nonnegative multiple of chord normal in crossing direction due convexity. Add a hinge across each internal chord with exactly that positive gradient jump (zero jump omitted). Since chords do not cross interiors, subtracting their sum leaves no gradient changes across adjacent triangles, hence affine on connected polygon. Degenerate faces triangulated with zero artificial jumps; collinear boundary subdivisions do not create interior edges along boundary. Thus hinge-gap inequality applies to F_n on K: L(F_n)≥ε J0(F_n).

Subtlety: domination by roof alone would not control J0(f) because roof(b) may exceed f(b). Correct as follows. Let Δ=μ(F_n−f)≥0 and D0=F_n(b)−f(b)≥0. Subtract supporting affine plane a of F_n at b. Then g=F_n−a≥0, g(b)=0, μg=J0(F_n); h=f−a≤g, h(b)=−D0. For y∈K, x=b+(y−b)/2, convexity h(x)≤−D0/2+g(y)/2 while g(x)≥0. Hence on half-dilation K_(1/2), g−h≥D0/2−g(y)/2. Integrate with original uniform area measure and Jacobian 1/4 (d=2), and use g−h≥0 outside half-dilation:


$$
\Delta\ge (D_0-J_0(F_n))/8 .
$$

Therefore D_0≤8Δ+J_0(F_n); comparing the two functionals gives

$$
J_0(f)\le 2J_0(F_n)+7\Delta,\quad L(f)\ge\epsilon J_0(F_n)+\Delta-o(1).
$$

Choose ε_K=min(ε/2,1/7). Then L(f)≥ε_K J0(f)−o(1). Let n→∞. Finally pass uniform affine-minorant approximation of f. QED.

# Corollary 1. Full smooth planar Serre PDE criterion

For any smoothly bounded convex planar domain with uniform area and boundary measures, existence of smooth positive interior tensor A=0 boundary, double divergence −1/V, DivA·ν=−1/S (indeed A comparable to distance I), is equivalent to equality of volume and boundary centroids. Necessity test affine f. Sufficiency Theorem 2 uniform gap + Theorem 1. This answers Serre's constructive PDE question for the complete smooth planar class; Nazarov's planar Jensen inequality alone known. Bodies with piecewise smooth corners not claimed.

# Corollary 2. Every ellipsoid (all dimensions) admits Serre tensor

Let E=c+LB_2 with L invertible. Pull back uniform volume to unit ball μ. Pullback normalized surface ν has density proportional to w(u)=||L^{-T}u|| wrt uniform sphere σ (surface Jacobian). Positive mixture representation: W=L^{-1}G with standard Gaussian G, so w(u)=const E|u·W|. Polar law W=R V yields a radial-weighted orientation probability π on sphere, smooth strictly positive density (Gaussian covariance nonsingular; integral of r^d positive smooth), normalized. Thus ν=∫ν_v dπ(v), where ν_v has sphere density proportional to |u·v|, normalization independent v.

Each ν_v dominates ball uniform μ in convex order by Schubr [4] Lemma3.1 and Theorem 1.1 (credit explicit proof): rotate v=e1; independent Gi~Gamma(1/2), A,C~Gamma(1/2), T=ΣGi+A+C. X_i independent fair signs times sqrt(Gi/T) gives uniform ball via Dirichlet(1/2,...,1/2,1). Set m_i=sqrt((Gi+A_i)/(T−C)) with A1=A, others0; m_i≥|Xi|, sum m_i²=1. Conditional on gamma values and X signs, choose independent signs δ_i with means Xi/m_i. Y_i=δ_i m_i has E[Y|...]=X; unconditionally signs fair and independent given magnitudes; squared magnitudes Dir(1,1/2,...), sphere law tilted |u1|. Thus martingale exact.

Since π density strictly positive smooth on compact sphere, π≥λσ_dir for λ>0 (choose λ<1). Uniform orientational mixture ∫ν_v dσ_dir(v)=uniform sphere σ by rotations. Thus ν=λ σ+(1−λ)ν' with ν'≥cxμ. For convex f normalized at ball center0 (barycenter), radial inequality μf≤d/(d+1)σf ⇒ σ−μ≥(1/d)μ. Hence ν−μ≥λ/d J0, uniform gap. Invertible affine change preserves convex order and J0, so original ellipsoid uniform surface-vs-volume has uniform gap even outside radial criterion. Apply Theorem 1 directly on ellipsoid with smooth probabilities. This is constructive smooth PDE tensor for all eccentricities (through finite-site martingale transport), not claiming Schubr inequality or Gamma method as ours.


# Explicit radial certificates and their exact limitation

The stronger general criterion does not require a single radial center. When a strict radial condition does hold, a more direct formula is available. With the hypotheses of Theorem 1 and matched barycenters, fix p inside Ω and y on the boundary, v=y−p, h_p=v·n(y), x=p+r v. Set

$$
H_p(y)=h_p(y)\int_0^1 t^d m(p+t v)dt,\quad \lambda_p(y)=\rho(y)-H_p(y).
$$

Define K(r)=∫_0^1 G(t,r)t^(d−1)m(p+t v)dt, with the Green kernel above. The radial tensor is

$$
A_p(x)=\frac{v\otimes v}{r^{d-1}}[K(r)+\lambda_p(y)(1-r)/h_p(y)].
$$

In radial coordinates dx=h_p r^(d−1)dr dσ, and ∫H_p=E[r]<1. Interpolation of the identity map shows ∫ y λ_p=p∫λ_p when the barycenters agree. Integrating the Green interpolation error and the residual boundary Taylor error proves ∫A_p:D²f=ν(f)−μ(f): the affine term in the residual cancels by this identity. The singularity O(r^(1−d)) is integrable. If λ_p>0 for every boundary point, compactness gives an open family of feasible centers. Average A_p over a smooth compactly supported probability density η positive on an interior ball of such centers. The fixed-displacement smoothness proof in Theorem 1 applies to this formula, so A is smooth across the boundary and PSD averaging yields strict interior positivity. At r=1 the bracket vanishes, with derivative −ρ/h_p because K'(1)=−H_p/h_p. The radial gauge gradient is n/h_p on the boundary. The inward boundary derivative of A is thus the positive definite matrix ρ(y)∫η(p)(y−p)⊗(y−p)/h_p(y)^2 dp, uniformly PD by compactness and the open-ball support. This also proves linear distance comparability.

The radial condition has an exact converse for a single-center rank-one radial tensor, without assuming positivity in advance. Write A_p=r^(1−d)F(r,ω)v⊗v=α z⊗z, z=x−p, α=r^(−d−1)F, and D=z·∇=r∂_r. Direct component derivatives give Div(α z⊗z)=z(d+1+D)α and div Div=r^(1−d)F''; angular derivatives drop out. The two boundary conditions specify F(1)=0 and F'(1)=−ρ/h_p, so the ordinary differential equation F''=−r^(d−1)m(p+r v) uniquely gives the displayed formula. F(0)=λ_p/h_p and F is concave with zero right endpoint. Thus the punctured-domain radial tensor is PSD exactly when ρ≥H_p on every ray. Under probability normalization ∫λ_p=1−E[r]>0, so in the PSD case a ray has λ_p>0. There the factor r^(1−d) forces blowup at p for d≥2. A single-center PSD stress cannot extend continuously; averaging is essential to this method. Matched barycenters cancel the center singular distribution in the global weak identity.

For uniform densities, H_p=h_p/[(d+1)V], so strict radial domination is precisely the strict Kravitz–Lee condition h_max(p)<(d+1)V/S [6], assuming matched centroids. The centered cone-weight density h_c/(dV), where c is the volume centroid, also satisfies the strict criterion for every smooth convex body. Divergence theorem gives its mass one and barycenter c. These are explicit special cases; [6] supplies the earlier scalar near-spherical inequality.

# Independent verification and scope

Two separate cold referees reconstructed the full smooth-domain transport construction, exact first moments, boundary allocation smoothing, fixed-displacement derivative estimates, linear ellipticity, planar hinge endpoint bounds, roof decomposition and the center-dip correction. A separate prior-art review independently examined the same roof maneuver and the relevant primary sources. The preliminary strict radial formula and the single-center converse also passed two cold proof audits. No computational or formal proof claim is made: these are analytic arguments. The additional dimension-only ellipsoid gap identified independently during review is not necessary for the stated results and is not included as a separate theorem here.

The smoothness assumption is essential to the particular curved-boundary extension presented. No claim is made about nonsmooth domains, arbitrary centroid-matched domains in dimensions three and higher, or the discovery of the known scalar inequalities. No external referee or settled priority.

# References

[1] Stefan Steinerberger, Convex functions in convex sets, MathOverflow 447678 (2023), including Fedja/Nazarov planar answer and Denis Serre's August 2 tensor question. https://mathoverflow.net/questions/447678 and https://mathoverflow.net/questions/447678/convex-functions-in-convex-sets/451934.

[2] Chenxiao Tian, K-Stability of Matroid Base Polytopes and a Tensor Yau–Tian–Donaldson Correspondence, arXiv:2612.31394v1 (18 December 2026), Theorem 1.2 and §§2.1–2.5. https://arxiv.org/abs/2612.31394.

[3] Nazarov, Ryabogin and Yaskin, arXiv:2305.15646v1, Lemma 2, related projection single-crossing result. https://arxiv.org/abs/2305.15646.

[4] Scott Schubr, Sharp Hermite–Hadamard inequalities for ellipsoids and diagonal Lp balls, LO-2026-0440/v3 (25 December 2026), Theorem 1.1 and Lemma 3.1. https://research.luminaryoddities.org/LO-2026-0440/v/3.

[5] Bołbotowski and Bouchitté, arXiv:2412.00516, §4.1, Corollary 4.1, PSD segment-measure representations. https://arxiv.org/abs/2412.00516.

[6] N. Kravitz and L. Lee, Hermite–Hadamard inequalities for nearly-spherical domains, arXiv:2307.05875v2, Theorems 1.3 and 1.5. https://arxiv.org/abs/2307.05875.

