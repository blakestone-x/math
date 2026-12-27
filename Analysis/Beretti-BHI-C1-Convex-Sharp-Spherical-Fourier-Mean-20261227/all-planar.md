# All planar convex bodies: sharp spherical Fourier perimeter coefficient and complete equality classification

AI-assisted manuscript dated 27 December 2026. Independent internal mathematical/source audits passed; priority provisional.

## 1. The theorem

For every planar compact convex body K with nonempty interior, write P=H¹(∂K), use unnormalized arclength dω on the unit circle, and Fourier convention \widehat f(\xi)=∫e^{−2πi ξ·x}f(x) dx. Then
\[
 \limsup_{R\to\infty} R^3\int_{S^1}|\widehat{1_K}(R\omega)|^2\,d\omega
 \le P/\pi^2. \tag{1}
\]
All equality cases are as follows.

After translating, K must be the convex hull of a closed antipodally symmetric subset of a circle centered at 0 of some radius r>0. Its flat sides occur in countably many opposite pairs, indexed by j, each member with length ℓ_j>0 and support distance h_j>0 from 0. Put L_0=P−2Σ_j ℓ_j≥0; this is exactly the arclength of the remaining circular contact set, not assumed to be a finite union of arcs. The full asymptotic in this class is
\[
 R^3\int_{S^1}|\widehat{1_K}(R\omega)|^2\,d\omega
 =\frac{L_0}{2\pi^2}[1-\sin(4\pi Rr)]
 +\sum_j\frac{\ell_j}{\pi^2}[1-\cos(4\pi Rh_j)]+o(1). \tag{2}
\]
Thus equality in (1) holds exactly for such bodies whose distances satisfy the following arithmetic condition: for every finite-support integer relation
\[
 k_0 r+\sum_j k_j h_j=0,\qquad
 3k_0/4+\tfrac12\sum_j k_j\in\mathbb Z. \tag{3}
\]
Here the radius variable and coefficient k_0 are included only if L_0>0; otherwise k_0=0. More precisely, (3) means that the second assertion must hold whenever the first assertion does. No finite-side or positive curvature hypothesis.

The disk has no flat sides, and attains equality. Every centrally symmetric regular polygon has only a single distinct support distance, and attains equality. A rectangle with unequal positive half-side lengths a,b is cyclic and symmetric, but attains equality iff a/b is irrational or, in lowest rational terms, numerator and denominator are both odd. In particular a rectangle of ratio 2 fails equality despite all opposite sides aligned. A disk truncated symmetrically by two opposite parallel chords at distance h<r, with h/r irrational, is a nonpolygonal equality case with both circle and facet contributions. There is no assertion of pointwise convergence in general.

## 2. Angular decomposition and exact one-cap energy for arbitrary convex boundaries

All convex planar boundaries are rectifiable Lipschitz curves locally; the outer normal n(x) exists for arclength-a.e. x. The supporting inequality n(x)·(y−x)≤0 holds everywhere that normal is defined. Divergence (valid for convex Lipschitz domain) gives
\[
 \widehat{1_K}(R\omega)=-(2\pi iR)^{-1}F_R(\omega),\quad
 F_R(\omega)=\int_{\partial K}e^{-2\pi iR\omega\cdot x}
                     (\omega\cdot n(x))\,d\ell(x).
\]
Let ψ≥0 smooth supported in a small angular cap around e of radius <1/20. Take χ_+(n) smooth, [0,1]-valued, equals 1 near supp ψ, supported in cap radius <1/10 around e, and χ_−(n)=χ_+(−n). They have disjoint supports. Let F_{±,R} be F_R with normal cutoffs χ_±, and let the residual have amplitude 1−χ_+−χ_−. We prove
\[
 \|\sqrt\psi (F_R-F_{+,R}-F_{-,R})\|_2=O_\psi(R^{-1}), \tag{4}
\]
and, even allowing an arbitrary bounded measurable boundary multiplier a(x) (which need not be continuous or BV),
\[
 R\int\psi |F_{\pm,R}[a]|^2\,d\omega
 \longrightarrow
 \int_{\partial K}|a(x)|^2\psi(\pm n(x))\,d\ell(x). \tag{5}
\]
Here F_{\pm,R}[a] includes a alongside χ_±. Equation (5) concerns each same cap separately only; (4) is for the original unweighted full boundary, not arbitrary measurable boundary multipliers.

