# Second-order spectral heat content for all finite-second-moment isotropic selfsimilar paths: curvature coefficient equals expected planar convex-hull area

Independently internally audited companion to Sarkar Lipschitz first-order theorem. Primary Rohan Sarkar, *Small time asymptotics of spectral heat content of isotropic processes*, arXiv2512.08595v4 Nov27 2026, https://arxiv.org/pdf/2512.08595, Theorem1.1/Propositions2.1,2.3 establish leading perimeter coefficient for C^{1,1} domains, including Gaussian/fBM cases. Source p3 quotes van den Berg–Le Gall Theorem1.2 second-order Brownian law for C³ domains: for variance t Brownian, Q=Vol−sqrt(2t/π)Per+(t/4)∫H+O(t^{3/2}); that is direct prior, no Brownian second coefficient discovery claimed. Related time-changed killed Brownian/stable higher expansions, van den Berg–Gilkey, Savo all-order smooth Brownian results credited. The novelty is universal second-order coefficient for arbitrary isotropic selfsimilar càdlàg path laws with finite second supremum moment, including fBM all H, on fixed C² domain not necessarily convex; exact relation to expected projected path hull area. Standard deterministic support-function perimeter/area formulas and isotropic hull moments are prior: e.g. Luković–Geisel–Eule, *Area and perimeter covered by anomalous diffusion processes*, NJP15 063034 (2013), DOI10.1088/1367-2630/15/6/063034, direct https://iopscience.iop.org/article/10.1088/1367-2630/15/6/063034 Eqs5,9,10, develop isotropic planar hull area =π(second moment of maximum minus second moment of orthogonal coordinate at maximizing point), applied to CTRW. No new random convex-hull identity claimed. Brownian area π/2 (variance1) and perimeter √(8π) classic. Ordinary searches for second-order fBM and hull–heat curvature formulas returned these separate prior theories but no exact general second-order connection; priority provisional. Parent repository exact source 2512.08595 earlier only prior audit refs in stable third-term packet, no identical all-selfsimilar curvature result. Do not claim first general convex erosion second variation where classical mixed-volume theory already applies.

**Essential prior:** Anne Marie Svane, arXiv:1309.3845, Theorems4.3,5.1,5.2 provides finite-probe local hit-or-miss second-order curvature geometry; finite exits follow by inclusion–exclusion. The distinct scope here is arbitrary compact random path closure under a finite second supremum moment, projected hull area and exact stochastic transfer. No first finite-probe, Brownian or deterministic curvature principle claimed. See [prior editorial](Prior-Art.md).

## 1. General theorem

Let d≥2 and Ω⊂Rd bounded open with compact C² embedded boundary, lying locally on one side. May be disconnected, nonconvex, possess finitely many holes consistent with this boundary regularity. Let X be a càdlàg Rd process, X_0=0, whose law is isotropic under all orthogonal transformations, H-selfsimilar in finite-dimensional law for H>0, and translation invariant in the sense P_x law equals x+X as in Sarkar. Assume
 E R²<∞, R=sup_{0≤u≤1}|X_u|.
Define M=sup_{u≤1}X_u^(1), K=conv(cl{X_u:0≤u≤1}), the compact convex hull of path closure, and K_2 the orthogonal projection of K onto a fixed two-dimensional linear plane (any plane by isotropy). For degenerate planar hull count perimeter in Cauchy/Minkowski sense (twice length for segment, zero for point). Let ℓ_2=E Per(K_2) and a_2=E Area(K_2). Both finite by ER². Let ℓ_geo(p)=Σ_{i=1}^{d−1}κ_i(p) be sum of principal curvatures for outward normal, positive d−1 over radius on sphere. Then as t↓0,
 Q^X_Ω(t)=|Ω|−t^H E M Per(Ω)
     + (t^{2H}/(2π)) a_2 ∫_{∂Ω}ℓ_geo(p) dS(p) + o(t^{2H}).       (1)
