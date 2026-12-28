# Sharp quantitative covariance gap for area versus boundary measure of every planar convex body

Internally audited theorem, two independent cold mathematical reviews passed; historical priority provisional, no first p=2 claim. 

## Source and exact prior

Eric Shen, *The Zaporozhets–Tarasov Conjecture on Mean Distances*, arXiv:2608.06470v3, https://arxiv.org/html/2608.06470v3, explicitly proves the unquantified second moment statement for arbitrary planar convex bodies in Corollary 2.8 and §3 (v1 presents first moment and the stronger algebra used below). Its Lemma 2.7 and equation for the minimum of F(x,y) are exact prior. Lotnikov arXiv:2608.14848v1 Conj2 asks all p≥1, proves all p for centrally symmetric planar bodies and gives higher-dimensional counterexamples; Shen and Tokmachev separately prove p1 and restricted convex order results. The present theorem is a sharp quantitative matrix gap extracted from Shen's unused algebraic remainder and its mixture formula; not an independent first p=2 proof. All p≥1 for arbitrary planar nonsymmetric bodies is not claimed. The earlier lower perimeter bound is prior Shen arXiv:2611.21661 and his later v3. Ordinary exact source queries show no explicit quantitative covariance constant; final direct registry gate pending.

## Theorem

Let K⊂R² be any compact convex body with nonempty interior, area |K| and perimeter P(K). Let X be uniformly distributed in K by normalized area and Y uniformly on ∂K by normalized arclength, with independent copies X',Y'. Then in positive-semidefinite order,

 Cov(Y)−Cov(X) ≽ (2/3)(|K|/P(K))² I₂.                       (1)

In fact the inequality is positive definite after subtracting the displayed scalar matrix for every such K. The universal scalar coefficient 2/3 is optimal and is approached by rectangles of aspect ratio tending to zero in the short-axis projection. In particular,

 E|Y−Y'|²−E|X−X'|² ≥ (8/3)(|K|/P(K))².

No sharpness claim for this last trace inequality as a scalar separately; the sharp constant of the matrix inequality is the claim.

## 1. Strengthened one-dimensional endpoint inequality

Use the exact setup of Shen Theorem 2.3, Proposition 2.5 and Lemma 2.7. Let φ decreasing and ψ increasing probability densities on [0,1], with CDFs Φ and Ψ, and H=Φ−Ψ, A=∫H>0. The occupation density is p=H/A, endpoint mixture q=(φ+ψ)/2. Write U,V independent uniform[0,1], X₀=TU, Y₀=1−SV, where T,S∈[0,1] are mixing variables, as in Shen's Khintchine representation. All relevant moments exist. To avoid zero denominators assume absolutely continuous probability densities; this ensures ET, ES>0 and A<1. Cases with atoms could be treated by limits, not needed below.

Put z=(ET−ES)/2, e=ET(1−T)+ES(1−S), k=ET(1−T)−ES(1−S), where expressions such as ET(1−T) mean E[T(1−T)]. For clarity set t=ET=1−A+z, s=ES=1−A−z; E Y₀−E X₀=A=1−(t+s)/2. Let Q have density q and Z density p.

Claim:
 12(Var Q−Var Z) ≥ 2A² + [(1−A)²/(A(A+2))] z² ≥ 2A².       (2)

We reconstruct low-order moments and Shen's minimization explicitly. The endpoint mixture has
 EQ=(t/2+1−s/2)/2=1/2+z/2,
 E Q²=(ET²/3+1−s+ES²/3)/2.
Since ET²+ES²=t+s−e=2(1−A)−e, direct subtraction gives
 12 Var Q=1+2A−2e−3z².                                      (3)

For any integer m≥0, E Z^m=(E Y₀^{m+1}−E X₀^{m+1})/((m+1)A), by integrating x^m against H and applying Fubini. In particular (the explicit algebra in Shen v3 lines 206–237),
 EZ=1/2+(z+k)/(6A),
 EZ²=1/3+(z+k)/(6A)−[E T(1−T)²+E S(1−S)²]/(12A),
