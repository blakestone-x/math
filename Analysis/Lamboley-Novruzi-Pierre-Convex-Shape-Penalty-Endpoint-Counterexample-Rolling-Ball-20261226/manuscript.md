# The small- and large-penalty endpoint question in convex shape optimization: a simultaneous counterexample and a rolling-ball criterion

Internally audited mathematical manuscript, 26 December 2026. Primary source Jimmy Lamboley, Arian Novruzi, Michel Pierre, *Polygons as maximizers of Dirichlet energy or first eigenvalue of Dirichlet-Laplacian among convex planar domains*, arXiv:2109.10669v2, https://arxiv.org/pdf/2109.10669v2, Remark 1.7, PDF p.6 (printed p.6). The authors ask whether for the two penalized maximization problems (1),(2) sufficiently large penalty μ forces outer obstacle D2 and sufficiently small positive μ forces inner obstacle D1. The source also explicitly includes constant forcing f=1 as the torsion case, Remark 1.4. We give a complete negative answer to the small-μ assertion in general, simultaneously for both PDE objectives, even with nonzero constant forcing. We also prove a positive small-μ criterion with uniform rolling-ball inner obstacle. The large-μ assertion is a direct corollary of prior volume-Lipschitz estimates of Lamboley–Prunier (2023), credited, including the extension to bounded f by a simple positivity argument. Priority of the new small-μ results remains provisional. No external priority or accepted erratum claim.

## 1. Exact model and statements

For a bounded nonempty open convex domain Ω⊂R^d, write
 E_f(Ω)=min_{v∈H_0^1(Ω)} { (1/2)∫_Ω |∇v|²−∫_Ω f v },
 λ(Ω)=inf_{v∈H_0^1(Ω),v≠0} ∫|∇v|²/∫v²,
 τ(Ω)=∫_Ω u_Ω, where −Δu_Ω=1, u_Ω∈H_0^1(Ω).
Thus E_1=−τ/2. Let D1⊂D2 be bounded nonempty open convex obstacles with positive volume. The admissible set is the family of open convex Ω with D1⊂Ω⊂D2, including obstacles themselves (otherwise asking that they are maximizers would not make sense). The source d=2 penalized functionals are
 J_μ^E(Ω)=E_f(Ω)+μ|Ω|,  J_μ^λ(Ω)=λ(Ω)+μ|Ω|, μ>0.
The source f=1 is expressly allowed; otherwise source H²_loc regularity implies locally bounded f in dimension two. We only use bounded f on the outer domain where needed. Both E_f and λ are nonincreasing under inclusion, since zero extension embeds H_0^1 of smaller domains. At μ=0 the inner obstacle is a maximizer, though uniqueness for arbitrary zero forcing is not claimed.

**Theorem A (negative small-penalty answer, nondegenerate).** There exist fixed D1 and D2 in the plane, with closure D1 compactly contained in D2, such that for every μ>0 the domain D1 is not even a local maximizer (Hausdorff topology of convex closures) of either J_μ^E with f=1 or J_μ^λ. More precisely a one-parameter sequence Ω_t⊃D1 converging to D1 has |Ω_t|−|D1|≥c t³, and
 0≤E_1(D1)−E_1(Ω_t)≤C t⁴,  0≤λ(D1)−λ(Ω_t)≤C t⁴.
The same construction gives examples in every d≥2. This answers the source's general small-μ question negatively for both objectives.

**Theorem B (positive small-penalty criterion).** In any fixed dimension d≥2, assume in addition that the inner obstacle's closure K1 is of the form C+rB, where C is a nonempty compact convex set, r>0, and B is the closed Euclidean unit ball. This is the uniform interior rolling-ball condition (sufficient here in the explicit Minkowski form). Then there exist constants c_τ,c_λ>0 depending only on fixed obstacles and r such that for all admissible Ω,
 τ(Ω)−τ(D1)≥c_τ (|Ω|−|D1|),
 λ(D1)−λ(Ω)≥c_λ (|Ω|−|D1|).
