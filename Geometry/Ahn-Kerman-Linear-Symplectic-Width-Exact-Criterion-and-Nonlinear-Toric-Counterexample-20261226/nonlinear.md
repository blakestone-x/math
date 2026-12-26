# Toric ellipsoids can have negative nonlinear Hamiltonian mean-width second variation: counterexample to Ahn–Kerman Conjecture 3.8

**Review status:** Independently checked by separate internal mathematical audit(s); original frozen source SHA256 `1f95ef8be98c49d43efdd5a5a5242e263f52a4a41ce1291596f21badd4737aad`. No external peer review or settled priority. The earlier linear J-invariant theorem (DOI 10.5281/zenodo.24574098) is distinct.

Internally audited proof, December 26, 2026. Sources: J. Ahn and E. Kerman, *On the symplectic capacity and mean width of convex bodies*, arXiv:2602.07220v1, https://arxiv.org/pdf/2602.07220, Conjecture3.8 printed pp6–7, published Contemporary Mathematics848(2026)179–191 DOI10.1090/conm/848/16946. The conjecture states that having globally minimal mean width over all symplectic images is equivalent to being toric after a unitary map. We disprove its substantial sufficiency direction using smooth strictly convex centrally symmetric toric ellipsoids and genuine compactly supported nonlinear Hamiltonian deformations, preserving central symmetry and strict convexity. No translation issue. Earlier Ahn–Kerman *Symplectic variations of convex bodies and the mean width*, arXiv:2311.02870 (current v3), https://arxiv.org/pdf/2311.02870, Theorem1.3 already proves toric bodies are critical for all smooth symplectic paths; Question1.8 p3 asks positive second variation, and notes its strict formulation false via a zero-direction planar example. We give genuinely negative second variation, stronger and distinct, and show instability on a dense open family of toric ellipsoid ratios. Their local linear minimum Theorem1.4 and conjectural global linear minimization are not challenged. Source's own non-toric Lagrangian bidisk and nonlinear width reduction examples distinct. Classical shape derivative of Gauss curvature and Hamiltonian geometry are credited; mean-width first variation agrees with source §2. Direct ordinary owner/title and Conj3.8 queries found source and no same toric nonlinear counterexample. A public DannyExperiments/Resolved-Open-Problems index lists an earlier global LINEAR theorem for J-invariant bodies; no overlap with nonlinear instability. Priority remains provisional, no accepted erratum or external review.

## 1. Statement

Use standard symplectic structure on C^n≈R^(2n), n≥2. For positive a_i define centered toric ellipsoid
[
 K(a)={z: sum_{i=1}^n a_i|z_i|^2le1}.
]
Fix a_3,...,a_n>0 arbitrarily (omit if n=2) and scale a_2=1. For every positive rational r=p/q>1 (p,q positive integers), there exists ε_r>0 such that for every a_1∈(r,r+ε_r), there is a smooth compactly supported autonomous Hamiltonian H with flow φ_t, satisfying
[
 left.rac{d}{dt}M(phi_t K(a))
ight|_{t=0}=0,qquad
 left.rac{d^2}{dt^2}M(phi_t K(a))
ight|_{t=0}<0.
]
For sufficiently small nonzero t these images are centrally symmetric, centered, smooth strictly convex, and have strictly smaller mean width than K(a). Consequently M_Symp(K)<M(K) although K is already toric. In particular in R⁴ the family (2+ε)|z_1|²+|z_2|²≤1 with every sufficiently small ε>0 is a counterexample to Conj3.8, and produces genuine negative second variation for Question1.8, not merely zero along translations. By interchanging coordinates, unstable axis ratios form a set containing a dense open subset of (0,∞). No claim every anisotropic toric body unstable or classification of global nonlinear minimizers.

## 2. First and second shape variations under an autonomous Hamiltonian

Let d=2n, J standard orthogonal complex structure, with symplectic form ω(v,w)=<Jv,w>. Take H real smooth compactly supported, X=J∇H its Hamiltonian vector field (i_X ω=−dH), complete flow φ_t, preserving ω and H itself. Let K have smooth boundary Σ with positive definite shape operator B=Dν restricted to tangent, ν outward unit normal, determinant κ=det B>0 the Gauss–Kronecker curvature. For small t assume K_t=φ_t(K) remains smooth strictly convex with positive curvature; this will be proved directly for our ellipsoids. Denote corresponding geometry by subscripts t. Mean width with source probability spherical measure is
 M(K_t)=2∫_{S^{d−1}}h_{K_t}(u)dσ(u).