where the latter notation means E[T(1−T)^2]+E[S(1−S)^2]. Subtracting the square of EZ gives
 12 Var Z=1−[E T(1−T)²+E S(1−S)²]/A−(z+k)²/(3A²).
Cauchy–Schwarz bounds E[T(1−T)²]≥(E[T(1−T)])²/t, and similarly for S. Consequently
 12 Var Z≤1−Λ,
 Λ=(e+k)²/(4At)+(e−k)²/(4As)+(z+k)²/(3A²).                (4)

Shen's auxiliary B is 1+A−A²/2−2z²−e. His v3 quadratic expression reads
 Λ−2(1−B)=F(x,y)
 = x²/(At)+y²/(As)+(z+x−y)²/(3A²)+2A−A²−4z²−2x−2y,
where x=(e+k)/2, y=(e−k)/2. For an independent verification of the exact lower remainder, substitute x=At+u, y=As+v. Linear terms in u,v cancel; t+s=2(1−A), t−s=2z. This gives
 F=A²−4z² + u²/(At)+v²/(As)+[(1+2A)z+u−v]²/(3A²).
Weighted Cauchy–Schwarz (or direct least squares minimization) yields
 u²/(At)+v²/(As)+[(1+2A)z+u−v]²/(3A²)
 ≥ ((1+2A)z)²/(At+As+3A²)
 = ((1+2A)z)²/[A(A+2)].
Thus, precisely as Shen v3 lines 278–284,
 F≥A²−(4A−1)z²/[A(A+2)].                                    (5)

The source discards this remainder after verifying nonnegativity. Instead retain it. Subtract (4) from (3), substitute Λ=2(1−B)+F = −2A+A²+4z²+2e+F, then use (5):
 12(Var Q−Var Z) ≥ A²+z²+F
 ≥2A² + [1−(4A−1)/(A(A+2))]z²
 =2A² + [(1−A)²/(A(A+2))]z².
This proves (2). No hidden estimate of a signed pair or independence of endpoints needed; only their individual distributions.

## 2. Apply to all projections

First assume K smooth and strictly convex. Fix any unit direction, rotate and isotropically rescale by its positive width w to a convex body K₀ whose projection onto x is [0,1]. Let area a=|K₀|=|K|/w², perimeter P₀=P(K)/w. Describe K₀ by lower convex graph g, upper concave graph f, on [0,1]. Their derivatives b=g', a'=f' (use a' as slope symbol only here, not derivative of area); W=f−g, W(0)=W(1)=0 and ∫W=a. The normalized area projection density is p=W/a. The true boundary density is r/P₀, with r=√(1+f'²)+√(1+g'²). For each real slope t let
 r_t=|f'−t|+|g'−t|, R_t=∫_0^1 r_t>0, q_t=r_t/R_t,
 φ_t=(r_t+f'−g')/R_t, ψ_t=(r_t−f'+g')/R_t.
Exactly as in Shen v1 §§1,3 slope-mixture formula (the v3 §3 uses direct square-root-slope densities), φ_t decreases and ψ_t increases, are nonnegative probability densities, and their CDF difference equals 2W/R_t. Hence their occupation law is the same p for every t and the corresponding A_t=2a/R_t. Integrability of slopes follows from finite perimeter. All A_t∈(0,1). Apply (2):
 Var(q_t)−Var(p) ≥ A_t²/6.                                  (6)

The positive absolute-slope mixture identity is
 √(1+s²)=½∫_R |s−t| (1+t²)^(-3/2) dt.
It gives q=∫q_t α(dt), where α(dt)=R_t/[2P₀(1+t²)^(3/2)]dt is a probability law. By the variance decomposition for mixtures,
 Var(q)−Var(p) ≥ ∫ [Var(q_t)−Var(p)] α(dt)
 ≥ (1/6)∫ A_t² α(dt)
 ≥ (1/6)(∫ A_t α(dt))².
But the expectation is exact:
 ∫ A_t α(dt)=(a/P₀)∫_R(1+t²)^(-3/2)dt=2a/P₀.
