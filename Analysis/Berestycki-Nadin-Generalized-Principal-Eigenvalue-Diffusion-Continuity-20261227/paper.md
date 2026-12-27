# Generalized principal eigenvalues in heterogeneous KPP media: full coefficient Lipschitz continuity by scalar normalization

Two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); no claim of established priority or external review.

## 1. Primary source and precise question
Henri Berestycki and Grégoire Nadin, *Spreading speeds for one-dimensional monostable reaction-diffusion equations*, J. Math. Phys. 53, 115619 (2012), DOI10.1063/1.4764932; author PDF https://www.idpoisson.fr/nadin/bn1.pdf and arXiv:1603.00430, https://arxiv.org/pdf/1603.00430 . In §3.2 immediately after Proposition 3.3, printed p14, they explicitly state that continuity of their generalized principal eigenvalues in the diffusion coefficient a remains open. Definition2.1 equations (10)–(13) give the exact two quantities. Proposition3.3 treats fixed a and varying drift and potential. Their Eq(14) defines limiting eigenvalues at infinity, Eq(15) defines variational lower and upper bounds on KPP spreading speeds; Theorem2.1 bounds physical spreading with these quantities. The question asked immediately after Thm2.1 about equality of the bounds with actual speeds is separate; we do not claim that equality in general.

We answer the precise diffusion-coefficient question in stronger locally Lipschitz form, jointly in all three coefficients, uniformly in the half-line endpoint and with tail-norm stability. This follows from scalar division and a monotone implicit spectral root; no a priori bound on second derivatives of approximate eigenfunctions is needed. Fixed-diffusion Lipschitz ingredient is exactly the existing Proposition3.3, credited; to avoid quantitative concerns with its stated constant after a potential shift, an elementary independent power-test estimate is included. No new claim on that power-test mechanism.

Live GitHub repository blakestone-x/math default-branch exact query 1603.00430 no results before investment. Direct exact and broad current literature queries for generalized principal eigenvalue diffusion continuity Berestycki–Nadin and Proposition3.3; targeted indexed certXiv/WRS/Hexagon/AIProofWatch/aiXiv/LeftToSolve searches found the original source and adjacent periodic/cooperative/general eigenvalue literature, but no matching uniform result for these exact two subexponential test function definitions. Full specialty catalog not certified; no settled priority.

## 2. Definitions and theorem
For interval J=(R,∞), R∈R, use exact source A_R: φ∈C¹([R,∞))∩C²((R,∞)), φ>0 on [R,∞), φ'/φ bounded on J, and lim_{x→∞}logφ(x)/x=0. For R=−∞ use φ∈C²(R), φ>0, bounded φ'/φ, lim_{|x|→∞}logφ(x)/x=0, as in source Eq13. Let L=a(x)∂²+q(x)∂+c(x), all continuous bounded, with 0<a_0≤a(x)≤a_1<∞. The lower and upper generalized values are
\[
 \ell_-(L,J)=\sup\{λ:∃φ∈A_R,\ Lφ≥λφ\},\quad
 \ell_+(L,J)=\inf\{λ:∃φ∈A_R,\ Lφ≤λφ\}.
\]
Source Proposition3.1 gives ell_-≤ell_+, including whole line by restriction. Constant test function gives inf_J c≤ell_-≤ell_+≤sup_J c, so both finite.

For any two coefficient triples (a,q,c),(ã,q̃,c̃) with common bounds a_0≤a,ã≤a_1, |q|,|q̃|≤Q, |c|,|c̃|≤C_0, there is K=K(a_0,a_1,Q,C_0)<∞ such that for either sign and every R∈R∪{−∞},
\[
 |\ell_\pm(L,J)-\ell_\pm(\widetilde L,J)| ≤ K (||a-ã||_{∞,J}+||q-q̃||_{∞,J}+||c-c̃||_{∞,J}).
\]
All constants independent of R, domain translations, derivatives, coefficient moduli of continuity, existence of exact eigenfunctions, or periodic/ergodic structure. The result holds for exactly the original test function constraints. Source Proposition3.1 is enough to ensure boundedness; no nonlinear PDE conclusion is required for this theorem.