For each u the support point is unique and has outward normal u, smooth in t,u by the inverse Gauss map (positive curvature). Differentiating its support value yields ∂_t h_{K_t}(u)=<X(x_t(u)),u>, since any variation of the maximizing boundary label is tangent and contributes zero. Change variable by Gauss map, whose Jacobian is κ_t, to get
[
 M'(t)=C_dint_{Sigma_t}kappa_t f_t,dS_t,qquad C_d=2/|S^{d-1}|,quad f_t=langle X,
u_t
angle.
]
On each oriented Σ_t put T_t=Jν_t, unit characteristic tangent vector. Then f_t=−T_t H. The crucial symplectic density identity is
 (iota_{T_t}dS_t=(omega^{n-1}/(n-1)!)|_{Sigma_t}.)
To verify choose positively oriented orthonormal frame (ν,Jν,e_2,Je_2,...,e_n,Je_n) at any boundary point, with remaining vectors in the J-invariant orthogonal complement of span(ν,Jν). Both sides evaluate1 on (e_2,Je_2,...), and vanish if a T argument occurs. Thus both differential forms agree. Since dH∧i_T dS=(T H)dS, we obtain
[
 M'(t)=-C_dint_{Sigma_t}kappa_t,dHwedgeomega^{n-1}/(n-1)! .
]
Pull to fixed Σ by φ_t. Both H and ω unchanged under pullback, orientation inherited from flow, leaving only the curvature factor varying:
[
 M''(0)=-C_dint_Sigma dotkappa,T H,dS
        =C_dint_Sigma f,dotkappa,dS ,
quad dotkappa=left.partial_t(kappa_tcircphi_t)
ight|_0.
	ag{1}
]
This exact material formula avoids a moving-area or moving-characteristic error. It holds not just at a critical body.

Also T is divergence-free on Σ: for an orthonormal tangent basis e_j, div_Σ(Jν)=Σ <J B e_j,e_j>=0, because projecting J to tangent is skew-adjoint while B symmetric. Integration by parts gives M'(0)=C_d ∫ H Tκ dS. Since every smooth boundary function can be extended to ambient smooth compact H via tubular coordinates, stationarity under every Hamiltonian is equivalent for such bodies to Tκ=0. This is a local first-variation criterion only; toric stationarity was already proved in source.

For clarity the material curvature derivative in (1) is
[
 dotkappa=-kappaoperatorname{tr}(B^{-1}
abla^2_Sigma f)
             -kappa(operatorname{tr}B)f
             +Ycdot
abla_Sigmakappa,qquad Y=X-f
u .
	ag{2}
]
Indeed for a pure normal deformation of speed f use local tangent coordinates: first fundamental metric g'=2 f b with b_{ij}=<D_iν,partial_j x>, normal derivative −∇_Σ f, and b'_{ij}=−(
abla^2_Sigma f)_{ij}+ f(B²)_{ij}. To see the last, differentiate b=<D_iν,partial_j x>: contribution of normal derivative gives −Hess, and derivative of ∂_j x=∂_j(fν) gives f<D_iν,D_jν>. Raising an index differentiates g^-1, subtracting 2f B², so shape-operator derivative B'=−Hess_Σ f−f B² as endomorphism. Determinant derivative κ tr(B^-1 B') gives first two terms. A tangential deformation is reparametrization to first order and hence adds Y·∇_Σκ to material derivative. All formulas are linear in instantaneous velocity and derivatives, so decompose general X. This establishes (2) with the outward-normal sign-checked convention (outward sphere expansion decreases curvature).

## 3. Ellipsoid geometry and an explicit near-resonant angular Hamiltonian

Let A positive diagonal real d×d matrix with each a_i repeated on the corresponding complex plane; set h=|Ax| at x∈Σ={x^TAx=1}. Here h denotes normal denominator, not support function. Then ν=Ax/h, B is the tangent projection of A divided by h. Its determinant is
 (kappa=det A/h^{d+1}.)
Indeed in an orthonormal frame with final vector ν, the determinant of the tangential compression of A equals det A times ν^T A^-1 ν, by the cofactor formula; here ν^T A^-1ν=(x^TAx)/h²=1/h². Since tangent dimension d−1 divide by h^(d−1). The ambient smooth extension (	ildekappa(x)=det A,|Ax|^{-d-1}) near Σ has gradient
 (
abla	ildekappa=-(d+1)kappa A²x/h²) on Σ, and tangential projection is ∇_Σκ.