Equivalently E M=ℓ_2/(2π), so both first and second coefficients are expected perimeter/area of the planar projected hull. For d2 Gauss–Bonnet gives ∫ curvature=2π χ(Ω), with χ=components minus holes, hence
 Q^X_Ω(t)=|Ω|−t^H ℓ_2 Per(Ω)/(2π) + t^{2H} a_2 χ(Ω)+o(t^{2H}).
In particular an annulus has zero t^{2H} term, a disk positive for any genuinely two-dimensional hull with positive expected area. No Markov property, smoothness of random path, uniqueness of maximizing times, or third moment assumption needed. No analogous assertion for stable motions with infinite second supremum moment. Dimension1 separate interval geometry, no curvature term claimed.

For standard d-dimensional fBM B_H with H∈(0,1) independent coordinates, M_H=max_{u≤1}B_H^(1)(u) and U_H its almost surely unique maximizing time, a_2=π(E M_H²−E U_H^{2H}). Thus the exact second term is
   (t^{2H}/2)(E M_H²−E U_H^{2H}) ∫ ℓ_geo.
All expectations finite, coefficient in parentheses strictly positive: two positive distinct times yield nondegenerate joint Gaussian vectors in plane, a.s. form a triangle with origin of positive area, contained in hull. We do not compute the H-dependent constant in closed form. For H=1/2, E M²=1, E U=1/2, coefficient 1/4 agrees with classical source prior (variance t). For H=1 deterministic straight-line Gaussian degenerate hull area0 if considered, but fBM theorem stated H∈(0,1).

## 2. Pathwise geometric expansion

Write s=t^H. Selfsimilarity and càdlàg paths imply the relevant random compact path set for [0,t] has law s S, where S=cl{X_u:0≤u≤1} (range closure). This follows from path values at dense countable rational times plus terminal endpoint determining closure: each time before endpoint approached by rationals from right, and bounded closure compact. Let loss L_s(S)=|Ω|−∫Ω 1_{x+sX_u∈Ω for all u≤1}dx. For deterministic càdlàg path and open Ω, finite exit time is attained since complement closed and right continuity (otherwise complement times sequence from above tends to inf); thus path event matches killed survival. Using closure instead of path might alter membership at boundary tangencies; on the small-path event below we show for almost every point x the two definitions agree, and on large-path event any discrepancy bounded by |Ω|. Fubini gives Q=|Ω|−E L_s. No assumption that nonconvex Ω erosion by path hull exactly matches true loss.

Standard compact C² boundary tubular neighborhood: there exists ρ>0 such that the signed distance D, positive outside Ω, negative inside, is C² on {|D|<ρ}, and p−rn(p) gives unique inward normal coordinates for 0≤r<ρ. At boundary p, ∇D(p)=n(p) (outward unit normal), D² D(p) n(p)=0, and its restriction to tangent plane is second fundamental form II_p with eigenvalues κ_i(p), chosen positive on sphere. Tubular change of variables Jacobian J(p,r)=det(I−r S_p)=1−r ℓ_geo(p)+O(r²) uniformly, bounded curvature. This uses standard smooth tubular theorem, valid for compact embedded C² boundary. Signed distance function is globally 1-Lipschitz (with these signs, for opposite sides use boundary point along straight segment), and uniformly continuous derivatives in narrower compact tube.

Fix compact path set S containing 0, radius R=max|z|. On sR≤ρ0 for a fixed sufficiently small ρ0<ρ/4, every exiting x is in the inward tube at depth ≤sR by the same segment argument used in first-order theorem. For p∈∂Ω and z∈S, consider F_{p,z}(r)=D(p−r n+s z), |r|≤2sR. All points remain in tube. Uniform continuity of ∇D implies F'_{p,z}(r)=−∇D(p−r n+s z)·n≤−1/2 for this range if ρ0 small. At r=2sR, signed distance ≤−sR by Lipschitz property and value D(p−2sR n)=−2sR, and analogously ≥sR at r=−2sR. Thus unique root r_z(p,s) and Lipschitz continuity of root in z by monotonic slope and continuous D. If R=0 all roots zero. Since z=0 gives root0, r_*(p,s)=max_{z∈S} r_z≥0; actually r_*≤sR by the same signed-distance estimate at r=sR. The threshold is exact: for r<r_* some z has strictly positive signed distance along shifted point, which by continuity in z is also attained by an actual path point even if z in closure; hence exit. For r>r_* every shift by z∈S is inside. Equality r=r_* contributes no inward-column measure, whether or not contact attained. Thus (almost everywhere) loss
 L_s(S)=∫_{∂Ω}∫_0^{r_*(p,s)} J(p,r) dr dS(p)
       =∫_{∂Ω}[r_*−(ℓ_geo(p)/2)r_*²+O(r_*³)] dS(p).          (2)
