# Exact whole-space classification of bounded positive FKPP steady states with an asymptotic Hardy potential

Candidate for independent mathematical and prior review, 27 December 2026. No external publication by author. Not an extension to the geometric perforated-domain Question 4.6.

## 1. Source, scope and theorem

Luca Rossi and Oliver Tough, *Sharp dimension threshold for unique FKPP steady states and BBM recurrence*, arXiv:2610.17121v1, posted 12 October 2026, https://arxiv.org/html/2610.17121v1, §4 Eq(47)–(49), Theorem 4.1 and Question 4.5, directly checked. They consider
\[
 \Delta u+V(x)u=u^{1+\ell}quad(x\in\mathbb R^d),\qquad
 V\in L^\infty,\quad V(x)=c|x|^{-2}+o(|x|^{-2-\epsilon}).
\]
For \ell>0, d>2+4/\ell, they prove infinitely many bounded positive solutions for c_0<c<H, where H=((d−2)/2)^2 and c_0=H−(√H−2/\ell)^2. They construct a maximal solution with order r^−2/\ell, a family with coefficient κ>0 and exponent a^*=−√H+√(H−c), and when the linear spectral bottom is negative, a minimal solution with order r^(−√H−√(H−c)). Question 4.5 explicitly asks whether these exhaust all solutions. Remark 4.4 describes a double transition for capped Hardy potentials in the quadratic case, leaving the upper critical equality unclassified. Their Theorem 4.3 handles the quadratic lower regime and super-Hardy uniqueness with extra hypotheses. We answer Question 4.5 and extend to both critical boundaries and every ℓ under the same decay hypothesis.

Set p=1+ℓ, β=2/ℓ, h=(d−2)/2, A=d−2−2β=2(h−β)>0, H=h², c_0=β(d−2−β)=H−(h−β)^2. Assume d>2+4/ℓ, any real c, V real bounded measurable, with |V(x)−c/r²|≤C r^−(2+ε) outside a ball, an equivalent existential decay hypothesis to the source: a bound for some ε>0 implies the little-o condition for any smaller positive exponent, and conversely. Let λ=inf spectrum of −Δ−V on H¹(R^d), equivalently the self-adjoint generalized principal eigenvalue, and write a_±=−h±√(H−c) when c≤H. We classify real bounded positive weak solutions (local W^{2,q}, all finite q, by elliptic regularity).

**Theorem.**
1. If c≤c_0, there is no positive bounded solution when λ≥0, and exactly one when λ<0. In the latter case u(x)∼K r^{a_-}, K>0, uniformly in direction.
2. If c_0<c<H, there is exactly one large solution u_L∼(c−c_0)^{1/ℓ}r^−β; for each κ>0 exactly one u_κ∼κ r^{a_+}; and exactly one fast solution u_F∼K r^{a_-}, K>0, if λ<0 (none if λ≥0). These exhaust all positive bounded solutions. In particular the source family is exhaustive and its maximal/minimal order statements have true equivalents.
3. If c=H, there is exactly one large solution with the same formula, and for each κ>0 exactly one u_κ∼κ r^−h log r. There is exactly one fast solution u_F∼K r^−h, K>0, iff λ<0 (none otherwise). These exhaust all solutions. For example the capped Hardy potential V=min(H r^−2,1) has λ=0 and uncountably many solutions, resolving the omitted upper critical endpoint in the source example.
4. If c>H, there is exactly one positive bounded solution, the large branch u_L∼(c−c_0)^{1/ℓ} r^−β.

Here all equivalents are uniform in angular variable. For the source's nondegenerate intermediate regime, existence of its branches is already Theorem 4.1; we give direct constructions including critical and lower/supercritical extensions. The proof also identifies order: u_L is maximal; u_F (when it exists) is minimal; the u_κ are strictly ordered by κ. In any regime V→0 implies λ≤0 via far-away trial functions, and Hardy's inequality yields λ=0 for V≤H/r² everywhere.