Write z_i=r_i e^{iθ_i} away from axes. The field T=JAx/h is the angular vector ((1/h)sum a_ipartial_{	heta_i}). Curvature depends only on r_i, so Tκ=0 and M'(0)=0, also in agreement with Ahn–Kerman Theorem1.3.

Fix rational r=p/q>1 for the first coefficient and put a_1=r+ε,a_2=1, other a_i fixed. Choose integer angular frequency m=(2q,−2p,0,...,0), both entries even. Define
 H(x)=χ(r_1²,...,r_n²) cos(m·θ)
where χ is a fixed nonzero real smooth bump supported in a bounded region with r_1,r_2 bounded away from zero, chosen positive on a neighborhood of some boundary point of K(r,1,a_3,...). Such points exist with all radii positive; choose χ compact in a small box around their squared radii. H is globally smooth when extended zero where these radii approach zero, because angular factor only used away from axes; compact supported and even under x→−x by even m. Thus X=J∇H smooth compact, odd, and φ_t odd by uniqueness. All K_t centrally symmetric, with center0.

Let δ=m·a=2qε>0, β=m·a²=2q(r+ε)²−2p, which at ε=0 equals2q r(r−1)>0. Then explicitly
[
 f=-T H=rac{delta}{h}chisin(m·θ),qquad
 Xcdot A²x=-
abla Hcdot J A²x=etachisin(m·θ).
	ag{3}
]
Radial derivatives of H do not enter these angular products, even where bump varies. Since Y=X−fν is tangent, insert into gradient formula:
[
 Ycdot
abla_Sigmakappa
   =-rac{(d+1)kappa}{h²}
       [eta chisin(m·θ)-f,
ucdot A²x].
	ag{4}
]
Combining (3),(4) gives the exact tangential contribution to (1):
[
 f,Ycdot
abla_Sigmakappa
 =-rac{(d+1)kappadeltaeta}{h³}chi²sin²(m·θ)
   +rac{(d+1)kappa}{h²} f²(
ucdot A²x).
	ag{5}
]
The second term is O(δ²) uniformly for ε small. The normal terms of f dotκ in (2) are likewise O(δ²) pointwise and in integral: identify nearby Σ with fixed sphere by x=A^-1/2 u, all curvatures and inverse shape matrices bounded uniformly on compact family near ε=0, and by (3) the C² norm of f on these surfaces is O(δ) for fixed m,χ. Thus (1) becomes
[
 M''(0)=-C_d(d+1)deltaeta
       int_Sigma rac{kappa}{h³}chi²sin²(m·θ),dS+O(delta²).
	ag{6}
]
The integral tends, as ε→0, to a strictly positive finite value: smooth surface/geometry dependence, positive curvature, χ nonzero on open boundary neighborhood and angular sine not identically zero there. Also β→positive. Hence for all sufficiently small ε>0 the strictly negative term of order δ dominates, proving M''(0)<0. Note f not identically zero for these parameters, so the source Question1.8 non-tangency hypothesis itself holds.

## 4. Convexity, actual width reduction and dense open instability

For every chosen ε>0 the complete φ_t is a symplectomorphism, smooth and compactly supported as deformation from identity. On a fixed convex Euclidean ball containing K and all φ_tK for small |t|, the function F_t(x)=φ_{−t}(x)^T A φ_{−t}(x) converges in C² to x^TAx. Its Hessian is thus uniformly positive definite for small |t|. Since K_t={F_t≤1} and contained in that ball, any segment between two K_t points stays in ball and convexity of F_t implies it stays in K_t. Strict positivity of Hessian and nonzero boundary gradient (φ_{−t} diffeomorphic to original defining function) give smooth strongly convex positive-curvature boundary. So the differentiation assumed in §2 valid and width C² near t=0 by inverse Gauss map. As M'(0)=0 and M''(0)<0, Taylor implies M(K_t)<M(K) for every sufficiently small t≠0. Evenness of H ensures central symmetry as already shown.

For any rational r>1 this supplies an interval immediately above r of unstable ratios. Their union is open and dense in (1,∞): each nonempty open interval contains some rational r and hence a nonempty subinterval immediately above it contained in that open interval. Swapping the two complex planes and rescaling overall ellipsoid gives same result in (0,1). The union remains dense open in (0,∞) though ratio1 not asserted unstable. The construction works in every n≥2 with fixed additional positive coefficients. It is genuinely nonlinear: symplectic images have smaller width although the linear moment criterion holds for all toric K. No assertion about the optimum value or complete characterization of all nonlinear minimizers. The source's sufficiency direction is false, not merely unresolved, as checked in the accompanying independent internal audits.