For a fixed p, continuity of root and compactness ensure measurable threshold (e.g. dense path rational values). This formula uses only original path set, regardless of domain convexity.

Taylor-expand D at p and use Hessian annihilation of n:
 0=D(p−r_z n+s z)=−r_z+s n·z+(s²/2) II_p(z_T,z_T)+e,
 |e|≤C s²R² ω(sR),
where z_T=z−(n·z)n and ω(u)→0 uniformly as u↓0, from uniform continuity of Hessian, since |r_z|≤2sR. Hence
 r_z=s n·z+(s²/2)II_p(z_T,z_T)+O(s²R²ω(sR)).                 (3)
Uniform bounds imply |r_*−s h_K(n)|≤C s²R² (on safe event), and r_*/s→h_K(n) for every fixed path and p.

If K has unique supporting point z*(n) maximizing n·z, that point belongs to S because maximum over compact S attained and supporting face singleton. Let z_s maximize r_z. By (3) every limit point of z_s as s↓0 maximizes n·z (evaluate at z* and compare leading term), so z_s→z*. Evaluating (3) at z* gives lower bound
 liminf [r_*−s h_K(n)]/s² ≥(1/2)II_p(z*_T,z*_T).
At z_s, leading n·z_s−h_K(n)≤0; hence limsup ≤same by convergence z_s→z*. Thus
 r_*=s M_n+(s²/2)II_p(z*_T,z*_T)+o(s²)                         (4)
for each such path and p, with M_n=h_K(n). No rate of convergence of maximizing points required.

## 3. Unique supporting point by isotropy and justified expectation

For any compact convex K, support function h_K is convex homogeneous Lipschitz on Rd. By Rademacher its differentiability almost everywhere in Rd yields differentiability at almost every unit direction by homogeneity and polar Fubini. At differentiability point, every support-plane maximizer is the gradient of h_K (subdifferential of max of affine functions is convex hull of maximizers), so unique. This also follows directly from directional derivatives toward each coordinate. Thus for every deterministic K, set of unit normals with non-singleton support has sphere measure zero. Since the law of K isotropic, probability of a non-singleton support is same for every fixed unit n, and Fubini across sphere yields zero. Measurability can be checked by compact argmax diameter, approximated using countable path sample and near-optimal support points. Therefore for each fixed boundary p, (4) holds a.s., and by Fubini for product boundary measure times probability almost everywhere. A measurable z*(n) can be obtained as limit of selected path sample points nearest to supremum, allowing explicit measurable joint version. This removes any need for unique maximizing time, even cadlag paths with plateaus.

Take expectations of (2) restricted to R≤ρ0/s. On this event, uniform estimate |r_*−s M_n|/s²≤C R²; also r_*²/s²≤ R² and r_*³/s²≤sR³≤ρ0 R². For each fixed path the last tends to zero, and (4) yields the first quotient limit, second→M_n². Since ER² finite and boundary area finite, dominated convergence:
 E L_s on small event
 =s∫ E[M_n;R≤ρ0/s] dS
   +(s²/2)∫ E[II_p(z*_T,z*_T)−ℓ_geo(p) M_n²] dS +o(s²).
Large event contribution |Ω| P(R>ρ0/s)=o(s²) because
 P(R>a)≤a^-2 E[R²;R>a] and tail moment→0. Replacing truncated leading E M_n by full costs ≤s E[R;R>ρ0/s]≤(s²/ρ0)E[R²;R>ρ0/s]=o(s²). Second expectation already full through DCT. Hence
 Q(t)=|Ω|−s∫ E M_n dS
      +(s²/2) ∫ [ℓ_geo(p) E M_n²−E II_p(z*_T,z*_T)] dS +o(s²).   (5)