Mandatory related prior: Marie-Françoise Bidaut-Véron and Huyuan Chen, arXiv:2410.11659v2, *J. Differential Equations* 473 (2026), 114390, DOI 10.1016/j.jde.2026.114390, §2 Theorems 2.2(ii), 2.3(ii), and 2.5(ii), already classify ALL homogeneous exterior profiles, including the critical logarithmic profile, upon taking their p-Laplacian exponent p=2, weight θ=0, absorption exponent q=1+ℓ, and Hardy coefficient μ=−c. This explicitly covers the exact Hardy tail case of the local asymptotic classification here. Cîrstea–Fărcăşeanu arXiv:2009.00157 likewise studies exact punctured-space models. These precedents were identified by independent prior review and substantially limit novelty: the distinct scope here is global bounded nonsingular entire solutions for arbitrary quantitatively asymptotic (including nonradial) perturbations of the Hardy potential, exact spectral-bottom criterion, number and ordering of global solutions, and exhaustiveness of Rossi–Tough's actual family. No claim of first appearance of ANY exact homogeneous profile, including the critical logarithm.

Prior caveat: Florica C. Cîrstea, *A Complete Classification of the Isolated Singularities for Nonlinear Elliptic Equations with Inverse Square Potentials*, Memoirs AMS 227(1068), 2014, author preprint https://talus.maths.usyd.edu.au/u/pubs/publist/preprints/2011/cirstea-11.html, already classifies isolated singularities for exact inverse-square potential with regularly varying weighted absorption. Kelvin transformation maps the EXACT exterior radial potential case to such a punctured-domain problem, with absorption weight |y|^{(d−2)ℓ−4}. Therefore substantial local exact-potential profile prior exists and is mandatory credit; this is not a first appearance of power/logarithmic Hardy profiles or Emden–Fowler analysis. Direct full author PDF URL gave service-outage when opened; indexed excerpts confirm exact inverse-square coefficient (their linear potential assumption), not arbitrary angular perturbation. The present global result concerns every bounded, possibly nonradial perturbation of the linear Hardy coefficient by O(r^−2−ε), existence/uniqueness of global solutions and exhaustiveness of Rossi–Tough's actual family. Current exact source is new enough that prior checks are limited: live GitHub exact arXiv ID returned no files; indexed targeted author/Question4.5 and specialty domain searches found no exact answer. No guarantee of priority; prior independent review should inspect Cîrstea and relevant exterior absorption literature. Do not claim the exact Hardy model as new.

## 2. Universal decay bound and uniform cylinder compactness

Write r=|x|. For |x_0|=R large let U(y)=R^β u(x_0+Ry) on |y|<1/2. Then ΔU+W(y)U=U^p, with |W| uniformly bounded because R²V=O(1) there and β(p−1)=2. The radial blow-up barrier F(y)=K(1−4|y|²)^−β satisfies ΔF+WF≤F^p when K is sufficiently large, uniformly in W: its first and second derivatives yield ΔF≤C K (1−4|y|²)^−β−2, and F^p has exactly exponent β+2. Comparison holds by maximum ratio: on a compact subball approaching the boundary F eventually exceeds U, and if maximum U/F>1 attained in the interior, the equation and positive power imply contradiction. Formally use weak comparison on the bounded positive component or the ratio divergence identity from §5. Thus U(0)≤K and u(x)≤C r^−β. This does not need uniform bounds on u other than its boundedness on the individual ball. Local elliptic W^{2,q} estimates for bounded RHS ensure the argument for measurable V.

Put t=log r, ω=x/r and v(t,ω)=r^βu(rω). Let a=c−c_0 and e(t,ω)=e^{2t}V(e^tω)−c=O(e^−εt). Then
\[
 v_{tt}+A v_t+\Delta_{\mathbb S^{d-1}}v+a v-v^p+e(t,\omega)v=0.\tag{2}
\]
The decay bound makes v uniformly bounded for large t. Interior W^{2,q} bounds on fixed cylinder slabs, using smooth coefficients of principal operator and bounded drift/zeroth-order terms, yield uniform C^{1,α} bounds and precompactness in C¹ on smaller slabs (choose q>d). No derivatives of V are used. Cylinder translates along t→∞ have subsequences converging C¹_loc to bounded nonnegative solutions on the full cylinder of the limiting unperturbed equation, weakly and then classically. Harnack on fixed slab chains for (2), viewed as a linear uniformly elliptic equation with bounded coefficient a−v^{p−1}+e and bounded drift, gives
\[
  \sup_{\omega}v(t,\omega)\le C m(t),\qquad
 m(t)=\fint_{\mathbb S^{d-1}}v(t,\omega)d\omega>0,
\]
and local-in-t comparable sup/inf bounds on any slab of fixed width, uniform over sufficiently large t. These also apply to normalized translates by positive m(t).