Consequently D1 is the unique maximizer of λ+μ|Ω| whenever 0<μ<c_λ; and for f≡1, of E_f+μ|Ω| whenever 0<μ<c_τ/2. More generally the latter holds whenever f∈L∞(D2) is of one sign and |f|≥m>0 on D2, for 0<μ<m²c_τ/2. No assertion that rolling-ball is necessary, or classification of arbitrary singular inner obstacles.

**Proposition C (large-μ answer, prior consequence).** For bounded nonempty convex inner and outer obstacles, λ+μ|Ω| and E_f+μ|Ω| with any bounded f have unique maximizer D2 for all sufficiently large μ. The λ and constant-forcing statements follow directly from Lamboley–Prunier arXiv:2204.09317 Theorem3.2 (2023); bounded forcing follows by positivity. We do not claim a new underlying upper Lipschitz theorem.

## 2. Explicit parabolic-tip geometry

Choose constants 0<a<1, b>0; for definiteness a=1/2,b=1. Set g(x)=ax−bx² on [0,a/b] and
 K1={(x,y):0≤x≤a/b, |y|≤g(x)}, D1=int K1.
The upper boundary g is concave and the lower boundary −g convex, so K1 is compact convex with nonempty interior. Its tip at (0,0) has wedge half-angle arctan a<π/4. The upper/lower arcs are smooth away from the two tips. Choose D2 to be any fixed bounded open convex set containing K1 and a small left extension (-ε,0) (for the specified a,b, D2=(-1,1)² suffices).

For small t>0 with t<a/(4b), put
 ε=ε(t)=b t²/(a−2bt)>0,
 q_t=(−ε,0), K_t=conv(K1∪{q_t}), Ω_t=int K_t.
By construction the tangent line to g at t passes through q_t: the line is
 L_t(x)=g(t)+g'(t)(x−t)=(a−2bt)(x+ε),
using b t²=(a−2bt)ε. The upper boundary of K_t is exactly L_t on [−ε,t] and g on [t,a/b], lower boundary its negative. To verify rather than assume this description, the piecewise upper function is concave (matching tangent slope at t, thereafter derivative decreasing), nonnegative, and describes a convex body containing K1 and q_t. Conversely the triangular cross-sections for x≤t belong to the convex hull of q_t with the two points (t,±g(t)); for x≥t the claimed sections are already in K1. Thus equality holds.

For 0≤x≤t, exact tangent gap L_t(x)−g(x)=b(t−x)². Additional area is
 |Ω_t|−|D1| = (a−2bt) ε² + (2b/3)t³ ≥ (2b/3)t³.       (1)
Boundaries have zero area. The added part lies within x∈[−ε,t], |y|≤a(t+ε); since ε≤(2b/a)t², there is fixed A>0 such that K_t\K1⊂B_{A t}(0) for all small t. Increase A slightly so the strict inclusion has a margin. Also K_t⊂W_t, the translated wedge
 W_t={x+ε≥0, |y|≤a(x+ε)};
this follows either from the displayed upper function or convexity and both K1,q_t contained. Hausdorff convergence K_t→K1 follows from moving q_t to its limit in K1, or distance bound ε via convex combination. All Ω_t admissible, strictly larger than D1.

## 3. Simultaneous PDE estimates near shallow added tip

We use only elementary weak maximum principle, uniform eigenfunction bound and cutoff identities; no shape differentiability for these nonsmooth candidate domains is needed.

Let u_t be torsion solution on Ω_t and ψ_t positive first Dirichlet eigenfunction normalized ∫ψ_t²=1. Uniformly λ(Ω_t)≤λ(D1)=Λ<∞ by inclusion. Also ||ψ_t||∞≤M with M independent t: killed Dirichlet heat semigroup on Ω_t is dominated by the ordinary free heat kernel for nonnegative data (Dirichlet maximum principle, e.g. heat-kernel domination). Since ψ_t=e^{λ(Ω_t)} e^{Δ_{Ω_t}}ψ_t for time 1, Cauchy-Schwarz against the free Gaussian kernel gives ||ψ_t||∞≤e^Λ(8π)^(-d/4) in dimension d (here d=2), using its zero extension of L² norm1. This standard semigroup bound requires no smooth boundary, and convex Ω_t is Lipschitz in any case.

