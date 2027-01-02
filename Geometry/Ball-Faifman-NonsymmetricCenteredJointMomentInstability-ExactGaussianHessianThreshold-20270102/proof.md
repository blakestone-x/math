# Centering does not replace evenness in joint-moment polarity: exact full centered Gaussian instability threshold

## Scope

Recent Böröczky–Patsalos–Saroglou (BPS, arXiv:2602.20325v3) resolve Ball's Santaló-type second-moment inequality for even polar pairs. The separate all-positive directional inequality and sharp fourth joint moment proof packets retain the evenness assumption. We show by actual smooth convex examples that a zero barycenter, even zero barycenters of **both** exact Fenchel-dual densities, cannot in general replace evenness. We determine the exact full centered Gaussian Hessian instability threshold for every dimension and every positive moment order p, with odd variations causing all positive directions. The even sector is nonpositive for every p>0, strictly modulo constants and homogeneous quadratic affine-invariance directions. This is a tangent-space theorem and a global counterexample statement for the indicated moment orders, not a claim of nonlinear local maximality or global validity below the threshold or for even potentials, and not a new disproof of the full coupled exponential inequality studied in earlier work.

For q(x)=|x|²/2 and a proper convex potential φ, define

`J_p(φ)=∫_{R^n×R^n}|x·y|^p e^{-φ(x)-φ*(y)}dxdy,quad p>0.`

Here φ* is the exact Fenchel conjugate. At q Gaussian integration gives

`J_p(q)=(2π)^n E|G_1|^p E|G_n|^p,`

where G_n standard n-dimensional and G_1 one-dimensional Gaussian. For every p for which instability below occurs, this Gaussian benchmark can be exceeded by uniformly strongly convex smooth φ arbitrarily close to q, with

`φ*(y)=φ(−y),quad ∫x e^{-φ(x)}dx=0,quad ∫y e^{-φ*(y)}dy=0.`      (1)

Thus the counterexamples satisfy both exact barycenter constraints and exact antipodal self-duality (not evenness).

In dimension n=1 the full centered Gaussian second variation is nonpositive for 0<p≤1 and admits a strict positive odd tangent for every p>1; in particular the centered nonsymmetric analogue of Ball's **second** joint moment inequality already fails in dimension one.

For n≥2 let α=α_n(p)>0 be the positive root of

`α(α+n+p−2)=n−1.`

Put β=(n+p+2α)/2 and δ=(p+α−1)/2. For 0≤p<n+4 define

`R_n(p)=(2−α) Σ_{j≥1} (δ)_j² / [(β)_j j! (α+2j−2)],`          (2)

where (z)_j is the rising factorial; set R_n(p)=+∞ for p≥n+4. At p=0 α=1, δ=0, and the sum is zero. There is a unique p_n∈(0,n+4) with R_n(p_n)=1, in fact p_n<(n+3)/2.

**Theorem A.** In n≥2 the full centered Gaussian second variation of J_p is nonpositive precisely for 0<p≤p_n, and admits a strict positive smooth odd tangent precisely for p>p_n. In n=1 the corresponding threshold is p=1. Below the threshold the only null directions in the weighted H¹ tangent space are constants and homogeneous quadratic variations; at the threshold the form remains nonpositive with no extra kernel classification claimed. In all dimensions and for every p>0 the even sector is nonpositive, strictly modulo these affine-invariance directions. All positive odd tangents described below yield actual counterexamples with (1). No nonlinear local maximality follows merely from these Hessian statements.

**Theorem B.** As n→∞,

`p_n ~ √(λ_* n),`

where λ_*>0 is the unique solution

`Σ_{j≥1} (λ_*/2)^j/[j!(2j−1)]=1.`                      (3)

This is the same constant appearing in the previously established coupled-exponential odd instability threshold ρ_n~(λ_*/n)^{1/4}, though this paper concerns a different functional (a single weighted moment).

A particularly simple independently checkable odd cubic tangent shows p=4 counterexamples for n=1,2,3,4,5,6 and all sufficiently high real orders in every dimension; see §5. The complete exact fourth-moment odd phase is n≤9 unstable and n≥10 nonpositive, proved with rational certificates in §7; this is not a global assertion in higher dimensions.

## 1. Exact self-dual centered realization and weighted Hessian

Let g:R^n→R be smooth, odd, with globally bounded derivatives of every positive order (allow linear growth) and exact tangent center

`∫ xg(x)dγ(x)=0,`                                     (4)

where γ is the standard Gaussian probability. We use the exact antipodal-self-dual perturbation construction from the prior Faifman packet, immutable source

https://raw.githubusercontent.com/blakestone-x/math/34f0d64cdb15f852e2bf1b255395a6e61304eeb2/Geometry/Faifman-CoupledFunctionalSantalo-FullNonsymmetricCounterexamples-ExactGaussianInstabilityThreshold-20270102/proof.md

Section 6, equations (35)–(42). We recall the construction to verify its applicability to the present different weighted functional.

Set η(u)=g(u/√2), Φ_ε=q−εη, and

`φ_ε(x)=Φ_ε*(√2x)−q(x).`

For sufficiently small ε, Φ_ε is uniformly strongly convex, its gradient is a global diffeomorphism (coercive minimization of Φ_ε−v·u plus strict monotonicity), and the primal/gradient graph is

`x=(u−ε∇η(u))/√2,quad y=∇φ_ε(x)=(u+ε∇η(u))/√2.`