For (4), fix ω in supp ψ, choose unit p perpendicular to ω. Parametrize upper and lower boundary as x=uω+f(u)p, over the projected interval, with f concave on upper graph and convex on lower graph. Each graph is locally Lipschitz in the interior, differentiable a.e., f′ monotone. Boundary pieces above interval endpoints are line segments parallel to p (or singletons) and have normals ±ω arclength-a.e.; residual vanishes there. Else ω·n dℓ equals −f′du on upper and +f′du on lower. At residual nonzero directions the angular separation from ±ω is fixed, uniformly in ω, so |n·p|≥c>0 and |f′|≤C. As function of the scalar slope z, the residual amplitude ±z[1−χ_+(n(z))−χ_−(n(z))] is smooth, supported in |z|≤C, with uniform sup and total variation, because n(z)=±(p−zω)/sqrt(1+z²). Composition with monotone f′ therefore gives uniformly bounded variation in u and sup norm, even if endpoint slopes diverge; extension by zero outside interval adds at most two bounded jumps. Fourier transform of the resulting BV function at frequency R is O(R^{-1}) by its distributional derivative as a finite measure (equivalently finite differences in L¹). The phase is just Ru. Sum both branches to get uniform pointwise O(R^{-1}) and (4). This is the planar strengthening of BHI's nonsingular method; crucially no continuous normal or L² difference bound needed.