## 3. The monotone spectral root that removes the variable leading coefficient
For each L and candidate spectral parameter λ define the unit-leading-coefficient operator
\[
 P_λ=∂²+(q/a)∂+(c−λ)/a,
 \qquad F_\pm(λ)=\ell_\pm(P_λ,J).
\]
Because 1/a_1≤1/a(x)≤1/a_0, for λ'>λ,
\[
 P_λ−(λ'−λ)/a_0≤ P_{λ'}≤ P_λ−(λ'−λ)/a_1
\]
where ordering concerns only the zeroth-order potential. Both ell are monotone nondecreasing under potential increase, directly from the test-function definitions (sup/greater case enlarges admissible λ for given φ; inf/less case likewise decreases values when potential decreases), and exact constant shift holds for both. Thus
\[
 −(λ'−λ)/a_0 ≤F_\pm(λ')−F_\pm(λ)≤−(λ'−λ)/a_1.
\]
Consequently F is continuous strictly decreasing, with limits +∞ and −∞ as λ→−∞,+∞ respectively. There exists a unique zero.

This zero is exactly the corresponding original ell value, including when supremum/infimum not attained. For lower ell, Lφ≥λφ is precisely P_λφ≥0. If F_-(λ)>0 then there exists φ with P_λφ≥νφ for some ν>0 by the supremum definition, implying original λ admissible. If F_-(λ)<0 then no φ can satisfy P_λφ≥0. Monotonicity and the unique root prove equality as sup. For upper ell, Lφ≤λφ is precisely P_λφ≤0; if F_+(λ)<0 then exists test with negative ν, so original λ admissible, while F_+(λ)>0 precludes it. Inf equals the zero. If F=0 no assumption about an attaining test is made or needed.

This implicit root is the main new bridge: changes in a only modify drift and potential in the normalized operator, while the root variable has globally controlled nonzero monotone slope.

## 4. Uniform normalized Lipschitz estimate without a sign restriction on potentials
For completeness reconstruct fixed unit-diffusivity estimate for arbitrary J with exact A_R. Let P=∂²+b∂+v and P'=∂²+b'∂+v' with sup |v|,|v'|≤M. Set d=||b-b'||∞, e=||v-v'||∞. If d=0 zeroth order monotonicity gives difference ≤e. If 0<d≤1/2, choose any lower approximate test φ>0 with Pφ≥λφ and λ within ε∈(0,1) of lower value. Let θ=1+d and ψ=φ^θ; every condition in A_R is preserved (bounded log derivative multiplied by θ, normalized logarithmic growth multiplied, no new endpoint zero). With r=φ'/φ,
\[
 P'ψ/ψ=θ Pφ/φ+(v'−θ v)+θ(b'−b)r+θ(θ−1)r².
\]
The last two terms are bounded below by −θ d²/[4(θ−1)]=−θ d/4. Therefore P'ψ/ψ≥λ−d|λ|−e−dM−θ d/4. Since |λ|≤M+1, let ε↓0 and interchange operators to conclude |ell_-(P')−ell_-(P)|≤(2M+2)d+e. The upper proof uses approximate test Pφ≤λφ, |λ|≤M+1, with θ=1−d>0; the same identity's last two terms are bounded ABOVE by θd²/[4(1−θ)]=θd/4. Obtain |ell_+(P')−ell_+(P)|≤(2M+2)d+e after interchanging. When d>1/2, trivial bound by 2M≤4Md covers it. Thus with K_0=4M+2,
\[
 |ell_\pm(P')−ell_\pm(P)|≤K_0||b-b'||_∞+||v-v'||_∞ .
\]
This elementary proof is the same power-test mechanism as source Proposition3.3; it handles whole line as well and avoids any appeal to source's particular sign-shift quantitative constant.

## 5. Joint all-coefficient stability
Let λ=ell_±(L,J), λ̃=ell_±(L̃,J). Both have |λ|,|λ̃|≤C_0 by constant-test and source comparison. Evaluate normalized operators at common λ. Explicit coefficient bounds:
\[
 ||q/a−q̃/ã||≤a_0^{-1}||q−q̃||+Q a_0^{-2}||a−ã||,
\]
\[
 ||(c−λ)/a−(c̃−λ)/ã||≤a_0^{-1}||c−c̃||+2 C_0 a_0^{-2}||a−ã||,
\]
and each potential bounded by M=2 C_0/a_0. Since F(λ)=0, the unit-diffusivity estimate bounds |F̃(λ)| by K_0 times the first difference plus the second. The lower magnitude on root slope for F̃ gives |λ−λ̃|≤a_1 |F̃(λ)|. These prove the full joint result, for instance with separate coefficients a_1(K_0Q+2C_0)/a_0², a_1K_0/a_0, a_1/a_0 respectively. No local smoothness scale or hidden regularity.

Note that when q=c=0 both generalized eigenvalues vanish and the derived coefficient bound is consistent; no artificial positive potential shift. Multiplication by an arbitrary positive function a, bounded above/below, is a reweighting of the pointwise inequalities only, not a claim of conjugate evolution generators or invariant time dynamics.

## 6. Exact consequences for asymptotic effective Hamiltonians and spreading bounds
For p real, source Eq24 L_p=a∂²+(2pa+q)∂+(a p²+qp+c), with c=∂_u f(x,0). On any compact p range |p|≤P, the transformed triples have uniform coefficient bounds depending on P; differences of all three coefficients controlled by a constant times original triple differences on J. Apply the uniform theorem and take R→∞ to get
\[
 |H_\pm(p)-\widetilde H_\pm(p)|≤ K_P\lim_{R→∞}
 (||a-ã||_{∞,(R,∞)}+||q-q̃||_{∞,(R,∞)}+||c-c̃||_{∞,(R,∞)}).
\]
Monotone R-limit exists by definitions, as source Eq14. Uniform in |p|≤P. In particular eventual differences tending to zero imply exact equality of both H for every p, without asymptotic periodicity, source ergodicity, or any difference-derivative assumption. This subsumes the separate variable diffusion argument in source asymptotically almost periodic case. Similarly if all coefficients are perturbed uniformly by small amount, all H vary locally Lipschitz uniformly on compact p.

For any coefficient family obeying uniform upper bounds and source gap condition (9) with a common positive strict margin on the right tail, H_±(p)≥a positive constant uniformly in p by completing square in a p²+qp+c. Also H_±(p)≥a_0 p²−Q|p|−C_0 from constant test; H_±(p)≤a_1p²+Q|p|+C_0 by source comparison. Thus min_{p>0} H_±(−p)/p lies in a fixed compact subinterval of (0,∞), independent of small admissible perturbations. Uniform H control there gives the same tail-Lipschitz bound for the two source variational spreading speeds. This is continuity of those proven bounds, not of physical lower/upper spreading speeds unless a separate theorem establishes equality (e.g. source periodic, stationary ergodic and appropriate almost-periodic cases). The source's open sharpness question after Theorem2.1 is not addressed.

## 7. General mechanism beyond one dimension, carefully scoped
The scalar normalization and power-test argument is dimension-independent if the comparison definition uses any fixed class of positive C² functions invariant under positive powers, containing constants, with finite ordered lower and upper generalized values between potential bounds; e.g. any established comparable generalized eigenvalue pair for the same uniformly elliptic matrix A_0(x). For operators L=a(x) tr(A_0(x)D²)+q·∇+c, changing the positive scalar multiplier a is absorbed exactly as above. The power-test last term becomes θ(θ−1)∇logφ^T A_0∇logφ, controlled by common ellipticity. Direction-changing arbitrary matrix perturbations do not follow from this trick. No assertion here about boundary-specific generalized eigenvalue comparison or all possible definitions in higher dimension. The one-dimensional source question is completely answered with no such extra hypothesis beyond its original known comparison.