The quadratic polynomial
 w_t(x,y)=A0[a²(x+ε)²−y²]
is nonnegative on W_t and −Δw_t=2A0(1−a²)>0. Choose A0 large enough that the latter is at least max(1,ΛM), independent t. Then u_t≤w_t and ψ_t≤w_t by the weak comparison principle: both are nonnegative, zero trace on ∂Ω_t, forcing respectively 1 and λ(Ω_t)ψ_t≤ΛM; (u_t−w_t)_+ or (ψ_t−w_t)_+ is an admissible test because w_t≥0 on the boundary. This works with the global polynomial and no wedge-boundary regularity assumptions.

For points in Ω_t∩B_{2At}(0), the polynomial bound yields
 0≤u_t, ψ_t≤C t².                                              (2)
Choose a smooth cutoff χ_t on R² with 0≤χ_t≤1, χ_t=0 on B_{At}(0), χ_t=1 outside B_{2At}(0), |∇χ_t|≤C/t. Its zero region contains the added part. Then χ_t u_t and χ_t ψ_t, extended by zero off Ω_t, vanish almost everywhere outside D1. Because D1 is a bounded convex Lipschitz domain, a whole-space H¹ function vanishing a.e. off D1 restricts to H_0^1(D1); use the standard trace/zero-extension characterization or approximate inside via dilation about an interior point. Thus both are valid trial functions for D1.

### 3.1 Torsional Dirichlet energy

Let η_t=1−χ_t. Variational identity for the minimizer u_t:
 E_1(D1)−E_1(Ω_t)≤J_{Ω_t}(χ_t u_t)−J_{Ω_t}(u_t)
 = (1/2)∫_{Ω_t}|∇(η_t u_t)|².                              (3)
The last equality follows expansion and weak PDE. Testing PDE with η_t²u_t gives the exact second identity
 ∫ |∇(η_t u_t)|² = ∫ η_t² u_t + ∫ u_t² |∇η_t|².           (4)
The support lies in B_{2At}, area O(t²), and by (2) the first term is O(t⁴), second O(t⁴) as t⁴·t^-2·t². Hence (3) bounded by Ct⁴, nonnegativity from inclusion.

### 3.2 First Dirichlet eigenvalue

Test eigenfunction PDE with χ_t²ψ_t. Then
 ∫ |∇(χ_t ψ_t)|² = λ(Ω_t)∫ χ_t² ψ_t² + ∫ ψ_t²|∇χ_t|².    (5)
The last term is O(t⁴) by (2). Since normalized and omitted region area O(t²), ∫ χ_t²ψ_t²≥1−Ct^6≥1/2 for small t. The Rayleigh principle on D1 for χ_t ψ_t gives
 0≤λ(D1)−λ(Ω_t)≤∫ ψ_t²|∇χ_t|² / ∫ χ_t²ψ_t²≤Ct⁴.           (6)
Both estimates are exact asymptotic upper bounds with constants independent t.

Combine (1),(3),(6). For either objective J, the increase J_μ(Ω_t)−J_μ(D1)≥μ(2b/3)t³−Ct⁴>0 for sufficiently small t depending on the fixed μ>0. Since Ω_t→D1 in Hausdorff closure, this disproves local as well as global endpoint optimality for every positive μ. The constant forcing case is not the zero-forcing degeneracy and is expressly allowed by the original source. This proves Theorem A.

For general d≥2, replace K1,K_t by K1×C0,K_t×C0 for fixed full-dimensional bounded convex C0⊂R^{d−2} (no factor when d=2). Added volume is (1) times |C0|; the polynomial barrier is independent of remaining coordinates and Laplacian unchanged; cutoff depends only on x,y and support volume O(t²)|C0|. The same uniform heat bound and variational identities apply. This gives counterexamples in every dimension d≥2, with the same exponents.

## 4. Prior upper Lipschitz bound and general bounded forcing