Consequently Var(q)−Var(p)≥(2/3)(a/P₀)². Returning to original x coordinates multiplies both variances by w². Since w²(a/P₀)²=(|K|/P(K))², every unit direction u obeys
 Var<Y,u>−Var<X,u> ≥ (2/3)(|K|/P(K))²,
which is exactly the matrix inequality.

## 3. General planar bodies, strictness and sharpness

Approximate arbitrary K in Hausdorff metric by smooth strictly convex bodies with nonempty interior. Widths, areas and perimeters converge, as do normalized area and arclength measures weakly (the latter by standard weak continuity of convex curvature/support measures, the same prior invoked by Shen). All measures have common bounded support, so directional variances converge. This proves (1) for all K.

For strictness beyond the displayed bound even after approximation, retain the variance of A_t in Jensen: the gap exceeds the right side by at least (1/6) Var_α(A_t) in normalized coordinates. Show a positive lower bound for this variance along the approximants of a fixed K in a fixed direction. Their normalized areas a_n→a_*>0 and perimeters P_n→P_*>0; for all large n take a_n≥a_*/2 and P_n∈[P_*/2,2P_*]. Elementary slope bounds give
 R_{n,t}≤P_n+2|t|,    R_{n,t}≥2|t|−P_n.
Also R_{n,t}≥∫|W_n'|≥2 max W_n≥2a_n (W_n has zero endpoints).
Choose t in I=[−1,1], then R_{n,t}≤2P_*+2=:C. Choose J=[T,T+1] for a fixed sufficiently large T with 2T−2P_*>2C, then R_{n,t}>2C. Therefore A_{n,t} on I is ≥2a_n/C while on J it is ≤a_n/C; their separation is at least a_*/(2C)>0. The density of α_n on either fixed compact interval is uniformly bounded below by (2a_n)/(2P_n(1+t²)^(3/2)), so both interval masses are bounded below uniformly by positive constants. For independently drawn t,t' from α_n, identity Var A=½ E(A_t−A_t')² shows a uniform positive variance lower bound. Passing to the limit retains strictness in every unit direction. As the covariance difference minus the scalar right side is a symmetric 2×2 matrix strictly positive in every direction, it is positive definite. No uniform strict factor greater than 2/3 over all K is possible.

For sharpness take rectangle with side lengths L,b>0 and short-axis direction y (center the rectangle). Interior variance b²/12. Along the two long edges, the boundary y coordinate is ±b/2 with equal weights; along the two short edges it is uniform on [−b/2,b/2]. Total long-edge surface fraction L/(L+b). Hence
 Var_y(Y)−Var_y(X)= [L/(L+b)] b²/6.
Area²/perimeter²=L²b²/[4(L+b)²]. The ratio of short-axis variance gap to area²/perimeter² is exactly (2/3)(1+b/L)→2/3 as b/L→0. Thus 2/3 is the largest constant in a universal matrix lower bound of form (1). Every rectangle in the sequence is a full-dimensional body; limiting degenerate rectangle is not used as an equality case.

## Scope and source correction

The scalar source p=2 inequality already appears explicitly in Shen v3; this quantitative conclusion and sharp constant are a refinement obtained by retaining his nonnegative quadratic remainder and Jensen variance. We credit the entire source reduction and algebra rather than imply first p=2 resolution. The trace lower bound follows by taking traces and multiplying by 2, since E|Y−Y'|²=2 tr Cov(Y). The extremal coefficient is sharp for the matrix ordering, not asserted sharp for trace's scalar functional. No claim about all higher powers, 3D, or external acceptance.

Direct live priority gate now confirmed by independent prior worker: WRS exact Shen2608.06470=0, Tokmachev2607.08869=0; broad convex order/mean distance results include WRS-P006396 strict convex containment mean distance, separate. Diderot and conventional relevant checks found only the source and cited adjacent works, no exact quantitative 2/3 covariance gap. This check does not undo prior attribution for Shen's entire p=2 theorem or prove exhaustive priority.