## 3. Dissipation on cylinder and the large branch

Define the bounded energy
\[
 E(t)=\int_{\mathbb S^{d-1}}
 [\tfrac12 v_t^2-\tfrac12|\nabla_\omega v|²+
 \tfrac a2 v²-v^{p+1}/(p+1)]d\omega.
\]
The signs are important: this is an elliptic cylinder energy, not a parabolic energy. Integrating (2) against v_t gives
\[
 E'(t)=-A\int v_t²-\int e v v_t.
\]
Local W^{2,q} guarantees this identity in the absolutely continuous sense; angular integration by parts is valid and e itself is not differentiated. The error is absolutely integrable by bounded v, v_t and exponential e. Since A>0 and E bounded, E has a finite limit and ∫_T^∞∫v_t²<∞. Any cylinder translated limit consequently is independent of t. Its nonnegative angular function w solves Δ_S w+a w−w^p=0. If nonzero it is strictly positive by strong maximum principle (linear equation with bounded coeff.). At maximum, w^p−a w≤0; at minimum, w^p−a w≥0. Hence a>0 and w≡a^{1/ℓ}. For a≤0 only zero. When a>0 the two possible limits are constants 0 and a^{1/ℓ}; the continuous scalar mean m(t) cannot accumulate at both without accumulating at an intermediate number, contradicting compactness and classification of every translate limit. Consequently
\[
 v(t,\cdot)\to 0\quad\text{or}\quad a^{1/\ell},
\]
uniformly, with the second possibility only when a>0. A large solution therefore has the stated exact profile.

## 4. Zero branch: scalar ODE and exclusion of angular modes

Suppose v→0. Integrate (2) over sphere to get
\[
 m''+A m'+a m=q(t)m,\quad
 q(t)=\frac{\fint(v^p-e v)}{m}.
\]
By uniform v→0, q→0. We first show exponential decay of m.