Let R_Ω denote the inverse Dirichlet Laplacian on Ω, with inputs in L²(D2) restricted to Ω and outputs zero-extended to D2. For A⊂B convex open, T=R_B−R_A preserves nonnegativity: for any g≥0, u_B≥0 on B, hence on A its boundary trace is nonnegative, R_B g−R_A g is harmonic in A with nonnegative trace, and outside A nonnegative. Weak maximum principle proves this. Thus for real bounded f, pointwise a.e.
 |Tf|≤||f||∞ T1.
Also energy monotonicity and the minimizing PDE identity imply
 0≤ E_f(A)−E_f(B) = (1/2)⟨f,Tf⟩
 ≤ (1/2)||f||∞² ⟨1,T1⟩
 = (1/2)||f||∞²(τ(B)−τ(A)).                              (7)
The same argument gives lower bound when f is uniformly positive: if f≥m>0 on B, positivity T f≥mT1≥0 yields
 E_f(A)−E_f(B)≥(m²/2)(τ(B)−τ(A)).                         (8)
For uniformly negative f replace f by −f, leaving E unchanged. Restrictions and zero-extensions are immaterial to f beyond B. These comparisons do not require f shape differentiability.

Prior exact theorem: Jimmy Lamboley and Raphaël Prunier, *Regularity in shape optimization under convexity constraint*, arXiv:2204.09317, https://arxiv.org/pdf/2204.09317, Theorem3.2 PDF p.21, states nested volume-Lipschitz estimates for τ and Dirichlet/Neumann eigenvalues over all convex bodies between fixed nonempty convex obstacles. This already gives constants Cτ,Cλ such that
 0≤τ(D2)−τ(Ω)≤Cτ(|D2|−|Ω|),
 0≤λ(Ω)−λ(D2)≤Cλ(|D2|−|Ω|).
Take μ>Cλ or μ>(1/2)||f||∞² Cτ, respectively, and compare J(D2)−J(Ω): the volume increase strictly dominates PDE loss for any proper convex smaller Ω. Distinct nested nonempty open convex bodies have strictly different volume: equality implies closures coincide by separation and positive interior volume, hence interiors equal. Therefore D2 is unique. This is a direct prior consequence, not a novel upper Lipschitz theorem. Source f∈H²_loc on bounded D2 in dimension two is bounded by local Sobolev embedding after finite covering a compact neighborhood; f=1 also direct. This proves Proposition C.

## 5. Positive small-penalty criterion for rolling-ball inner body

We prove the lower volume-Lipschitz estimate in Theorem B, opposite direction from prior upper Lipschitz. Assume K1=C+rB (compact convex C, r>0). For arbitrary admissible closure K, first reduce to smooth strictly convex approximations while preserving nesting and a uniform tangent-ball radius along the first half of an increasing Minkowski path.

### 5.1 Smooth approximation and monotone path

Translate so B_ρ(0)⊂K1 for some ρ>0; all K⊂K2⊂B_R for fixed R. Average support functions of K1 and K under the same nonnegative smooth rotational approximate identity on SO(d), then add ε to each support. This produces convex bodies K_{1,ε},K_ε with smooth support functions and positive definite support Hessian plus hI because of added εB. Thus boundaries smooth and strictly convex. Support averaging is just Minkowski averaging and preserves pointwise inequality, so K_{1,ε}⊂K_ε, both contain B_ρ and are contained in B_{R+1} for small ε. It also preserves K_{1,ε}=C_ε+(r+ε)B because ball's support is rotation-invariant constant; here C_ε compact convex, possibly lower-dimensional, sufficient. Uniform convergence of supports to original follows continuity on sphere and approximate identities; it is equivalent to Hausdorff convergence.

For each ε let K_{s,ε}=(1−s)K_{1,ε}+sK_ε, 0≤s≤1. It is a smooth strictly convex increasing family with support h_s=(1−s)h1+s hK. The boundary point for unit normal ν is x_s(ν)=∇_S h_s+h_sν; its outward normal velocity is hK(ν)−h1(ν)≥0 (tangential speed irrelevant). For s≤1/2, the body is of form C_{s,ε}+(1−s)(r+ε)B, hence at every boundary point admits an interior tangent ball of radius b0=r/2 (take smaller tangent subball inside given Minkowski ball). Every such ball center has distance at least b0 from boundary.