The derivative dy/dx=(I+ε∇²η)(I−ε∇²η)^{-1} is symmetric positive definite and uniformly tends to I. Oddness of η implies evenness of its gradient, so u→−u implements (x,y)→(−y,−x). Hence ∇φ_ε* (y)=−∇φ_ε(−y), which integrates to φ_ε*(y)=φ_ε(−y)+C_ε. Adding C_ε/2 to φ_ε gives a normalized potential φ̂_ε whose conjugate is exactly φ̂_ε(−y); this additive normalization has no effect on any J_p.

Uniform Taylor expansions follow from the bounded first and second derivatives of η and the optimizer equation u−ε∇η(u)=√2x:

`φ_ε(x)=q(x)+ε g(x)+ε²|∇g(x)|²/4+O(ε³),`
`φ_ε*(y)=q(y)−ε g(y)+ε²|∇g(y)|²/4+O(ε³).`                (5)

All remainders are uniform in x,y; the conjugate expansion follows either directly or by comparing Legendre transforms in uniform sup norm to the truncated expansion. Uniform derivative bounds and the explicit inverse-gradient description also give smooth parameter dependence on compact sets, with Gaussian domination for the following integrals.

Center while preserving exact duality by setting

`φ̂_{ε,a}(x)=φ̂_ε(x+a)+a·x+|a|²/2.`

The Legendre translation and tilt rule gives φ̂_{ε,a}*(y)=φ̂_{ε,a}(−y) exactly. Its normalized barycenter m(ε,a) is smooth by dominated differentiation: ε small gives Gaussian coercivity up to linear growth, and parameter derivatives at most polynomial growth, from the inverse-gradient equation and uniform Hessian bounds. At ε=0 the density is proportional to exp(−q(x)−2a·x), so m(0,a)=−2a, D_a m(0,0)=−2I. Equation (4) gives ∂_εm(0,0)=0. The implicit function theorem gives a(ε)=O(ε²) with m(ε,a(ε))=0 exactly. The conjugate is the reflection, so both centers vanish. Define Ψ_ε=φ̂_{ε,a(ε)}.

Let P_p be the probability on the pair X,Y of independent standard Gaussians weighted by |X·Y|^p and normalized by its positive expectation. The weight is invariant under separate reflections of X and Y and under interchange of the two. Its common marginal, denoted γ_p, is

`dγ_p(x)=|x|^p dγ(x)/E_γ|X|^p,`

since E_Y |x·Y|^p=|x|^p E|G_1|^p. Using (5) and the centering correction, Taylor expansion under P_p gives

`J_p(Ψ_ε)/J_p(q)=1+ε² Q_p(g)+o(ε²),`
`Q_p(g)=(1/2) E_{P_p}[(g(Y)−g(X))²−(|∇g(X)|²+|∇g(Y)|²)/2]`
`      =∫ g² dγ_p−(1/2)∫|∇g|² dγ_p.`                   (6)

Here the first-order term has expectation zero. The second-order translation/tilt contributes 2a(ε)·(Y−X) at order ε², whose expectation is zero; all other centering corrections are o(ε²) by a=O(ε²) and bounded derivatives. Constant normalization cancels between primal and conjugate. Separate reflection invariance of P_p and oddness of g give E_{P_p}g(X)g(Y)=0, giving the last identity. All manipulations are legitimate: |X·Y|^p≤|X|^p|Y|^p polynomially bounded, the first-order perturbation has at most linear growth, and the Gaussian tails dominate all Taylor remainder factors in a neighborhood of ε=0.

Thus every odd g in (4) with Q_p(g)>0 yields actual strictly improving centered strongly convex potentials satisfying (1). Conversely the exact odd quadratic form is determined by (6); its nonpositivity is an assertion about this tangent form only.

For the full constrained Hessian one may start instead from any smooth g with globally bounded derivatives of positive orders (not necessarily odd), satisfying (4), and use the ordinary translation-centering construction in prior Faifman §2: let φ=q+εg and translate it by the barycenter b(ε)=O(ε²), so the translated primal density is exactly centered. Its exact conjugate has uniform expansion q−εg+ε²|∇g|²/2+O(ε³), before translation, by the optimizing-point Taylor calculation. Translation contributes b(ε)·(Y−X) at second order with zero expectation. The same weighted Gaussian domination gives the full centered quadratic form

