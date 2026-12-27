# Weighted Gaussian diffusion: full essential-spectrum phase diagram, strict angular gap, critical Coulomb accumulation

Internally audited manuscript, 27 December 2026. Two independent mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. No hardware or external acceptance claim.

## 1. Exact source and priority

M. Bonnefont, A. Joulin and Y. Ma, Spectral gap for spherically symmetric log-concave probability measures, and beyond, JFA270 (2016)2456–2482, DOI10.1016/j.jfa.2016.02.007, arXiv1406.4621 https://arxiv.org/pdf/1406.4621, §5.3 Cor5.6 proves two-sided spectral-gap bounds for Gaussian weight 1/(1+|x|²), n≥2 and asymptotic 1/n in high dimension. Their weighted radial comparison Lemma5.4 and §5.3 radial drift are prior. This note proves a substantially different spectral structure theorem, not claiming their cited Bobkov–Ledoux weighted Poincaré question is still unanswered.

Same authors, A note on spectral gap and weighted Poincaré inequalities for some one-dimensional diffusions, ESAIM P&S20(2016)18–29, DOI10.1051/ps/2015019, arXiv1411.5982 https://arxiv.org/pdf/1411.5982, §2.2 Thm2.2 explicitly gives exact n=1 gap for weight 1/(1+b x²): 1−b if b<1/2 and 1/(4b) if b≥1/2. Their following remark p8 proves no gap when power p>1 near 1 (and hence all p>1 by weight monotonicity). Both are prior, not novel claims. We include in full diagram only with explicit credit, adding essential spectrum and Coulomb accumulation not present there, and independent nonattainment at the one-dimensional critical gap. Standard radial separation, one-dimensional Liouville change of variables, derivative intertwining and Coulomb eigenvalues are prior mechanisms. The distinct result is their uniform all-angular application to this weighted Gaussian family, exact global threshold count, and first eigenfunction classification.

## 2. Statement

Let μ_n be standard Gaussian probability in R^n, n≥1. Given b>0 and p≥0 put a_p(r)=(1+b r²)^{-p}, r=|x|. Let H_{n,b,p}=−μ_n^{-1}div(μ_n a_p∇) be the nonnegative self-adjoint operator defined by closure of the form ∫ a_p|∇f|² dμ_n on C_c∞. The zero eigenvalue is simple (constants).

(i) For all n,b, p<1 gives compact resolvent, positive attained spectral gap. For p=1, essential spectrum exactly [1/(4b),∞) and positive gap. For p>1, essential spectrum [0,∞), spectral gap zero (nonattained on mean-zero unit functions). In particular weighted Poincaré holds exactly for p≤1.

(ii) At p=1 and n≥2, every fixed spherical harmonic degree ℓ has infinitely many discrete eigenvalues below 1/(4b), accumulating there. The same happens in each parity sector when n=1,b<1/2. Let
 γ=(n−2+1/(2b))/(4√b).
In these cases γ>0. Counting all eigenvalues, with multiplicity, below 1/(4b)−δ, including zero if present, we obtain as δ↓0
 N_{n,b,1}(1/(4b)−δ) ~ γ^n/(n! δ^{n/2}).                (2.1)
For each fixed angular or parity sector with radial multiplicity one, k-th radial eigenvalue counted from its bottom obeys
 1/(4b)−λ_{ℓ,k} ~ γ²/(4 k²) as k→∞.
For n=1,b≥1/2, zero is the sole eigenvalue strictly below 1/(4b), by prior Thm2.2, and threshold itself is not an eigenvalue; the sharp gap is not attained. The n=1 gap value in both branches is prior.

(iii) For n≥2, p≤1, assume either n≥3 (all b), or n=2 and b p²≤2−p (in particular every b=1 and 0≤p≤1). Then the gap is strictly the simple radial ground branch of angular degree ℓ=1, with full multiplicity exactly n and eigenspace
 { x ↦ g(|x|) (v·x)/|x| : v∈R^n },
where g>0 on (0,∞) is the unique (up to scale) lowest radial mode of that branch. In particular it is strictly below the first positive radial eigenvalue and all higher angular branches. For n=1,p<1 the gap eigenfunction is odd and simple by the one-dimensional nodal theorem. We deliberately do not assert an angular gap classification for n=2 outside the stated b p² condition, or a closed elementary formula for the higher-dimensional gap value.