Use classical Hadamard formulas on these smooth domains, with outward unit normal ν and V_n=hK−h1≥0:
 d|K_s|/ds=∫_{∂K_s} V_n,
 dτ(K_s)/ds=∫_{∂K_s} (∂ν u_s)² V_n,
 −dλ(K_s)/ds=∫_{∂K_s} (∂ν ψ_s)² V_n,                    (9)
where u_s is torsion, ψ_s positive L²-normalized first eigenfunction. These are standard (the source itself develops more delicate second derivatives for nonsmooth domains; only classical smooth first variation used here). For fixed ε smooth support path is differentiable in s, boundary has positive curvature, first eigenvalue simple on connected domain. No limiting derivative assumption at nonsmooth endpoints.

### 5.2 Uniform torsion normal derivative lower bound

At any boundary point with interior tangent ball B_{b0}(c), compare u_s with ball torsion v=(b0²−|x−c|²)/(2d). On ball boundary u_s≥0=v. By maximum principle u_s≥v inside, both vanish at touching point. Taking inward normal derivative along the radius gives −∂ν u_s≥b0/d, uniformly in s≤1/2, ε and target K.

### 5.3 Uniform eigenfunction normal derivative lower bound

All domains in the smoothed path lie between B_ρ and B_{R+1}. Consequently λ_s≤λ(B_ρ)=Λ and heat domination as above gives ||ψ_s||∞≤M uniform. To find a positive mass point a fixed distance from the boundary, note that for any convex K' containing B_ρ(0) and δ∈(0,ρ), the contracted set (1−δ/ρ)K' is contained in the inner parallel set {x∈K':dist(x,∂K')≥δ}, by convex combination with B_ρ (since adding δB stays in K'). Thus volume of the boundary collar of thickness δ is at most
 [1−(1−δ/ρ)^d]|K'| ≤ Cδ,
with fixed C from outer ball. Choose δ>0 so M² Cδ≤1/2. At least half of the normalized L² mass of ψ_s lies at distance≥δ from boundary, so some point p in that set has ψ_s(p)≥(2|B_{R+1}|)^−1/2 (or a slightly smaller fixed value to avoid equality issue). Smoothness/continuity and positive mass suffice.

For each interior tangent-ball center c at distance≥b0 from boundary, the segment [p,c] lies in inner parallel set of thickness min(δ,b0), which is convex (erosion by a ball preserves convexity). A chain of balls of fixed sufficiently small radius around this segment, length bounded by 2(R+1), lies in the domain with a uniformly bounded number of steps. Interior Harnack inequality for positive solutions of −Δψ_s=λ_s ψ_s with 0≤λ_s≤Λ on these fixed balls yields ψ_s(c)≥m0>0 uniformly. Harnack inside B_{b0}(c) also gives ψ_s≥m1>0 on its concentric sphere radius b0/2; constants depend only on fixed r,δ,R,Λ,d.

In annulus b0/2<|x−c|<b0, take the radial harmonic function H with value m1 at inner and 0 at outer sphere. Since −Δψ_s=λ_s ψ_s≥0, comparison on annulus yields ψ_s≥H. At touching exterior point y of K_s with ∂B_{b0}, both vanish and radial outward normal agrees with domain normal by tangency. Thus −∂νψ_s(y)≥−H'(b0)>0, fixed. For d=2 the harmonic function is m1 log(b0/|x−c|)/log2, derivative magnitude m1/(b0 log2); for d≥3 the standard radial powers yield analogous positive fixed constant. This does not need uniform upper curvature or high derivatives of domains, only tangent ball and common bounded inball/outball.

### 5.4 Integrate and pass to limit

Plug uniform lower bounds into (9) for s∈[0,1/2] to obtain
 τ(K_{1/2,ε})−τ(K_{1,ε})≥(b0/d)² (|K_{1/2,ε}|−|K_{1,ε}|),
 λ(K_{1,ε})−λ(K_{1/2,ε})≥c0² (|K_{1/2,ε}|−|K_{1,ε}|),
where c0=−H'(b0)>0. Inclusion monotonicity gives same lower bounds replacing left-side K_{1/2,ε} evaluation by endpoint K_ε.

Pass ε↓0 along these domains. For any convex K' containing B_ρ and support approximation error δ_ε→0, (1−δ_ε/ρ)K'⊂K'_ε⊂(1+δ_ε/ρ)K' by comparing supports (h_K'≥ρ). Monotonicity and scaling λ(sK')=s^-2λ(K'), τ(sK')=s^{d+2}τ(K'), volume continuity give convergence without any boundary derivative limit. The half bodies converge too by support averaging. Thus with K_mid=(K1+K)/2, same inequalities hold with exact K1,K and volume gap |K_mid|−|K1|.

Finally Brunn–Minkowski yields |K_mid|^{1/d}≥(a1+a2)/2, with a1=|K1|^{1/d}, a2=|K|^{1/d}≤|K2|^{1/d}. Mean value inequalities on positive intervals give
 |K_mid|−|K1| ≥ d a1^{d−1}(a2−a1)/2,
 |K|−|K1| ≤ d a2^{d−1}(a2−a1).
Hence
 |K_mid|−|K1|≥ κ(|K|−|K1|),  κ=(1/2)(|K1|/|K2|)^{(d−1)/d}>0.
This gives the asserted lower constants cτ=κ(b0/d)² and cλ=κ c0². Strict positive objective threshold follows by comparison; for bounded uniformly definite-sign f use (8). Distinct convex open domains give positive volume gap, as above, so strict uniqueness. This proves Theorem B.

## 6. Primary sources, priority, and limitations

- Source exact arXiv2109.10669v2 Remark1.7 second bullet PDF p6 asks both large-μ outer and small-positive-μ inner endpoint optimality for problems (1),(2), with convex obstacles as Eq7, definitions Eq5–6. Theorem1.2's free-boundary polygonal structure is prior and not claimed. Remark1.4 explicitly allows constant f=1. Our negative small-μ example does not contradict polygonal optimizers; it only excludes D1 for every μ>0. We do not claim other bullets in Remark1.7 (finite contact set or number of sides), the reverse affine Faber–Krahn problem in Remark1.1, or exact optimal shapes at intermediate μ.
- Prior J. Lamboley and R. Prunier, *Regularity in shape optimization under convexity constraint*, arXiv2204.09317 Theorem3.2 (Calc Var PDE 62, 2023) gives the necessary upper Lipschitz estimates for τ and eigenvalues. It directly implies large-μ endpoint saturation as shown. No new priority for that consequence or their estimate. Bounded f follows elementary positivity of difference resolvent, classical ingredient. Classical smooth Hadamard formulas, weak comparison principle, heat-kernel domination, sphere Harnack, support smoothing, and Brunn–Minkowski all used as standard tools, not novel results.
- Conventional searches on Dec26 2026 for exact source title/ID, Remark1.7 large/small parameter, D1/D2 penalized endpoint and corner examples, and indexed WRS found source, Lamboley–Prunier prior and nearby shape optimization, no exact small-μ counterexample or rolling-ball criterion in returned results. Exact internal GitHub 2109.10669 and authors searches empty. Direct WRS archive-level check pending designated prior lane; no bypass of previously denied alternate archive. Priority remains provisional.
- Negative result is exact for fixed explicit obstacles, f=1 and every positive μ, in all d≥2; not an asymptotic numerical example. Positive criterion is sufficient, not necessary, and assumes explicit rolling-ball Minkowski form plus for general Dirichlet forcing a positive lower bound in absolute value. No assertion all obstacles satisfy criterion, no uniform threshold independent of obstacles, no endpoint statement when inner obstacle empty and λ may diverge, no accepted external solution or novelty claim.