\`Q_p^{full}(g)=∫g² dγ_p−E_{P_p}g(X)g(Y)−(1/2)∫|∇g|²dγ_p.\`        (6a)

It coincides with (6) on odd g. The even and odd parts separate orthogonally in every term, by symmetry (the cross-pair density is separately even). The mean constraint affects only the odd part. Expression (6a) is continuous in the weighted H¹ norm, since the cross operator is a contraction by Cauchy–Schwarz and the marginals are γ_p. Our spectral analysis gives the form on the weighted H¹ tangent completion as well as on actual smooth tangents; below and at the threshold the center functional is continuous on the relevant odd completion as proved below. Only positive odd directions are realized by the special exact both-centered self-dual path; the full Hessian is the ordinary center-constrained one. Even smooth quadratic modes, though not globally bounded in gradient, belong to the weighted completion (cut off at large radius) and are actual tangent directions of the affine invariances.

## 2. Odd spectral analysis for n≥2

We work with the weighted norm
∫(g²+|∇g|²)dγ_p. Smooth bounded-derivative odd g can be approximated in this norm by smooth odd functions supported away from the origin and infinity, using even radial cutoffs. Near zero g=O(r) and ∇g bounded, so multiplying by a cutoff changing on [ε,2ε] contributes O(ε^{n+p}) to the gradient error. At infinity Gaussian domination and linear growth give convergence. The ordinary Gaussian center functional of the cutoffs converges as well by dominated convergence.

Expand such functions in an orthonormal basis of real spherical harmonics on S^{n−1}, with normalized angular probability measure. Oddness selects the odd degrees l. The spherical Laplacian eigenvalue is λ_l=l(l+n−2). Parseval and the angular energy identity separate the L² and Dirichlet terms into radial components of the form u(r)Y_l(θ), with radial measure proportional to

`w(r)dr=r^{n+p−1}e^{-r²/2}dr,quad r>0.`

The radial Dirichlet contribution is ∫[(u')²+λ_l u²/r²]w dr. Put α_l>0 for the positive root of

`α_l(α_l+n+p−2)=λ_l,quad β_l=(n+p+2α_l)/2.`

For a compactly supported smooth u away from zero set u(r)=r^{α_l}v(r²/2). The ground-state identity is

`∫[(u')²+λ_l u²/r²]w dr`
` = α_l∫u² w dr +∫ r^{2α_l} |d(v(r²/2))/dr|² w dr.`      (7)

It follows by expansion of u' and integrating the cross term by parts: the coefficient α_l(α_l+n+p−2) cancels the inverse-square coefficient, while differentiating e^{−r²/2} leaves α_l times the L² term. Compact support removes boundary terms. In variable s=r²/2 the L² measure after factoring r^{α_l} is the gamma weight s^{β_l−1}e^{−s}ds up to a positive constant; the last gradient term is twice ∫s|v'(s)|² times that weight.

For clarity we verify completeness and the exact energy spectrum used here. Let Γ_β be the gamma probability of shape β and unit scale. The ordinary generalized Laguerre polynomials L_j^{β−1} are orthogonal for Γ_β with norm squared (β)_j/j!, and solve

`−s v''−(β−s)v'=jv.`

These identities follow from the Rodrigues formula (or finite polynomial coefficient differentiation and integration by parts). Their normalized forms P_j are a complete orthonormal basis in L²(Γ_β). Indeed if a function is orthogonal to every polynomial, its Laplace transform ∫ f(s)e^{zs}Γ_β(ds) is analytic on Re z<1/2 by Cauchy–Schwarz, and every Taylor coefficient at zero vanishes. It vanishes identically there; taking purely imaginary z and Fourier uniqueness yields f=0. The derivative polynomials P'_j, j≥1, divided by √j are similarly an orthonormal complete family in L²(s Γ_β), by the Laguerre differential equation and integration by parts; their degrees j−1 span every polynomial, and the same completeness proof applies to the gamma shape β+1. For smooth compact v away from zero, integration by parts gives ∫s v' P'_j dΓ_β=j∫ vP_j dΓ_β. Parseval therefore gives

`∫s|v'|² dΓ_β=Σ_{j≥1}j |〈v,P_j〉|².`

Absorbing the positive radial normalization factor into coefficients, the exact eigenvalues of the weighted radial Dirichlet form relative to L² are therefore

`α_l+2j,quad j=0,1,2,...,`                             (8)

with radial modes r^{α_l}L_j^{β_l−1}(r²/2). These modes themselves are approximable in the weighted radial norm by smooth cutoffs at zero and infinity: near zero their gradient and angular term are O(r^{α_l−1}), and n+p+2α_l>2; the derivative cutoff at radius ε obeys the same integrable bound. At infinity they have polynomial growth under Gaussian weight. These facts justify spectral expansion for the above smooth compact cutoffs and by weighted-norm limit for the original smooth g, without imposing an unproved boundary condition at r=0.

Only the degree l=1 components can enter the ordinary (untitled) Gaussian center constraint (4). For every odd l≥3 all radial modes satisfy that constraint automatically by spherical orthogonality. Their smallest eigenvalue is α_l, with α_l increasing in λ_l. Thus these components are nonpositive in (6) precisely while α_3≥2, i.e.

`p≤(n+3)/2,`                                         (9)

since λ_3=3(n+1) and evaluating α(α+n+p−2) at α=2 gives 2(n+p). The degree-1 constraint is the more restrictive onset below.

## 3. Exact degree-one constrained spectrum and threshold

Choose the degree-one harmonics Y_i(θ)=√n θ_i. Their radial center constraints are independent identical scalar constraints ∫ r u(r) r^{n−1}e^{−r²/2}dr=0, with irrelevant positive constants omitted. Let α=α_1, β=β_1, and δ=(p+α−1)/2. For p≥0 we have 0<α≤1 and α<1 when p>0. In variable s=r²/2 and u=r^α v(s), the center functional is proportional to

`∫ v(s) s^{a−1}e^{−s}ds,quad a=(n+α+1)/2,quad β−a=δ.`

The exact normalized Laguerre coefficients b_j of the center functional, relative to b_0>0, are

`b_j/b_0=(δ)_j/√[(β)_j j!].`                          (10)

Indeed
∫_0^∞ L_j^{β−1}(s) s^{a−1}e^{−s}ds=Γ(a)(β−a)_j/j!. 
For example derive the identity by the finite Laguerre polynomial expansion and the terminating binomial identity, or by the generating function
Σ_j L_j^{β−1}(s)t^j=(1−t)^{−β} exp(−st/(1−t)):
integration for 0≤t small gives Γ(a)(1−t)^{−(β−a)}, and coefficient comparison. Division by the orthogonality norm sqrt((β)_j/j!) proves (10).

The signed form 2Q_p in the l=1 sector, by (8), is

`(2−α)|x_0|²−Σ_{j≥1}(α+2j−2)|x_j|²,`

and the tangent condition is Σ_j b_j x_j=0. Here the x_j are coefficients in the normalized radial basis; positive scaling constants do not affect the sign. For p<n+4 the functional is continuous in the corresponding weighted H¹ norm. To justify this, for p>0 Stirling's formula applied to (10) gives

`b_j²/b_0² ≍ j^{(p−n)/2−2}quad (j→∞),`

so Σ b_j²/(1+α+2j)<∞ exactly for p<n+4. At p=0 δ=0 and only b_0 survives. For smooth compact radial v, its actual center equals the coefficient series: first approximate v by its finite Laguerre sums in weighted H¹ using the proved energy Parseval identity. The coefficient-defined continuous functional agrees with the integral by the following direct argument. For p<n+4 the radial center functional is continuous in the original weighted radial H¹ norm on finite-energy degree-one functions. Split the integral at r=1. At large r ordinary Cauchy–Schwarz suffices because of Gaussian decay and the factor r^{1−p}. Near zero, the angular term λ_1 ∫u² w/r² controls ∫u(r) r^n e^{−r²/2}dr by weighted Cauchy–Schwarz:

`∫_0^1 |u| r^n dr ≤ (∫_0^1 u² r^{n+p−3}dr)^{1/2} (∫_0^1 r^{n−p+3}dr)^{1/2}.`

Weights e^{−r²/2} are comparable to constants near zero, and the second integral is finite precisely for p<n+4. This proves direct continuity and identifies the two functionals; no unjustified interchange of a singular representer with an L² expansion is needed. Approximation of the initial smooth g then preserves its center condition. For p≥n+4 we will only use finite eigenmode combinations whose center integrals converge individually; no continuity assertion is required in that regime.

Now for p<n+4 the center condition and weighted Cauchy–Schwarz give

`(2−α)|x_0|² ≤ (2−α) Σ_{j≥1} [b_j²/(b_0²(α+2j−2))] · Σ_{j≥1}(α+2j−2)|x_j|².`

Consequently the form is nonpositive iff its displayed multiplier R_n(p) is at most one. Necessity for all p including p≥n+4: if R_n(p)>1, choose a finite J≥1 for which the partial multiplier is >1, take x_j=b_j/(α+2j−2) for 1≤j≤J and x_0=−Σ_{j≥1} b_j x_j/b_0, all other coefficients zero. This finite combination satisfies the center condition and gives a strictly positive form by direct substitution. The series diverges for p≥n+4 by the Stirling exponent above after division by α+2j−2, including the harmonic-series endpoint. Thus such a finite positive combination always exists in that range.

The positive finite radial combination is converted to an admissible smooth odd g by inner and outer even radial cutoffs as in §2. Its weighted norm converges to that of the finite combination. Its unweighted Gaussian center integral converges by ordinary dominated convergence, since the uncut modes grow at most polynomially and have α>0 at zero. Subtract a linear form with coefficient equal to its Gaussian first moment to restore (4) exactly; that coefficient tends to zero and the added term has vanishing weighted norm error. (A compactly supported smooth first-moment-correcting odd function with nonzero first moment would work as well.) Fix one sufficiently accurate cutoff. The resulting g is smooth odd with globally bounded derivatives of every positive order, has Q_p(g)>0 and exactly centered tangent, so §1 constructs actual smooth strongly convex counterexamples.

### Strict monotonicity and unique root

For p≥0, implicit differentiation of α(α+n+p−2)=n−1 yields

`α'=−α²/(n−1+α²),quad −1/2≤α'<0.`

In particular β'=1/2+α'≥0, δ'=1/2+α'/2>0, and 2δ'−β'=1/2>0. For p>0 we have δ>0, since p+α−1=(n−1)(1/α−1)>0; also β>δ. Each ratio (δ)_j²/(β)_j is strictly increasing in p: its logarithmic derivative is Σ_{i=0}^{j−1}[2δ'/(δ+i)−β'/(β+i)]>0, using the preceding inequalities. The prefactor 2−α increases and each denominator α+2j−2 decreases. Thus R_n is strictly increasing on (0,n+4), continuous there and at zero by termwise domination on compact intervals (choose an upper endpoint less than n+4 with its finite series). R_n(0)=0. At p↑n+4 monotone convergence gives infinity because the endpoint series diverges. There is a unique p_n root of R_n=1.

It remains to verify that (9) cannot lead to a smaller onset. In n≥4 use the explicit radial cubic g of §5 at p=(n+3)/2. Its numerator 2p³+(n−4)p²−2np−2n²−4n evaluates to (2n³−n²−16n−9)/4, positive for n≥4 (at n4 it is positive and the polynomial increases thereafter). This is a degree-one tangent with a positive form, so R_n((n+3)/2)>1, showing p_n<(n+3)/2. For n=2 use p=5/2 and the root bound 1/3<α<3/8 (direct substitution in α(α+5/2)=1). The first term (2−α)δ²/(βα) is at least (13/8)(11/12)²/[(21/8)(3/8)]>1. For n=3 use p=3 and 2/5<α<1/2 (substitute in α(α+4)=2); the first term is at least (3/2)(6/5)²/[(7/2)(1/2)]>1. This proves p_n<(n+3)/2 for all n≥2.

Combining the odd degree sectors establishes the odd part of the threshold in Theorem A. Below and at p_n, every smooth bounded-derivative odd tangent satisfying (4) has Q_p≤0 by the radial decomposition and constraint continuity. Above p_n there is an explicit finite l1 spectral witness, and the cutoffs and exact self-dual realization above apply. The even-sector proof is supplied in §8.

## 4. Dimension one: exact onset at p=1

On R, an odd g is determined by its positive-half-line radial function u(r), and both L² and Dirichlet terms have weight proportional to r^p e^{−r²/2} dr. For 0≤p≤1 take α=1−p, β=(3−p)/2>0. This root obeys α(α+p−1)=0. The ground-state transform (7) applies with n=1 and λ=0, for smooth cutoffs supported away from 0 and infinity. It is valid also at p=1 when α=0 (then there is no transformation of u beyond s=r²/2). The gamma Laguerre spectrum is α+2j, same proof as §2, and the center functional now has a=(1+α+1)/2=β, so δ=0. Equivalently it is exactly a constant multiple of the Gamma inner product with the ground radial mode. Thus centering excludes j=0. All remaining eigenvalues are ≥α+2≥2, proving nonpositivity for p≤1. The cutoff passage for an original smooth odd g is as before (near zero g=O(r); weighted derivative cutoff cost tends to zero, and the center functional converges also in weighted L² after this transform since δ=0). No positive odd tangent exists in this range.

For every p>1 we give a particularly simple concrete positive odd witness. Off zero let

`g_0(x)=sgn(x)(1−x²/2).`

Its ordinary Gaussian tangent center is E[Xg_0(X)]=E|G|−E|G|³/2=0. Under γ_p, R²=|X|² has chi-square law with k=p+1 degrees of freedom, and the a.e. derivative of g_0 has magnitude |x|. Hence

`2 E_{γ_p}g_0²−E_{γ_p}|g_0'|²=2(1−k+k(k+2)/4)−k`
`                                     =(p−1)²/2>0.`

Smooth this odd trial function by an even cutoff that vanishes on |x|≤ε and equals one on |x|≥2ε; multiply also by a smooth even outer cutoff. The resulting functions converge to g_0 in weighted L² and in weighted derivative norm: the transition derivative near zero contributes O(ε^{p−1}) since |g_0| is bounded there and the weight vanishes like |x|^p. Other cutoff errors vanish by Gaussian decay. (We do not assert g_0 is a smooth function or has its distributional derivative in ordinary unweighted H¹; the weighted cutoff calculation is what matters.) Their ordinary Gaussian first moment tends to that of g_0, so subtract the small correcting linear term to obtain (4). Fix a cutoff with strictly positive Q_p; the self-dual realization of §1 applies in dimension one just as in higher dimension. This proves the exact odd onset p>1, and in particular exhibits a both-centered non-even polar-functional p=2 violation in dimension one.

## 5. An explicit smoothable cubic witness in all dimensions

Let g_0(x)=x_1(|x|²−n−2). This polynomial has zero ordinary Gaussian tangent center, since E[X_i x_1]=δ_i1 and E[X_i x_1 |X|²]=(n+2)δ_i1. It is odd and in the degree-one angular sector. Under γ_p, R²=|X|² has the chi-square law with k=n+p degrees of freedom, independent of uniform spherical direction; E x_1² at fixed radius R is R²/n. Let a=n+2. Direct differentiation gives

g_0²=x_1²(R²−a)²,
|∇g_0|²=(R²−a)²+4x_1²(R²−a)+4x_1²R².

Using E R²=k, E R⁴=k(k+2), E R⁶=k(k+2)(k+4), we obtain

`E_{γ_p}g_0²=k[p²+2k+4]/n,`
`E_{γ_p}|∇g_0|²=2k+(p−2)²+4kp/n+4k(k+2)/n.`

Subtracting yields

`2 E g_0²−E|∇g_0|²=[2p³+(n−4)p²−2np−2n²−4n]/n.`       (11)

When this polynomial is positive, cutoff g_0 at a large radius, preserve oddness by a radial even cutoff, and subtract its vanishing Gaussian first-moment linear correction. Weighted Gaussian polynomial integrability gives convergence in both norms and positive Q_p for one cutoff. Thus §1 realizes actual counterexamples whenever (11) is positive. In particular at p=4 the expression is −2n+4+64/n, positive for each n=1,...,6. For each n it is positive for all sufficiently large real p. The spectral threshold of §3 is sharper, but (11) is a simple explicit algebraic test independent of infinite series.

## 6. High-dimensional threshold and connection to the prior coupled problem

For fixed b>0 put p=b√n and let n→∞. From α(α+n+p−2)=n−1 and α≤1 we have α→1; therefore β~n/2 and δ~b√n/2. For each fixed j,

`(δ)_j²/[(β)_j j!] → (b²/2)^j/j!.`

We need the sum, not just fixed-term convergence. For sufficiently large n, β>2δ>0. The positive unweighted series has exact sum

`Σ_{j≥0}(δ)_j²/[(β)_j j!] = Γ(β)Γ(β−2δ)/Γ(β−δ)².`

Derive this directly: if T has the beta law of parameters δ,β−δ, then E T^j=(δ)_j/(β)_j. Expand (1−T)^{−δ} into its nonnegative binomial series and integrate, using β>2δ for finiteness. The beta integral gives the displayed gamma quotient. Its logarithm is

`∫_0^δ∫_0^δ ψ'(β−s−t)dsdt,`

where ψ' is the trigamma function. Since 1/x≤ψ'(x)≤1/x+1/x² by its positive series Σ_{m≥0}(x+m)^{-2} and integral bounds, β→∞ and δ=o(β) give logarithm δ²/β·(1+o(1))→b²/2. Hence the total positive series tends to exp(b²/2), which equals the sum of the fixed-term limits. The nonnegative coefficient sequences therefore converge in ℓ¹ (truncate both tails and use convergence of total masses). The extra weights (2−α)/(α+2j−2), j≥1, are uniformly bounded for large n, since α→1, and converge pointwise to 1/(2j−1). Accordingly

`R_n(b√n)→ Σ_{j≥1}(b²/2)^j/[j!(2j−1)].`

The limit is strictly increasing continuously from zero to infinity in b>0. Sandwich b around the unique positive root √λ_* of (3), use the monotonicity of R_n, and obtain p_n/√n→√λ_*. The same equation (3) is Eq. (9) of the credited prior Faifman coupled-exponential Gaussian phase problem, a connection between its fixed-coupling high-dimensional odd onset and the single-moment high-dimensional onset. The proof here does not assert any new full coupled inequality.

## 7. Exact dimension classification for the fourth moment

**Corollary C.** At p=4 the odd Gaussian tangent form is unstable exactly in dimensions 1≤n≤9, and nonpositive for n≥10. Thus there are actual both-centered antipodal-self-dual counterexamples to the fourth moment in dimensions 1 through 9. The nonpositivity claim for n≥10 concerns only the odd Gaussian tangent form.

The cases n=1,...,6 have the explicit witness (11). It is enough to show R_9(4)>1 and R_{10}(4)<1, and that R_n(4) decreases in n≥4 (with n allowed a real variable in the formulas, as a convenient monotonicity proof for integer dimensions).

At fixed p=4, implicit differentiation with respect to n gives

`α'_n=(1−α)/(2α+n+2)>0,quad δ'_n=α'_n/2,quad β'_n=1/2+α'_n.`

The logarithmic derivative of each single factor (δ+j)/(β+j) is not the relevant expression; for the squared-numerator coefficient in (2), its individual terms are

`α'_n/(δ+i)−(1/2+α'_n)/(β+i),   0≤i<j.`

They are nonpositive if α'_n(β−δ)≤δ/2. Using β−δ=(n+α+1)/2, δ=(n−1)(1−α)/(2α), and 2α+n+2=(n−1)/α+α, this condition is equivalent to

`α²(n+2α+3)≤(n−1)².`

Since 0<α<1, the left side is at most n+5, and n+5≤(n−1)² for n≥4. Thus the coefficient sequence decreases, while the numerator prefactor 2−α strictly decreases and each denominator α+2j−2 strictly increases. The positive series R_n(4) strictly decreases for real n≥4 (it is finite there).

For n=9, the exact root satisfies 684/1000<α<685/1000: substitution into α(α+11)−8 gives respectively −509/62500 and 169/40000. Set a_0=684/1000, a_1=685/1000, δ_0=(3+a_0)/2 and β_1=13/2+a_1. Using just the first two nonnegative terms of the series and bounding each in the correct direction gives the rational lower certificate

`R_9(4) ≥ (2−a_1) Σ_{j=1}^{2} (δ_0)_j²/[(β_1)_j j!(a_1+2j−2)]`
`        =61331890199126779/60090776028125000 > 1.`

For n=10, use the certified root bounds 708/1000<α<709/1000 (the root polynomial α(α+12)−9 has values −171/62500 and 10681/1000000). Write a_0=708/1000, a_1=709/1000, δ_1=(3+a_1)/2, β_0=7+a_0 and β_1=7+a_1. Put A_j=(δ)_j²/[(β)_j j!] for the actual parameter. Here β−2δ=4 and δ<2, so

`A_{j+1}/A_j=(j+δ)²/[(j+β)(j+1)] ≤ (j+β−4)/(j+β).`

Indeed (j+1)(j+β−4)−(j+δ)²=j+2δ−δ²≥0. Iterating and telescoping inverse rising factorials gives

`Σ_{j≥6} A_j ≤ A_6 (β+5)/3,`

because Σ_{j≥6} (6+C)_4/(j+C)_4=(6+C+3)/3 with C=β−4. The identity is the telescoping difference 1/(t)_3−1/(t+1)_3=3/(t)_4. For each j let A_j^+=(δ_1)_j²/[(β_0)_j j!], an upper bound. The following entirely rational upper certificate follows:

`R_{10}(4) ≤ (2−a_0)[Σ_{j=1}^{5} A_j^+/(a_0+2j−2) + A_6^+(β_1+5)/(3(a_0+10))]`
` = 5610948877196986741845006715588263764040695315257458348187915837 / 5783187536366143435414328727507806170644480000000000000000000000 < 1.`

The two fractions can be recomputed with elementary rational multiplication; no numerical approximation of the infinite series is used. By the monotonicity just proved, R_7(4), R_8(4), R_9(4)>1 and R_n(4)<1 for n≥10. The previously treated n≤6 and Theorem A complete the claim. In particular the full even fourth-moment theorem in the earlier packet cannot be generalized from evenness to both-centering in dimensions up to nine. No conclusion for global nonsymmetric p=4 when n≥10 follows from the nonpositive odd Hessian.

## 8. Full even-sector spectral inequality and exact kernel

For completeness we now prove that no even instability occurs at any p>0. This needs the angular part of the weighted pair distribution, rather than separate-reflection cancellation. In Gaussian polar coordinates, under P_p the two radii are independent with the same radial probability r^{n+p−1}e^{−r²/2}dr normalized; the two sphere directions have joint density proportional to |u·v|^p with uniform angular reference. The angular operator is the self-adjoint Markov operator

`K_p H(u)= E_{v∈S^{n−1}}[ |u·v|^p H(v)] / E_{v}|u·v|^p.`

Its denominator is independent of u, and uniform spherical probability is invariant. Thus it is an L² contraction by Jensen's inequality. We derive its eigenvalues directly, including n=2 and noninteger p.

### Exact angular eigenvalues

Let H_l be a homogeneous harmonic polynomial of degree l, whose restriction is a spherical harmonic. Fix a unit u and write G=t u+Z with t standard real Gaussian and Z an independent standard Gaussian in u^⊥. Conditional Gaussian Taylor expansion on this polynomial gives the exact identity

`E_Z H_l(tu+Z)=Σ_{j≥0}(Δ_{u^⊥}^j H_l)(tu)/(2^j j!)`
`                =H_l(u) He_l(t).`

The sums are finite. The second step uses harmonicity, commutation of constant-coefficient derivatives, Δ_{u^⊥}^j H_l=(−∂_u²)^j H_l, and H_l(tu)=t^l H_l(u); the finite expression defines the probabilists' Hermite polynomial He_l(t). Taking expectation against |t|^p and separating Gaussian radius R and direction in the left side gives

`E[|G_1|^p He_l(G_1)] H_l(u) = E R^{p+l} E_v[|u·v|^p H_l(v)].`

The normalizing denominator of K_p is E|G_1|^p/E R^p. For odd l the eigenvalue is zero. For l=2m the eigenvalue is

`κ_{2m}(p)= ∏_{j=0}^{m−1}(p−2j)/(n+p+2j),quad κ_0=1.`        (12)

Indeed the Hermite-weighted moment divided by E|G_1|^p is the product p(p−2)···(p−2m+2): for p>2m−1 use the Rodrigues formula and 2m integrations by parts (all derivatives at zero below order 2m vanish and the last is integrable), followed by Gaussian moment recurrence. For all p>0 the identity extends because expansion of the even polynomial He_{2m} and the recurrence E|G_1|^{p+2j}/E|G_1|^p=∏_{i=0}^{j−1}(p+2i+1) make the normalized expectation a polynomial in p. The radial ratio E R^{p+2m}/E R^p is the product of n+p+2j. This proves (12), including its zeros and possible negative eigenvalues for noninteger p. The derivation works in n≥2 (also n=2) without a Gegenbauer normalization convention.

### Radial rank-one correction

By the independent radial structure, angular orthogonality and (12), for a radial harmonic component u(r)Y_l(θ) normalized as in §2, its contribution to twice the full quadratic form (6a) is

`Q_l(u)= 2 E u²−E[(u')²+λ_l u²/r²]−2κ_l(Eu)²,`              (13)

where all radial expectations use the normalized r^{n+p−1}e^{−r²/2} measure. Cross terms between different harmonics vanish: the angular operator is diagonal by the previous calculation and radial averaging is independent. The sum identity extends from finite harmonic sums by L² contraction and Parseval of the Dirichlet terms.

For l=0 the radial operator has eigenvalues 2j, j≥0, by the same Laguerre argument with α=0, β=(n+p)/2; the constant mode j=0 has its positive term canceled by κ_0=1, j=1 gives zero, and all higher modes are strictly negative. This also covers the entire even sector in n=1. To justify the l=0 spectral integration when n=1 and p≤1, the smooth even radial input u(r) becomes v(s)=u(√(2s)) with bounded derivative at zero (u'(r)=O(r)); the Laguerre boundary term s^β e^{-s} v(s)P'_j(s) tends to zero since β>0. Thus the derivative Parseval proof from §2 applies with an outer cutoff only, then by weighted-norm convergence. For n≥2 the other even components may be approximated by inner cutoffs after subtracting the radial angular average: g−E_θ g(rθ)=O(r²) and gradient O(r) near zero for smooth even g. This gives vanishing weighted derivative cutoff error in every p>0. The l=0 null space is exactly the span of 1 and r² (including the centered radial Laguerre j=1 mode).

For even l≥2 define the radial operator on its finite-energy domain by the form already analyzed in §2,

`L_l u=−u''−[(n+p−1)/r−r]u'+λ_l u/r².`

Let B_l(u,h)=2E(uh)−E(u'h'+λ_l uh/r²) be the symmetric bilinear form of 2−L_l. A key elementary identity is

`(2−L_l)r²=2(n+p)−λ_l=:D_l.`                        (14)

The function r² belongs to the radial weighted energy space for all l, and integration by parts against a smooth compact radial function supported away from zero, then continuity in the norm, shows B_l(r²,h)=D_l E h throughout the completion. In particular B_l(r²,r²)=D_l(n+p).

Write

`u=a r²+h,quad a=Eu/(n+p),quad Eh=0.`

Then the bilinear cross term vanishes exactly, and (13) becomes

`Q_l(u)=a²(n+p)[D_l−2κ_l(n+p)]+B_l(h,h).`             (15)

We claim B_l(h,h)≤0 on zero-radial-mean h and equality only for h=0. For α_l>2 all eigenvalues of L_l are >2, so this is immediate. For α_l=2 the kernel of 2−L_l is its ground mode r²; this has nonzero mean, so the claim again holds. For α_l<2, spectrum (8) shows exactly one positive direction (the j=0 mode) and all remaining diagonal entries strictly negative. Also D_l>0, so r² is strictly B_l-positive. Its B_l-orthogonal complement is negative definite: in eigen-coordinates let the positive coefficient be c_+=2−α_l>0 and use the weighted negative-tail norm ‖·‖_−²=Σ_{j≥1}(α_l+2j−2)|x_j|². If v=r² then c_+v_0²>‖v_-‖_−²; and B_l(v,h)=0 implies c_+v_0 h_0=〈v_-,h_-〉_−. Cauchy–Schwarz gives c_+h_0²≤[‖v_-‖_−²/(c_+v_0²)]‖h_-‖_−², a strict factor below one. Thus B_l(h,h)<0 unless h=0. This proves the claim in all cases, including the zero-mode boundary. It follows from (15) that this sector is nonpositive exactly when

`κ_l(p)≥1−λ_l/[2(n+p)].`                             (16)

Sufficiency uses the just-proved negative definiteness. Necessity is the test u=r² (approximable by smooth cutoffs in a harmonic sector if needed); a positive coefficient in (15) would give a positive tangent. We next show that this never happens for even l.

### Exact eigenvalue comparison

Let l=2m. For m=1, (12) gives κ_2=p/(n+p); λ_2=2n, so (16) holds with equality, and (15) shows that only u=a r² gives a null direction. These are exactly the homogeneous harmonic quadratic variations.

For m≥2 and p≥2m−2, all factors in (12) are nonnegative. Write each as 1−t_j with t_j=(n+4j)/(n+p+2j)∈[0,1]. The elementary product bound ∏(1−t_j)≥1−Σ t_j follows by induction. Moreover

`Σ t_j≤ [m n+2m(m−1)]/(n+p) = λ_{2m}/[2(n+p)],`

with strict inequality for m≥2 because the term j=1 has denominator n+p+2 strictly greater than n+p. Thus (16) holds strictly. If p<2m−2, the right side of (16) is strictly less than 1−m≤−1, since λ_{2m}/[2(n+p)]=m(n+2m−2)/(n+p)>m. But κ_l≥−1 by the Markov contraction, so (16) is also strict in this range. This proves nonpositivity for all real p>0 in all even sectors, strictly negative for every nonzero l≥4 component. Combining with l0 and l2 gives the exact even null space: constants and homogeneous quadratic variations.

Below the threshold of Theorem A the odd degree-one Cauchy multiplier is strictly <1 and the higher odd spectrum strictly >2; hence no nonzero odd null direction exists. In n=1,p<1 the same conclusion follows from §4. In the weighted H¹ tangent completion, the only total null directions below threshold are therefore exactly constants and homogeneous quadratic variations, the additive constant and linear-coordinate affine invariances of J_p. For actual smooth bounded-derivative tangents the same statement means that any null tangent must belong to that finite-dimensional family (quadratics themselves are in its weighted closure, or realized by actual affine changes). At the threshold no classification of any additional odd kernel is needed. Above the threshold the already constructed odd variations yield positive actual counterexamples; even variations remain nonpositive. This completes the full constrained Gaussian Hessian classification.

## 9. Source and attribution scope

- BPS, *On Ball's conjectured Santaló type inequality*, arXiv:2602.20325v3, establishes the original even-polar second-moment case including functional Corollary 1.4. The present counterexamples remove evenness, replacing it by exact centering of both densities, so do not contradict their theorem.
- Earlier all-positive directional moment polarity and sharp full fourth-joint inequality packets retain the evenness hypothesis. Counterexamples here show this hypothesis cannot generally be replaced by centering; in particular they cover p=4 in low dimensions and sufficiently high p in every dimension.
- D. Faifman, arXiv:2012.12159v3 Conjectures 8.7, 8.9, concerns a coupled exponential integral. Our previously published counterexample and exact threshold for that functional used the antipodal self-duality construction and the same constant λ_*; the immutable proof packet in §1 is expressly imported. A counterexample to a single even moment does not imply a counterexample to the full exponential inequality at any specified coupling. This article neither repeats that earlier coupled result nor claims odd spectral instability implies full coupled failure in dimension one.
- The new content is the odd tangent threshold of the **single-moment** functional for all n,p, actual smooth both-centered/self-dual improving examples above threshold, explicit polynomial tests, and the exact high-dimensional relation. The full centered Gaussian Hessian classification is included through the independent even-sector comparison in §8. No global inequality or nonlinear local maximality below threshold, and no global even-polar inequality beyond the separately proved moment orders, is asserted.

Fresh prior and own repository scope gates and independent cold reconstruction receipts pending.

## Final independent and source verification receipt
All four independent mathematical reconstructions (director, discovery, combinatorics, prior lanes) returned HARD on the exact 40,196-byte full centered Hessian proof, including the weighted moment perturbation with exact antipodal self-duality and both centers, Laguerre spectral completeness/energy identity and singular-center continuity, finite positive witnesses and cutoff, n=1 p>1 onset, monotone n≥2 threshold and high-dimensional Gamma/Beta series limit, rational p=4 exact n9/n10 dimension certificate, and the full even angular eigenvalue/radial rank-one negative complement delta. Both discovery and combinatorics independently recomputed or verified the rational n9/n10 fractions. The original BPS even p=2 theorem, earlier all-p directional and exact p4 even joint claims, and prior Faifman coupled-exponential proof/self-dual construction are explicitly credited and distinguished. Fresh current primary and focused Hessian searches plus WRS 14,045 / AIRR 5,340 broad scope scan clear for this single-moment threshold, and director's own main aa6c40ce broad aliases NonsymmetricCenteredJointMoment/OddGaussianThreshold/FaifmanJointMoment zero matching own papers (prior coupled work distinct). The verified claims are full ordinary centered Gaussian Hessian, actual both-centered self-dual counterexamples from odd positive tangents, exact p4 odd onset and high-dimensional threshold relation; no global below-threshold or nonlinear local maximum, all-moment global even proof, or new coupled-exponential counterexample claim.