This confirms signs, constants, and validity with only second moment, no hidden third-moment error.

## 4. Isotropic constants and expected hull geometry

By isotropy E M_n=E M and E M_n²=E M² for every n. The orthogonal symmetry group fixing n acts on tangent plane n^⊥; uniqueness of support point implies its projected random vector z*_T has invariant law under this group. Hence its second moment tensor is scalar identity on tangent plane (reflections kill off-diagonal, permutations equate diagonal). For any unit tangent e define b=E(z*(n)·e)²; independent of n,e, finite. Thus E II_p(z*_T,z*_T)=b ℓ_geo(p). Formula (5) has curvature factor (E M²−b)/2. 

On fixed plane P spanned by n,e, K_2=projection of K. Its planar support h(θ) matches h_K(n cosθ+e sinθ). At almost every θ, h'(θ)=z*(θ)·(−n sinθ+e cosθ); for a fixed θ this holds almost surely by isotropy+support uniqueness or directional derivative. Classical Cauchy formulas valid for arbitrary compact planar convex set:
 Per(K_2)=∫_0^{2π}h(θ)dθ,
 Area(K_2)=(1/2)∫_0^{2π}(h(θ)^2−h'(θ)^2)dθ.
For degenerate area-zero sets this follows by continuity from thickened sets; generally prove smooth support case via p(θ)=h n+h' tangent then approximate support by angular mollification plus small disk to make smooth strictly convex, h and derivatives converge in W^{1,2}, areas by Hausdorff convergence. This is classical prior (e.g. Luković–Geisel–Eule Eq5,9,10); not new. Bounds |h|,|h'|≤R allow Fubini. Isotropy yields
 ℓ_2=2π E M,   a_2=π(E M²−b).
Substitute into (5) to obtain exactly (1). In d2 Gauss–Bonnet with outward sign sum curvature integrals of boundary components gives 2πχ, including negative inner boundaries. This proves topological second term.

For fBM independent coordinates, prove uniqueness of maximizing time (not required elsewhere). On [0,1] condition on Z=B_H(1), independent Gaussian bridge residual G_u=B_H(u)−h_H(u)Z with h_H(u)=[u^{2H}+1−(1−u)^{2H}]/2 strictly increasing. For fixed continuous bridge sample, z↦max_{u≤1}(G_u+h_H(u)z) convex Lipschitz, differentiable almost everywhere in z. At differentiability all active slopes h_H(u) must coincide (one-sided directional derivatives bound any active slope), hence unique u by strict monotonicity. Conditional Z density yields unique U_H almost surely. Tangential fBM independent of entire normal coordinate, so conditional on U_H, tangent value has second moment U_H^{2H} (any tangent unit coordinate standard fBM); hence b=E U_H^{2H}. For Brownian H=.5 maximum law |N(0,1)| and arcsine argmax mean1/2 give coefficient1/4, exact prior check. For any H∈(0,1), at two distinct positive fixed times fBM has nonsingular 2×2 covariance of samples: equality in Cauchy would imply perfect linear dependence, but variance of independent last-time innovation positive via Mandelbrot–Van Ness. Thus independent coordinate two planar position vectors jointly nonsingular Gaussian, determinant nonzero almost surely; hull area>0. This proves coefficient positive. No explicit H prefactor numerical claims.

## Scope and status

The leading Lipschitz source result is separate candidate. This is a clean curvature expansion for C² with selfsimilar isotropic finite-second-supremum moment; no higher-order terms, stable infinite-moment paths, arbitrary Lipschitz curvature expansion, or general nonsymmetric path law claimed. The new connection is spectral heat loss with planar projected hull functionals, including topological second coefficient for nonconvex/hole domains. Prior Brownian coefficient, Cauchy geometric identities and earlier isotropic hull formulas credited. Independent cold audits and further priority gate needed before publication.