For a>0 the roots of z²+Az+a have strictly negative real parts, regardless of sign of H−c. Write the first-order vector Y=(m,m'), Y'=M Y+R(t)Y with R only entry q and ||R||→0. There are C,γ>0 with ||e^{sM}||≤C e^−γs for s≥0, including repeated roots (polynomial factor absorbed by decreasing γ). Duhamel and Gronwall on [T,∞), with C sup_{t≥T}|q|<γ/2, give ||Y(t)||≤C||Y(T)||e^−γ(t−T)/2.

For a≤0 use positivity and Harnack-free scalar bound:
\[
 m''+A m'=-a m+\fint v^p-\fint e v\ge -C e^{-\epsilon t}m\ge -C' e^{-\epsilon t}.
\]
Integrate factor e^{At} from T. Then m'(t)≥−C'' e^−δt for any fixed 0<δ<min(A,ε), including equal A,ε. Since m(t)→0, integrate this lower bound to infinity to obtain m(t)≤C'''e^−δt. The slab Harnack bound gives sup v(t)≤C m(t). Thus in all cases the definition of q yields |q(t)|≤C e^−ηt for some η>0.

Set Z=e^{At/2}m, D²=H−c (possibly negative); the exact equation is
\[
 Z''=(H-c+q(t))Z.\tag{3}
\]
If c>H, eventual Z''≤−δ Z with δ>0 and Z>0 is impossible: Z' strictly decreasing; if it ever becomes negative Z crosses zero, otherwise Z nondecreasing implies Z''≤−δ Z(T)<0 and again its derivative becomes negative. Thus no zero branch for c>H.

When c<H put D=√(H−c)>0. Construct the two scalar independent solutions explicitly on large t rather than assume asymptotic ODE theory. The integral equation
\[
 z_-(t)=e^{-Dt}+\int_t^\infty\frac{\sinh(D(s-t))}{D}q(s)z_-(s)ds
\]
is a contraction on the weighted sup space norm sup e^{Dt}|z(t)| for t≥T large (bound kernel by e^{D(s−t)}/(2D), integrate |q|). Its unique solution has z_-=e^−Dt(1+O(e^−ηt)); differentiating the convergent integral verifies (3). For larger T it is strictly positive. Reduction of order gives z_+=2D z_-(t)∫_T^t z_-(s)^−2 ds=e^{Dt}(1+o(1)) (ratio integral ∼e^{2Dt}/(2D) by elementary squeezing). Every nonzero solution is their linear combination. Positivity of Z makes its dominant coefficient positive, so m∼K e^{σt} with σ=−A/2±D. For a≤0 the larger σ≥0 conflicts with m→0; only smaller root allowed. For a>0,c<H both roots are negative.

When c=H, use contraction z_0(t)=1+∫_t^∞(s−t)q(s)z_0(s)ds on bounded continuous functions (or bounded measurable with resulting C¹), giving z_0=1+O(e^−ηt), positive for large T. Reduction of order gives z_1=z_0(t)∫_T^t z_0(s)^−2 ds=t+O(1). Thus a positive solution has either Z∼K t or Z∼K, K>0, and m∼K t e^−At/2 or K e^−At/2.

Recover angular uniformity rigorously. Along arbitrary t_n→∞ normalize v_n(s,ω)=v(t_n+s,ω)/m(t_n). Slab Harnack and the scalar asymptotic already proved bound these on every compact s interval. They solve the linear equation with coefficient a−v(t_n+s,ω)^ℓ+e(t_n+s,ω)→a uniformly on compact slabs. Extract C¹_loc to a nonnegative full-cylinder solution z of z_ss+A z_s+Δ_S z+a z=0. Its mean is exactly e^{σs}, σ being the appropriate scalar root (at critical σ=−A/2; the ratio (t_n+s)/t_n→1 cancels logarithm). For each nonconstant real spherical harmonic Y_j, eigenvalue ν_j>0 of −Δ_S, coefficient b_j(s)=average(zY_j) satisfies the ODE b_j''+A b_j'+(a−ν_j)b_j=0. Positivity gives |b_j(s)|≤||Y_j||∞ e^{σs} for ALL real s. Its two roots are −A/2±√(H−c+ν_j), strictly outside the interval containing σ. Hence both exponential coefficients must vanish, one via s→+∞ and the other via s→−∞. Completeness of spherical harmonics yields z(s,ω)=e^{σs}. In particular every normalized subsequence at s=0 tends uniformly to 1. This proves all the claimed scalar equivalents uniformly in angle, with no radial symmetry assumption. Translating back from v to u gives exponent σ−β=−h±D, and critical log factor t=log r.

## 5. Uniqueness, ordering and the fast branch obstruction

For positive solutions u,w define z=u/w, smooth enough locally for the weak identity
\[
 \operatorname{div}(w²\nabla z)=u w(u^\ell-w^\ell).\tag{4}
\]
The formula follows by cancellation of linear potential. On any bounded component of {z>1}, the right side is positive, so positive-part testing gives comparison against a supersolution as well. Equivalently if ratio at infinity ≤1, compare u against (1+δ)w (a supersolution, strictly so where positive) on sufficiently large balls and let δ↓0. Testing with (u/w−(1+δ))_+ supported inside a ball proves the assertion without a pointwise second derivative of V. Therefore any pair with equivalent asymptotic profiles of equal coefficients coincide. This gives uniqueness for the large branch and each positive κ family coefficient, and ordering for unequal powers/coefficient. Strong maximum principle for the difference of two ordered distinct solutions gives strict ordering everywhere.

Two putative fast solutions may have different K>0. Their ratio is uniformly bounded globally by positivity, continuity and comparability of the tail. Test (4) against χ²(z−1)_+, χ compact smooth, then Young's inequality gives
\[
 \tfrac12\int\chi² w²|\nabla(z−1)_+|²+
 \int\chi² u w(u^\ell-w^\ell)(z−1)_+
 \le 2\int w²(z−1)_+²|\nabla\chi|².
\]
For c<H, take χ=1 on B_R, zero outside B_{2R}, |∇χ|≤C/R. Right side≤C R^{d−2+2a_-}=C R^{−2D}→0. For c=H fast branch use logarithmic cutoff χ=1 for r≤R, 0 for r≥R², |∇χ|≤C/(r log R); then w²≤C r^−2h and tail integral≤C/(log R)²∫_R^{R²}dr/r=O(1/log R). Smooth approximations of these cutoffs preserve estimate. Local positive integrand forces z≤1; reverse roles proves equality. 

If λ≥0, a fast solution is impossible. Test its equation with χ²u; the exact ground-state energy rearrangement is
\[
 \int (|\nabla(\chi u)|²-V(\chi u)²)+\int\chi²u^{\ell+2}
 =\int u²|\nabla\chi|².
\]
The first term is nonnegative by λ≥0; using the same ordinary or logarithmic cutoff, right side→0 contradicts local positive absorption. No global H¹ assumption on u required. Conversely fast existence when λ<0 is proved next.

## 6. Existence mechanisms

We use standard scalar ordered sub/supersolution iteration on bounded balls with bounded V: choose a constant shift so reaction V u−u^p+Mu increasing on the bounded range, solve Dirichlet (−Δ+M) successively between barriers, monotone convergence; exhaust balls with boundary values chosen between barriers, elliptic compactness on each fixed interior subball, and retain globally the ordered bounds. A nonzero nonnegative subsolution gives positive global solution by strong maximum principle. All barriers below are locally W^{1,∞}, piecewise smooth radial; distributional jumps at a join contribute Δ mass of sign new radial derivative minus old derivative, as stated. They satisfy subsolution Δu+Vu−u^p≥0 or supersolution ≤0. Supersolution comparisons rely on logistic quotient monotonicity or monotone iteration, not on sign V.

### 6a. Every large branch a>0

Take t>T large with a+e≥a/2, choose 0<k<(a/2)^{1/ℓ} and 0<δ<A. Cylinder subsolution v_-(t)=k[1−exp(−δ(t−T))]_+ for t≥T, zero below. On t>T,
v_-''+A v_-'=kδ(A−δ)e^−δ(t−T)≥0 and (a+e)v_−−v_-^p≥0. At T, derivative jumps upward. Thus u_-=r^−β v_- is global subsolution, nonzero with v_-→k. A sufficiently large global constant supersolution dominates it. Iteration yields u≥u_-, hence by §3 its scaled limit is a^{1/ℓ}, not zero. This works for every c>c_0, including c>H. Uniqueness already shown. For c>H, no other branch is possible by §4, giving full uniqueness.

### 6b. Fast existence when λ<0, all c≤H

Put a_f=a_- (equals −h for c=H) and g(s)=s²+(d−2)s+c. Choose 0<δ<ε and also δ<|a_f|. Then g(a_f)=0, g(a_f−δ)>0 even at the double root. For a sufficiently large radius R consider
\[
 W(r)=C r^{a_f}[1-\tfrac12(R/r)^\delta],\quad r≥R.
\]
It is positive, with derivative at R of sign a_f/2+δ/2<0. Its linear residual ΔW+c/r² W=−(C/2)R^δ g(a_f−δ)r^{a_f−δ−2}. Perturbation |(V−c/r²)W|≤C C_0 r^{a_f−2−ε}; choose R large so this is dominated for all r≥R, because δ<ε. Thus W is exterior supersolution. Patch it as constant W(R) on B_R; derivative jump downward; choose C large enough that W(R)^ℓ≥||V_+||∞ for interior supersolution. Since λ<0, a large ball has negative first Dirichlet eigenvalue of −Δ−V by compactly supported Rayleigh test. Its positive normalized eigenfunction φ extends by zero to a global subsolution after sufficiently small scaling (outward derivative nonpositive and jump at its boundary upward; weak extension uses Hopf or nonpositive outward derivative). More explicitly the equation gives Δ(τφ)+Vτφ−(τφ)^p=−λ_ball τφ−(τφ)^p≥0 inside; zero extension contributes nonnegative boundary measure. Scale below W on that bounded ball. Iteration yields positive u≤W. The classification in §4 forces fast branch, because W=O(r^{a_f}) excludes all slower equivalents, including the log case. This proves existence and uniqueness iff λ<0 without extra regularity. The same construction applies below c_0, where no other asymptotic profile exists.

### 6c. Intermediate c_0<c<H, prescribed coefficients

Existence for every κ>0 is already Rossi–Tough Theorem 4.1(iii); include a concise direct barrier construction to verify the exact assumptions. Let s=a_+<−β, a_f<s. Choose 0<δ<min(ε,s−a_f,−ℓ s−2); thus g(s−δ)<0 and r^{s−δ−2} dominates r^{ps}. For exterior r≥R, use upper W_+=κ r^s+C r^{s−δ}, lower W_-=(κ r^s−C r^{s−δ})_+ (zero inside its crossing radius r_C=(C/κ)^{1/δ}). Upper residual under Δ+c/r² is negative C g(s−δ)r^{s−δ−2}; choose R sufficiently large and C≥κ to dominate the perturbation (both terms), and increase C for the constant patch at R to dominate ||V_+||∞. Derivative at R strictly negative. Lower residual is positive C|g(s−δ)|r^{s−δ−2}, dominating both potential perturbation bounded by C_0 κ r^{s−2−ε} where W_->0 and nonlinear absorption ≤κ^p r^{ps}, for large crossing radius r_C from our δ choices. At crossing derivative jumps upward. The lower is zero inside r_C≥R and lies below upper everywhere. Iteration supplies u_κ, squeezed to κ r^s. Section 5 proves uniqueness and strict ordering. This recovers prior existence, not a first claim.

### 6d. Exact c=H upper critical log family

This is the endpoint counterpart of 6c under general asymptotic V; the exact homogeneous exterior critical logarithmic profile is established prior by Bidaut-Véron–Chen as credited above. In exterior write u=r^−h F(t), t=log r, then
\[
 (\Delta+V)u-u^p=r^{-h-2}[F''+e(t,\omega)F-e^{-(h\ell-2)t}F^p]
\]
for radial F. Note hℓ−2>0 by dimension hypothesis. Given κ>0 choose T large, C≥κ and
F_+(t)=κt+C√t for t≥T,
F_-(t)=(κt−C√t)_+ for t≥T, zero inside its crossing t_C=(C/κ)^2≥T.
For upper, F_+''=−C/(4t^{3/2}); exponential e times F_+ is smaller than C/(4t^{3/2}) for all large t uniformly C≥κ. Absorption helps. For lower on t≥t_C, F_-''=C/(4t^{3/2}), dominating |e|κt and exp(−(hℓ−2)t)(κt)^p as C→∞ and t_C→∞. At crossing F_-'=κ/2>0 so derivative of u jumps upward. At r=e^T derivative of U_+=r^−h F_+ has sign F_+'−hF_+<0 for T large (each term separately). Patch U_+ constant inside, increase C so interior is supersolution. U_- zero inside crossing lies below U_+. Iteration supplies positive global u_κ squeezed to κ r^−h log r. Distinct κ branches and uniqueness follow from §5. Fast branch iff λ<0 by §§5,6b, and large by §6a. Complete exact upper critical classification.

## 7. Scope, references and remaining questions

Exact source https://arxiv.org/html/2610.17121v1 §4 Question4.5 lines1075–1077, Theorem4.1 Eq47–49. This resolves exhaustiveness for actual asymptotic Hardy V, not only radially symmetric or exterior exact homogeneous V. Source Theorem4.1 existence credited, source Theorem4.3 quadratic phase portions credited. Cîrstea 2014 Memoirs AMS 227(1068) exact inverse-square weighted absorption local classification and Cîrstea–Fărcăşeanu arXiv:2009.00157 exact punctured model are substantial prior; explicitly credit Bidaut-Véron–Chen arXiv:2410.11659v2 / JDE 473 114390, Theorems 2.2(ii), 2.3(ii), 2.5(ii) for all exact homogeneous exterior profiles, including critical logarithmic. Current proof uses global bounded solutions and asymptotically radial linear potential with exponentially decaying cylinder error, plus global coefficient uniqueness and endpoint constructions. No claim of first discovery of singular profiles, no priority guarantee. Independent prior review identified the exact homogeneous precedents above; priority for the nonhomogeneous global extension remains provisional. Source Question4.6 about perforated domains and geometric generalization is not answered. No time-dependent convergence, physical experiment, or external submission claim. The theorem relies on strict dimensional inequality and quantitative O(r^−2−ε); no claim when d=2+4/ℓ, or only o(r^-2), where asymptotic integration can change logarithmic factors.