(2.1) is the critical accumulation of infinitely many relaxation rates, not a Weyl high-energy law or a nonlinear diffusion claim.

## 3. Self-adjoint model and Liouville transform

The form is closable by local ellipticity and positive smooth density. Its closed domain is the corresponding weighted Sobolev space (local smoothing and radial cutoffs approximate because a≤1 and finite form/norm tails; cutoff derivative uniformly bounded). Constants approximated by cutoffs have zero energy. Conversely zero energy implies gradient zero locally, so kernel is constants. Smooth local ellipticity gives ordinary elliptic regularity for eigenfunctions. Balls have compact local form embedding since weights bounded above/below there. Orthogonal spherical harmonic separation follows by Parseval on spheres and in the tangential gradient form, first on smooth compactly supported functions and then by closure. Write κ_ℓ=ℓ(ℓ+n−2), ℓ≥0, and dimension
 d_{n,0}=1, d_{2,ℓ}=2 for ℓ≥1,
 d_{n,ℓ}= (2ℓ+n−2)(ℓ+n−3)!/(ℓ!(n−2)!) for n≥3,
so d_{n,ℓ}~2ℓ^{n−2}/(n−2)! for n≥2. Sector radial form in L²(w(r)dr), w(r)=r^{n−1}e^{-r²/2} (irrelevant constant), is
 E_ℓ(f)=∫ [a_p |f'|² + κ_ℓ a_p/r² |f|²] w dr.
The endpoint r=0 is the actual form obtained by smooth spherical harmonic components on R^n; do not impose an additional arbitrary boundary condition there.

Set σ=√a_p, z(r)=∫_0^r dr'/σ(r'), w̃(z)=w(r) σ(r), θ=(1/2)log w̃. Multiplication f↦v=w̃^{1/2} f combined with coordinate change is unitary. For compactly supported v away from z=0, it transforms radial form to
 ∫ ( |v'−θ' v|² + κ_ℓ a_p/r² |v|² ) dz
 =∫ ( |v'|²+ [U(z)+κ_ℓ a_p/r²]|v|² ) dz,
 U=θ'^2+θ''.
Primes on θ are z derivatives. For n=1 use full signed coordinate z(x) (odd increasing) and w=e^{-x²/2}; even and odd sectors on half-line correspond to Neumann and Dirichlet at zero because θ'(0)=0. For n≥2 only use transformed expression on exterior z≥R>0, thus avoid any ambiguous singular inverse-square condition at zero. Interior arguments use original smooth form.

Let h=(n−1)/r−r and u=σ'/σ=−p b r/(1+b r²), primes on σ,h,u denote r derivatives. Then
 θ'=(σ/2)(h+u), θ''=(a_p/2)(u(h+u)+h'+u').
Since σ~b^{-p/2}r^{-p}, θ'~−(1/2)b^{-p/2}r^{1-p}, and θ''=O(r^{-2p}), giving
 U~(1/4)b^{-p}r^{2−2p} as r→∞.
This asymptotic also holds in n=1 for |x|→∞. For p<1 U→∞, p=1 U→1/(4b), p>1 U→0. The angular potential is nonnegative and tends to zero for every fixed ℓ.

## 4. Essential spectrum trichotomy

For each fixed exterior radius, any function supported outside it has transformed energy bounded below by inf U on that exterior times norm squared, because angular term and derivative energy nonnegative. This bound holds for arbitrary full functions by Parseval and summing angular modes. Local compactness plus Persson's characterization (standard for semibounded local elliptic forms, or directly via IMS cutoffs) then gives essential spectrum lower edge ≥liminf U. In the p<1 case this means compact resolvent; equivalently a bounded form-norm sequence has tight L² tails by IMS localization and U→∞ and then compactness by local Rellich. For p=1 and p>1, the radial transformed operator on the exterior admits Weyl sequences at every λ≥lim U: choose normalized smooth cutoffs times plane waves e^{ikz}, supported in intervals whose left endpoints and lengths go to∞, with k²=λ−lim U. Residual derivative cutoff terms O(length^{-1}) and uniform vanishing potential differences on those intervals make normalized operator residual→0. The inverse transforms and constant spherical harmonic are smooth compactly supported on annuli, hence in the original operator domain. This proves inclusion of the entire claimed essential ray, and Persson lower bound excludes anything below it. For p=1 zero simple and isolated, positive gap follows. For p>1 essential spectrum reaches 0, so mean-zero form Rayleigh inf zero (orthogonal projection off constants of weakly escaping test functions), unattained because kernel constants. For p<1 discreteness and zero simplicity similarly give positive attained gap. None of these arguments presupposes compactness from radial confinement alone; exterior coercivity is uniform in angular degree.

## 5. Strict angular gap via derivative partner

For n≥2 let −Lrad be radial sector ℓ=0, its differential expression −a f''−B f' with B=a'+a h=a(2u+h). If f is a first positive radial eigenfunction with eigenvalue λrad, set g=σ f'. It lies in L²(wdr) and is nonzero since f not constant. Local elliptic regularity of the original rotation-invariant eigenfunction gives f'(r)=O(r) and g=O(r), g'=O(1) near0. Differentiate the local equation and conjugate by σ. Direct calculation yields transformed equation
 (−Lrad+V)g=λrad g,    V=Lrad σ/σ−B'
 =a[−u'−u²−hu−h'].
Here Lrad denotes the negative-semidefinite diffusion expression a∂²+B∂, consistent with source. Equivalently derivative factorization says T*T=−Lrad, TT*=−Lrad+V for T=σ∂, but the local derived equation suffices and no endpoint factorization domain assumption needed. Subtract the first angular potential:
 (V−(n−1)a/r²)/a
 =1−u'−u²−hu
 = [(1+pbn) + { b(2−p)+p b²(n−2−p)} r² + b²(1−p)r⁴]/(1+b r²)².       (5.1)
The numerator is positive for all r when p≤1, n≥3; also when n=2 with b p²≤2−p. Thus V strictly exceeds first angular potential and is nonnegative.

For the ranges in (iii) λrad is a genuine eigenvalue: p<1 compact resolvent; p=1 n≥2 the critical proof below supplies infinitely many radial eigenvalues below essential edge, so a first positive one exists. Testing the differentiated equation with χ²g, where χ smooth compact cutoff away from0, gives
 ∫ [a|(χg)'|² + Vχ²g²]w = λrad∫χ² g²w + ∫a(χ')²g²w.
Take cutoffs tending to1 with derivative ≤C/R far out and ≤C/ε at r≈ε near0. Far error tends to0 by g∈L²; near0 error O(ε^n) by g=O(r). Thus cutoff g converges in the first angular form, and the identity gives at least the inequality E_1(g)+∫(V−(n−1)a/r²)|g|² w≤λrad||g||² (indeed equality by completing). For completeness Cauchy of cutoff approximations follows from same identity with difference cutoff, whose support escapes at0 and∞, and g² tails vanish; thus g really lies in sector form domain. The strictly positive potential difference integrated against nonzero g implies λ1,ang < λrad. This is stronger than the source's harmonic-mean lower bound.

For ℓ≥2, κ_ℓ>κ_1 and corresponding form domain embeds in ℓ=1 radial form. At p≤1 in range (iii), all these first angular energies are attained: p<1 compact, p=1 below essential by infinite bound states. Evaluating E_1 on normalized higher-sector ground proves λℓ>λ1,ang strictly. Angular first radial mode strictly positive up to sign, simple: modulus does not raise the form energy, so a nonnegative minimizer solves second-order local ODE and is positive by uniqueness if interior zero. For two eigenfunctions, Wronskian times a w constant. At origin smooth full eigenfunction sector radial functions are O(r^ℓ), derivatives O(r^{ℓ−1}); constant Wronskian therefore zero for ℓ≥1,n≥2. This implies scalar dependence on (0,∞). Hence exact n-fold multiplicity from degree1 harmonics, and eigenspace as in (iii). In n=1,p<1, signed z transform has even smooth confining potential, the zero ground state positive even, and ordinary Sturm nodal theorem gives first excited state with one zero, necessarily odd (even state a zero at 0 has both value and derivative zero and cannot be nonzero); simplicity standard. No claim outside (5.1) positivity range in dimension2.

## 6. Critical Coulomb potential and all-mode accumulation

Now p=1. At infinity
 z=(√b/2) r²+O(log r),
 θ'=−1/(2√b) + (n−2+1/(2b))/(2√b r²)+O(r^{-4}),
 θ''=O(r^{-4}),
 U(z)=E_*−γ/z+o(1/z),   a_1/r²= (1+o(1))/(4z²),
 E_*=1/(4b), γ=(n−2+1/(2b))/(4√b).
These follow by expansion of σ and h+u, and r² ∼2z/√b. Thus γ>0 for n≥2 all b, or n=1,b<1/2. For n≥2 choose any fixed η∈(0,min(γ,1)), then some R sufficiently large, independent of ℓ, so all z≥R satisfy
 E_*−(γ+η)/z +(1−η)κ_ℓ/(4z²)
 ≤ U+κ_ℓ a_1/r²
 ≤ E_*−(γ−η)/z +(1+η)κ_ℓ/(4z²).                  (6.1)
For n=1 both parity sectors have κ=0 and the same inequality.

We give full bracketing details because uniformity in growing ℓ is essential. Split at fixed physical radius r(R)>0. In original Gaussian form, Dirichlet splitting restricts functions to zero trace there; Neumann splitting enlarges domain to independent interior/exterior functions with no matching trace, with sum of local energies. This gives global lower/upper eigenvalue counts below each E<E_* via min-max. Interior Neumann operator on the ball (or interval for n1) has compact resolvent by local ellipticity and bounded density, hence at most a finite number below E_* independent of δ. On exterior the transformed Dirichlet form is the Schrödinger Dirichlet realization of (6.1); transformed Neumann split in each angular radial sector is Robin, with extra boundary term θ'(R)|v(R)|² in addition to integral of |v'|² + potential, from integration by parts of |v'−θ' v|². Its number below E is at most exterior Dirichlet number +1 since zero trace is codimension one in common form domain. Need count only O(δ^{-1/2}) angular degrees in these bounds, not infinitely many +1 errors. Here is a uniform cutoff.

For sufficiently large ℓ, exterior potential lower bound in (6.1) gives
 U+κ_ℓ a_1/r² ≥ E_*−C/κ_ℓ
by minimizing −(γ+η)/z+c κ_ℓ/z² for z>0. The Robin term, if negative, is absorbed by a local trace inequality
 |v(R)|² ≤ ε∫_R^{R+1}|v'|² + C_ε∫_R^{R+1}|v|².
Choose ε sufficiently small for its derivative loss ≤1/2. The remaining fixed negative multiple of mass on [R,R+1] can be compensated with half the angular potential there for all ℓ above a fixed constant because a_1/r² bounded positively on this fixed interval. The remaining lower bound E_*−C'/κ_ℓ follows by the same minimization with halved coefficient. Hence no exterior Dirichlet or Robin count below E_*−δ for ℓ>C'' δ^{-1/2}. In dimension1 only two parity sectors. Consequently total error from those +1 counts in n≥2 is O(δ^{-(n−1)/2}) since Σ_{ℓ≤L} d_{n,ℓ}=O(1+L^{n−1}); in n1 error O(1). These are lower order than claimed leading δ^{-n/2}.

For each of the two comparison potentials in (6.1), replace exterior Dirichlet half-line (R,∞) by full Coulomb Friedrichs operator on (0,∞):
 C_{q,c,ℓ}=−∂² + c κ_ℓ/z² −q/z
with q=γ±η,c=(1∓η)/4. The energy shift E_* is removed here. The full Coulomb operator with nonnegative inverse-square coefficient is well-defined semibounded Friedrichs (at origin Hardy or H₀¹ and Cauchy gives the usual Coulomb form bound). Imposing zero trace at R has codimension one in its form domain; hence its count differs from the sum of both split Dirichlet counts by at most one. Interior Coulomb count below0 on (0,R) is finite for each degree by compactness, and zero for large ℓ because cκ_ℓ/z²−q/z≥0 if cκ_ℓ≥qR. In joint angular sum these interior counts are thus a fixed finite constant, independent of δ. For full Coulomb operators the ℓ cutoff follows either minimizing the potential or explicit energies below. Consequently exterior counts and model full counts differ in total by O(δ^{-(n−1)/2})+O(1) in n≥2 (or O(1) n1). We have sandwiched true full count between two model full Coulomb total counts, up to lower-order errors. This is uniform in all angular degrees and does not invoke a fixed-ℓ asymptotic for growing ℓ.

The exact Coulomb negative eigenvalues, radial multiplicity one, are
 −q²/[4 (j+1/2+ν_ℓ)²],   j=0,1,...,
 ν_ℓ=√(cκ_ℓ+1/4).
Classical Whittaker formula: see J. Dereziński and S. Richard, On Radial Schrödinger Operators with a Coulomb Potential, Ann. Henri Poincaré19(2018)2869–2917, DOI10.1007/s00023-018-0701-7, §3 eigenvalues Eq. (3.11) and Theorem 3.7, Eq. (3.18). Alternatively set energy −k² and v=z^{ν+1/2}e^{-kz}F(2kz). Then F satisfies the confluent hypergeometric equation xF''+(2ν+1−x)F'+(q/(2k)−ν−1/2)F=0, and the solution regular at0 (Friedrichs) decays at∞ after prefactor exactly when first Kummer parameter is a nonpositive integer, giving above. This standard exact model spectrum is credited, not new.

For fixed ℓ, model count below−δ is q/(2√δ)+O(1), so the same two-sided comparison for each fixed ℓ, first δ↓0 then η↓0, proves infinitely many discrete eigenvalues and per-sector threshold law by inversion. For n≥2 the total model count, writing L=q/(2√δ), is
 Σ_{ℓ≥0} d_{n,ℓ} (L−ν_ℓ−1/2)_+ + O(1+L^{n−1}).
Integer rounding error bounded by1 per contributing degree. Since ν_ℓ=√c ℓ+O(1), replacing ν_ℓ+1/2 by √c ℓ yields same lower-order error; replacing d_{n,ℓ} by its leading polynomial and applying a Riemann sum gives
 ~ [2/(n−2)!] ∫_0^{L/√c} x^{n−2}(L−√c x) dx
 = 2 L^n/(n! c^{(n−1)/2}).
For n=2 degree0 contributes O(L) and degree≥1 has dimension2 exactly, giving same formula. The n1 full-line two parity sectors each have Coulomb count L+O(1), hence total 2L. Let η↓0 in (6.1), q→γ,c→1/4. For n≥2 the constant becomes γ^n/n! after inserting L=q/(2√δ); n1 gives γ/√δ. This proves (2.1).

## 7. One-dimensional critical nonattainment

For n=1,b≥1/2, source Thm2.2 already gives λgap=E_*; together with §4 there can be no positive discrete eigenvalues below E_*. To prove E_* is not an eigenvalue, suppose f is a nonconstant L² eigenfunction at that value. The derivative g=σ f' has finite L² energy norm and obeys the local partner equation (−L+V)g=E_*g exactly as in §5 (now h=−x and full line, no singular origin). The positive test function
 G=σ (1+b x²)e^{x²/4}=√(1+b x²)e^{x²/4}
solves (−L+V)G/G = (1/2)(1+x²/2)/(1+b x²). To verify, choose a local primitive F'=(1+b x²)e^{x²/4}; L F =−x e^{x²/4}/2 directly, then differentiate and conjugate by σ. This is a specific use of the source's positive supersolution method. The quotient exceeds E_* by (2b−1)/(4b(1+b x²))≥0. Ground-state completion for every compactly supported cutoff h of g gives
 ∫[a|h'|²+(V−E_*)h²] dμ
 =∫ a G² |(h/G)'|² dμ +∫ [ (−L+V)G/G−E_*] h² dμ.
Testing local eigenfunction equation with χ²g gives its left side for h=χg equal to ∫ a(χ')² g² dμ. Let cutoff→1; right-hand terms nonnegative and cutoff error vanishes since a≤1,g∈L². On each compact interval (g/G)'=0 by zero limiting integral, so g=cG. But ∫G²dμ=∞ (density cancels exponential and leaves a multiple of 1+b x²), forcing g=0, contradiction. Thus threshold not attained. This proof works also at b=1/2 where the supersolution term vanishes identically, and for b>1/2 strict positivity alone rules out nonzero g. No priority claim for gap value already proved in source.

## 8. Scope and current searches

Exact current repository code query arXiv1406.4621 zero results (27 Dec ~07:25 UTC); indexed specialty query source IDs (certXiv, WRS, aiXiv, AIProofWatch, LeftToSolve) and conventional searches around weighted Gaussian spectral gap, angular modes and Coulomb accumulation found BJM prior papers and related weighted Poincaré literature, no identical global spectral count. Direct primary same-author prior explicitly credited as above; current registry completeness not asserted. Broader prior remains possible and independent check asked. No claims about absolutely continuous spectrum vs embedded eigenvalues above threshold, no exact closed formula for gap n≥2, and no n=2 strict angular assertion outside (5.1). These are actual reversible diffusion operators in weighted L², not a claim about experimental materials or devices. No public edits.