For (5), use plus cap; minus analogous. For any two points with regular normals in enlarged cap, supporting inequalities imply |(x−y)·e|≤c_0|P_{e^\perp}(x−y)| with c_0 small. Points with these normals lie on the upper graph X(u)=u e^\perp+f(u)e. The projection interval is bounded; f locally Lipschitz on its interior, differentiable a.e. The cap-normal support has bounded slope and may approach endpoints; no uniform endpoint collar is needed. Endpoint vertical segments have normals perpendicular to e and do not contribute. Set vector amplitude
\[
 B(u)=a(X(u))\chi_+(n(X(u)))\,n(X(u))\sqrt{1+f'(u)^2},
\]
defined a.e. and extended by 0 to the real line outside interval. It is bounded, measurable, compactly supported, and L¹ translation continuous; f may be assigned arbitrary values outside interval in expressions where B=0.

Expand R∫ψ|F_+[a]|² and substitute second projected coordinate u+v/R:
\[
 \int du\,dv\,\int_{S^1}\psi(\omega)(\omega\cdot B(u))
  (\omega\cdot\overline{B(u+v/R)})
  e^{2\pi iR\omega\cdot(X(u+v/R)-X(u))}\,d\omega.
\]
Whenever both amplitudes nonzero the secant property gives tangential phase derivative in ω bounded below by c|X(u+v/R)−X(u)| on supp ψ. As in BHI, repeated angular integration by parts bounds the inner expression by C_N(1+|v|)^{−N}, uniformly in R,u, since |X(q)−X(u)|≥|q−u| and angular derivatives only affect fixed vector amplitudes and ψ. It is identically 0 when either amplitude vanishes. The u range remains bounded.

For fixed v on bounded v ranges, one can replace B(u+v/R) by B(u) with integrated-u error at most C||B(·+v/R)−B||₁→0, without using the large-v bound for the replaced integrand. At a.e. relevant u inside projection interval, f differentiability gives R(X(u+v/R)−X(u))→v(e^\perp+f′(u)e); for p with zero amplitude the integrand is zero. Bounded convergence in u yields the tangent expression for every fixed v. The original uniform rapid decay and Fatou (or limits of the integrated-u expressions) then justify integrated-v convergence; the limiting same-normal tangent kernel has the same rapid bound. This argument handles singular normal variation and arbitrary measurable a.

At x=X(u), convert v to Euclidean tangent coordinate w=v(e^\perp+f′e); one factor sqrt(1+f′²) converts dv to dw, leaving dℓ for the other. Project ω onto tangent line on the positive hemisphere relative to n. Its coordinate ζ has arclength Jacobian 1/(ω·n). Fourier inversion of the smooth compactly supported projected test ψ(ω)(ω·n)²/(ω·n) at ζ=0 gives ψ(n), exactly. For the negative branch use |ω·n|, yielding ψ(−n). Since χ equals one where ψ is nonzero, (5) follows. This recovers the exact same-cap energy of the C¹ companion without continuity and with arbitrary measurable restriction.

Write S(ψ)=∫ψ(n(x))dℓ and S^−(ψ)=∫ψ(−n(x))dℓ. By (4),(5) and triangle inequality,
\[
 \limsup_R R^3\int\psi |\widehat{1_K}|^2
 \le(\sqrt{S(\psi)}+\sqrt{S^-(\psi)})^2/(4\pi^2).
\tag{6}
\]
Sum over finite smooth nonnegative angular partition of unity by small caps and use (sqrt A+sqrt B)²≤2(A+B), obtaining (1). This is a limsup bound, not an all-frequency finite constant. Disk Bessel asymptotic gives sharp coefficient (also follows from (2)).

## 3. Necessity of cyclic geometry

Suppose equality in (1). If area measures S and S^− differ, some nonnegative smooth small-cap ψ≤1 has unequal masses: smooth tests separate finite measures, decompose by small caps, positive/negative parts can be handled by smooth nonnegative differences. Its strict arithmetic-geometric mean gap in (6), together with a small-cap partition of 1−ψ, forces strict global deficit. Thus S=S^−; Minkowski uniqueness for full-dimensional convex bodies implies K and −K translates. Center K to make K=−K.

Call a flat side a nontrivial maximal line segment of the boundary. Such sides are at most countably many by disjoint relative interiors of positive arclength. The area-measure atom at a direction n is exactly the length of its supporting face (zero if singleton). If a direction n_0 belongs to support of area measure, has singleton supporting face {x_0}, and x_0 not parallel to n_0, then central symmetry gives opposite singleton {−x_0}. Compactness and supporting inequalities imply all support points for normals near n_0 lie near x_0, and those near −n_0 near −x_0: any countersequence has a subsequential limit belonging to the unique limiting face. Shrink angular patch and enlarged normal cutoffs so the chord between any two such opposed points has tangential projection onto ω^\perp uniformly bounded below for ω in small patch. Opposed-cap mixed kernel now has uniformly nonstationary angular phase, so by the same repeated integrations by parts it is O_N(R^{−N}); amplitudes bounded and perimeter finite. Choose ψ positive on neighborhood of n_0 within patch; S(ψ)>0 by support assumption. By (4),(5), actual local energy then tends to (S(ψ)+S^−(ψ))/(4π²), strictly below (6)'s symmetric upper bound. Partition remainder as before. Contradiction. Therefore every singleton-face normal in supp S has supporting point parallel to normal. This suffices arclength-a.e. off flat sides, since normal always exists arclength-a.e., normal outside supp S has zero preimage measure, and the points with a facet normal lie on that face.

We next show all opposite facet pairs are tangentially aligned. Fix side normal n with support distance h>0, tangent coordinate interval I of length ℓ>0 along unit t⊥n, so points hn+ut, u∈I. Opposite face has tangent interval J=−I and points −hn+ut. In sufficiently small cap about n, their exact amplitudes, for ω=n cosθ+t sinθ, are
\[
 A_R=\cos\theta e^{-2\pi iRh\cos\theta}\widehat{1_I}(R\sin\theta),\quad
 D_R=-\cos\theta e^{2\pi iRh\cos\theta}\widehat{1_J}(R\sin\theta).
\]
For smooth cap ψ, substitution s=R sinθ and interval-transform bound C min(1,|s|^{-1}) give by DCT and Fourier Plancherel
\[
 R\int\psi|A_R|^2\to\psi(n)\ell,\quad
 R\int\psi|D_R|^2\to\psi(n)\ell,\quad
 R\int\psi A_R\bar D_R
 =-\psi(n)e^{-4\pi iRh}|I\cap J|+o(1). \tag{7}
\]
Indeed R(cosθ−1)→0 at fixed s and R dθ=ds/cosθ; interval-transform product integrable, while 1_I,1_J inner product is overlap length. The normal cutoffs on these two facets equal one, consistent with (7).

If overlap o=|I∩(−I)|<ℓ, choose ψ≤1 equal one near n with support in a sufficiently small cap about n. By (5) with a the indicator of all other boundary points on each sign, their normalized weighted L² norms have limsup at most sqrt δ each, where δ=S(ψ)−ℓ tends to zero as cap shrinks; central symmetry for the other mass. The normalized facet-pair local L² norm limsup ≤sqrt(2ℓ+2o) by (7). Residual (4) negligible. Thus local squared F energy limsup ≤(sqrt(2ℓ+2o)+2sqrt δ)². For δ sufficiently small this is strictly below 4S(ψ)=4(ℓ+δ). This gives strict global gap after partitioning 1−ψ as in (6), contradiction. Hence o=ℓ, I=−I up to endpoints, and every facet is centered tangentially at hn.

Now parametrize entire boundary by arclength x(s), 0≤s≤P periodically. The function g(s)=|x(s)|² is absolutely continuous. Off the union of relative interiors of all flat sides, at arclength-a.e. s the supporting point x(s) is parallel to its normal by singleton-face analysis; thus g′(s)=2x(s)·x′(s)=0 almost everywhere there. On each flat side, centered tangent interval implies its two endpoints have equal norm, hence integral of g′ over that entire side equals zero. For any two parameters outside the open facet interiors, intervening arc (take either orientation) contains each intersected facet interior completely, except possible endpoints of zero measure. Countable additivity of Lebesgue integrals for integrable g′ and its zero value off facets show the endpoint g values agree. Thus all nonfacet-interior points lie on a circle of one radius r>0, including every endpoint and every extreme point. The nonfacet-interior set is compact (relative open facet interiors removed) and antipodally symmetric. Convex hull of that set equals K since all flat side interiors are segments joining its points and boundary determines K. This is necessary cyclic geometry even when a singular curvature measure is present; no assumption that the contact set has intervals.

Conversely if K is convex hull of closed antipodally symmetric subset of radius-r circle with full interior, the contact set C=∂K∩rS¹ is precisely the nonfacet-interior boundary: each complementary open arc of the closed subset has a straight chord as boundary, and no noncircle boundary point can be extreme (extreme points of a compact convex hull lie in the generating compact set). Every flat side endpoints are on circle so tangential interval is symmetric. Circle-contact arclength is L_0; for almost every x in C the boundary tangent exists and agrees with circle tangent (also since x/r is a supporting normal, unique arclength-a.e.). This proves all geometry assertions required for (2).

## 4. Exact full energy for the cyclic class, including arbitrary closed contact set

We derive (2) independently of equality assumption, for every symmetric cyclic hull. Fix finite angular partition ψ_i with enlarged normal cutoffs χ_{i,±}. In each patch approximate F_R by F_{i,+}+F_{i,-} using (4). Regard normalized boundary amplitudes as vectors with components sqrt(Rψ_i) times these functions; their total squared norm is R∫|F_R|² +o(1), since residual norm O(R^{-1/2}) and main vector bounded by (5) and triangle. The full answer then is this squared norm divided by 4π². 

Decompose boundary into circular contact part C and countably many opposite facet pairs. For any fixed finite list of facet pairs keep their contributions in each cap along with C, discard remaining pairs of total length T. By (5) applied to indicators of discarded boundary, the normalized direct-sum squared norms for each sign separately tend to Σ_i∫ ψ_i(±n)1_tail dℓ=T. Their sum has norm limsup≤2sqrt T. The original normalized full vector bounded by 2sqrt P via (5), and same for any fixed retained vector (norm bounded by 2sqrt P). Thus replacing original by retained changes squared norm by at most O(sqrt(P T)) in limsup. This is uniform in R in the limsup sense, and sufficient by choosing finite lists with T→0. Importantly (4) is used only for original full boundary, while all cut-off restricted components use exact (5).

For a retained facet pair j, the only leading angular contributions are at its two opposite normals; (5) shows each individual side/sign energy weakly converges to measure supported at its matching normal, even if an extra smooth angular multiplier is inserted. More specifically tests ψ_i times an extra smooth test still satisfy (5) with same χ cutoffs. Therefore mixed products of different retained pairs vanish by Cauchy–Schwarz and disjoint small neighborhoods of their distinct two-point sets of normals. To detail: split any patch by smooth angular weights forming partition of unity, one supported near the first pair normals and excluding second, another outside a smaller neighborhood of first; on each part at least one vector norm tends to zero. The other is uniformly bounded. Similarly cross products of C and any fixed facet pair vanish: by (5), each sign of C has limiting energy measure with angular density r1_A, reflected as appropriate, where A={n:rn∈C}, so choosing neighborhoods of the two facet normals of arbitrarily small angular measure makes its energy arbitrarily small there; outside these neighborhoods the facet energy tends to zero. Summing finite patches proves asymptotic orthogonality. No assumption that neighborhoods exclude infinitely many other sides; only finitely many retained at this stage.

For one facet pair, formula (7) at the normal n, I=J, gives local normalized F squared energy ψ_i(n)2ℓ_j[1−cos(4πRh_j)]+o(1). At the opposite normal same expression times ψ_i(−n); in patches excluding these directions contribution vanishes by (5). If a facet lies within a cutoff but its normal outside supp ψ_i, again its normalized contribution tends to zero. Summing across patches gives 4ℓ_j[1−cos(4πRh_j)]+o(1).

For C on circle, use its parametrization x=r n, dℓ=r dθ, normal n arclength-a.e. Its amplitude is exactly indicator 1_A(n), where A is compact and antipodally symmetric, not assumed to be regular. Approximate 1_A in L²(S¹) by smooth real even functions a_m, bounded between 0 and 1 (convolution with nonnegative smooth even approximate identity). Same-cap (5) on the *circle* with multiplier a_m−1_A implies cap-normalized energy norms of differences controlled asymptotically by r∫|a_m−1_A|² on the corresponding normal weights; after finite partition normalized vector difference limsup≤2sqrt r ||a_m−1_A||₂. Thus compute for smooth approximation and pass m→∞ in squared norms, uniformly in limsup R. For fixed smooth a_m each cap has unique plus stationary point at n=ω and minus at n=−ω. The phase −2π R r cos(θ−θ_ω) has second derivative +2πRr at plus and negative at minus. Standard one-dimensional stationary phase (smooth amplitude, compact angular cutoffs uniform on supp ψ_i) gives
\[
 \sqrt R\,F_{i,+}[a_m](\omega)
 =\sqrt r\,a_m(\omega)e^{-2\pi iRr+i\pi/4}+o(1),\quad
 \sqrt R\,F_{i,-}[a_m](\omega)
 =-\sqrt r\,a_m(-\omega)e^{2\pi iRr-i\pi/4}+o(1).
\]
Uniformity on supp ψ_i follows unique nondegenerate stationary points and cutoff equal one in fixed neighborhood; even if smooth a_m vanishes there the formula holds with amplitude zero. Signs from ω·n=±1. Thus squared sum equals 2r a_m(ω)^2[1−sin(4πRr)]+o(1). Integrate ψ_i, sum partition, pass m→∞ via norm estimate; r∫1_A=L_0. Circle contribution is 2L_0[1−sin(4πRr)]+o(1) to normalized F energy.

Finite list sum via asymptotic orthogonality now yields exact circle plus finite facet expression with omitted tail norm error O(sqrt(P T)). The expression's omitted series itself bounded by 8Σ_tail ℓ_j=4T, uniformly R. Taking finite lists increasing exhaustively makes discrepancy→0, proving (2) after division by 4π². This proof allows infinitely many facet normals accumulating everywhere and arbitrary measurable circular contact set; no stationary-phase regularity assumed on C itself.

## 5. Arithmetic condition and examples

The nonnegative difference between P/π² and the leading expression (2) is a weighted sum of nonnegative phase deficits. All included weights are strictly positive (omit radius term if L_0=0), total weight finite. Along an equality-achieving sequence R→∞, every included phase deficit must tend to zero. Conversely simultaneous approximation to every included maximal phase along a sequence implies weighted sum tends to zero, by truncating summable weights. Put t=2R. Circle target for t r mod1 is 3/4; each facet target t h_j mod1 is 1/2. Standard continuous-parameter Kronecker approximation says a target vector in finite-dimensional torus lies in closure of {t v mod1:t∈R} iff every integer vector k with k·v=0 has k·target∈Z. The same closure is achieved by arbitrarily large positive t: there are arbitrarily large approximate returns to 0 (compact torus recurrence; partition into finite small boxes yields a recurring subsequence of integer multiples and differences as large as desired), then shift any approximating t by such a return. Apply to every finite list and errors→0, diagonalize to get one t_m→∞ approximating every phase. Necessity direct via relation. This gives exactly (3), including countably many facets.

Regular symmetric polygon: identical h, every integer relation has Σk=0, condition automatic. Rectangle a,b: facet phases have distances a,b. If irrational ratio no nontrivial relation. If a/b=p/q coprime, relation generated by (q,−p); q−p even iff both odd, and e.g. ratio2 violates. L_0>0 example disk symmetrically cut by two opposite chords at h/r irrational, no integer relation, so equality. Ball special case also follows. In the general all-planar theorem equality is therefore not ball-only; in the C¹ subclass, absence of corners combined with cyclic-hull geometry forces no missing circular arc of positive length (a chord meets circle with nonzero angle), hence disk, consistent with C¹ companion. No assertion that every nonsymmetric polygon or noncyclic centrally symmetric body has a universal strict gap quantitative in distance to this family.

Audit targets: BV residual includes projection endpoint segments; same-cap measurable/zero-extension and rapid kernel use *original* product support, replace translated amplitude only for bounded v; strict gap for singleton normals in support, not all normal directions; exact overlap mismatch for facet using (7), cap shrinking before R-limit; AC radial argument with countably many facets; same-cap energy does not require arbitrary-weight offnormal estimate; mixed orthogonality of distinct angular limiting supports; circle L² approximation and −sin phase; countable tail uniform limsup; Kronecker continuous time and radius omission. No public edits.
