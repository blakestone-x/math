# Sharp covariance separation between area and arbitrary norm-arclength on planar convex bodies

## Scope and result

The planar first- and second-moment Zaporozhets–Tarasov inequalities in the Euclidean case are already proved by Eric Shen (arXiv:2608.06470v4); his Corollary 2.9 proof and Section 3 also immediately imply the sharp Euclidean lower coefficient used here. We give the general two-norm extension and characterize every directional equality for general norm-arclength. We also derive a sharpened one-dimensional asymmetric remainder and a self-contained equality proof. These are the new scopes; the Euclidean antecedent is expressly credited.

Let K be a compact convex body with nonempty interior in the Euclidean plane, |K| its area, F any norm on the plane, and P_F(K)=∫_{∂K} F(τ) dℓ its F-perimeter, where τ is the Euclidean unit tangent defined almost everywhere and dℓ Euclidean arclength. Let X be uniform in area and Y_F have probability measure F(τ)dℓ/P_F(K) on the boundary. For every Euclidean unit vector u, with u^⊥ either of its perpendicular Euclidean unit vectors,

**Theorem A.**
`Var(u·Y_F) − Var(u·X) ≥ (2/3) F(u^⊥)^2 (|K|/P_F(K))^2.`

The universal coefficient 2/3 is optimal, for each fixed norm F and each fixed direction u separately. The proof below classifies equality precisely: after normalizing the projected interval to [0,1], the upper and lower graphs must be affine on its two halves, with zero endpoint widths and the calibrated slope conditions in Section 3. In particular equality can occur for genuine polygonal norms, unlike the Euclidean case. In particular, for Euclidean boundary arclength Y,

`Cov(Y) − Cov(X) ⪰ (2/3)(|K|/P(K))^2 I_2,`

and every nonzero vector tests this matrix inequality strictly. It follows that for independent copies, E|Y−Y'|²−E|X−X'|² > (8/3)(|K|/P(K))². The coefficient 2/3 is sharp for the directional/covariance statement; no claim of sharpness for the trace bound. The all-moments planar question is not claimed solved.

**Theorem C.** For every two planar norms F and G, independently chosen, the strict first-moment inequality E G(Y_F−Y_F') > E G(X−X') holds. This includes arbitrary distance norms even when the boundary is measured in a different norm. We prove it by a direct extension of Shen's monotone-endpoint splitting, including endpoint atoms.

## 1. Sharp monotone-endpoint occupation inequality

Let Φ and Ψ be distribution functions on [0,1] of nonnegative probability densities nonincreasing and nondecreasing respectively, allowing additionally an atom of the first law at 0 and of the second at 1. Equivalently, write the endpoint random variables as

`U=T R,   V=1−S R',`                                    (1)

where R,R' are independent uniforms on [0,1], and T,S are arbitrary random variables in [0,1], independently of their respective uniforms. The T and S laws can be taken independent. The equivalence is the one-sided Khintchine representation: a decreasing density f is the mixture of uniform laws on [0,t] with mixing measure −t df(t)+f(1−)δ_1 plus the atom of the endpoint law at 0 put at t=0. This follows by integrating the Stieltjes measure and Tonelli; reflection proves the increasing case. Alternatively all endpoint laws used below are directly of this form via their monotone densities.

Let H=Φ−Ψ≥0 (since Φ(x)≥x≥Ψ(x) in (0,1)), and put

`A=∫_0^1 H(x)dx=EV−EU=1−(ET+ES)/2.`                     (2)

Assume A>0. Let Z have density p=H/A, and W have the equal-mixture distribution q=(Law(U)+Law(V))/2.

**Lemma B.**
`Var(W)−Var(Z) ≥ A²/6.`                                 (3)

This coefficient is already explicit in the proof of Shen v4 Corollary 2.9. Here we prove the additional asymmetric lower remainder (9) and classify equality: the coefficient is sharp at every A∈(0,1], with equality exactly for T=S=1−A almost surely.

Proof. Write

m=1−A, z=(ET−ES)/2,
e=E[T(1−T)]+E[S(1−S)],
k=E[T(1−T)]−E[S(1−S)],
r=E[T(1−T)²]+E[S(1−S)²].

Thus ET=m+z, ES=m−z. First suppose 0<A<1 and both ET,ES>0, so m>0 and m²−z²>0. The mixture law gives

EW=1/2+z/2,
EW²=1/3+A/6+z/2−e/6,

and consequently

`12 Var(W)=1+2A−2e−3z².`                                 (4)

For every integer j≥0, bounded Fubini integrals give

`EZ^j=(EV^{j+1}−EU^{j+1})/((j+1)A).`                    (5)

Indeed ∫_0^1 x^j Φ(x)dx=(1−EU^{j+1})/(j+1); subtract the analogous identity for Ψ. Computing the cases j=1 and j=2 by (1),

EZ=1/2+(z+k)/(6A),
EZ²=1/3+(z+k)/(6A)−r/(12A),

so

`12 Var(Z)=1−r/A−(z+k)²/(3A²).`                         (6)

The moments in (5)–(6) coincide with Shen, arXiv:2608.06470v1 Lemma 2.7, but we now use the mixture variance exactly rather than the first-moment surrogate.

Cauchy–Schwarz on √T and √T(1−T), and on the analogous S pair, gives

`r ≥ (e+k)²/[4(m+z)]+(e−k)²/[4(m−z)]`
`   = e²/(2m)+m(k−ez/m)²/[2(m²−z²)].`                   (7)

Subtract (6) from (4), combine with (7), and let E=e−2Am. Completing the square yields

`12[Var(W)−Var(Z)]`
` ≥ 2A²−3z²+E²/(2Am)+m(k−ez/m)²/[2A(m²−z²)]+(k+z)²/(3A²).`  (8)

The three squares are bounded from below by a single weighted Cauchy–Schwarz estimate, because their linear combination satisfies

`(k+z)−(k−ez/m)−zE/m=(1+2A)z.`

The reciprocal-weight denominator of Cauchy–Schwarz is

`(z/m)²(2Am)+2A(m²−z²)/m+3A²=A(A+2).`

Therefore the square sum in (8) is at least (1+2A)² z²/[A(A+2)]. Since (1+2A)²−3A(A+2)=(1−A)²=m², we obtain the useful stronger formula

`12[Var(W)−Var(Z)] ≥ 2A² + m² z²/[A(A+2)].`            (9)

This proves (3).

The remaining endpoint cases follow by weak approximation: replace T,S by (1−ε)T+ε/2 and (1−ε)S+ε/2 and let ε↓0. Then A_ε→A>0 and all moments in (4)–(6) converge, so (3) and (9) pass to the limit. If A=1, T=S=0 almost surely, q is the equal mixture of 0 and 1, p is uniform, and the variance gap is exactly 1/6. If 0<A<1 and equality holds, (9) implies z=0 (including the limiting zero-mean cases). Hence ET=ES=m>0, so the previous nonsingular argument applies. With z=0 all three squares in (8) must vanish, forcing e=2Am and k=0. It follows from the definitions that ET²=ES²=m−Am=m², so both T and S are deterministic m. Conversely when T=S=m the equalities in (7) and (8) hold with z=k=E=0, giving gap A²/6 exactly. This proves the lemma. ∎

## 2. Direct splitting for all norm-perimeter measures, including endpoint atoms

Fix a Euclidean orthonormal coordinate frame (x,y) with x-axis u and y-axis u^⊥. Translate and dilate isotropically so the x-projection of K is [0,1]. Write K={(x,y):0≤x≤1, g(x)≤y≤f(x)}, with f concave, g convex, both finite and continuous on the closed interval. Endpoint continuity follows from compactness plus interpolation along chords from each endpoint to an interior section. These functions are absolutely continuous: their derivatives are monotone and integrable, and the endpoint limits agree with the function values. Their derivatives a=f', b=g' exist almost everywhere, with a nonincreasing, b nondecreasing. Put W(x)=f(x)−g(x) and ℳ=∫_0^1 W(x)dx=|K|>0. The projected area probability density is p(x)=W(x)/ℳ.

Let c=F(e_y)>0. The interior density of the exact projected F-perimeter measure is

`r(x)=F(1,a(x))+F(1,b(x)).`

Indeed each graph parametrization has derivative (1,a) or (1,b), so its norm-arclength is the indicated F-value times dx. The only vertical boundary segments are at the two projection endpoints; their measure contributes atoms cW(0)δ_0 and cW(1)δ_1. Write P=P_F(K) for the total mass. The normalized projected boundary law q has density r/P and the corresponding normalized endpoint atoms.

The function h(s)=F(1,s) is convex and c-Lipschitz, since |h(s)−h(t)|≤F(0,s−t)=c|s−t|. Thus h(s)+cs is nondecreasing and h(s)−cs nonincreasing. Also

`r(x)≥F((1,a)−(1,b))=c|a−b|`

by the norm triangle inequality. Set d=a−b and introduce two endpoint laws with interior densities

`φ=(r+cd)/P,   ψ=(r−cd)/P,`                           (10)

and respectively an additional atom 2cW(0)/P at 0 and 2cW(1)/P at 1.

They are nonnegative by the preceding inequality, and the densities are respectively nonincreasing and nondecreasing: for example r+cd=[h(a)+ca]+[h(b)−cb], and a↓,b↑, so both terms are nonincreasing. The other sign is analogous. Since ∫d=W(1)−W(0), their total masses are one, including the endpoint atoms. Their equal mixture is exactly q. Their CDF difference, for 0<x<1, is

`H(x)=2cW(x)/P,`

as the atom at 0 accounts for the integration constant. Hence their normalized occupation is exactly p, with normalization parameter

`A=∫H=2cℳ/P>0.`

Apply Lemma B directly. This yields

`Var(q)−Var(p)≥A²/6 = (2/3)c²(ℳ/P)²`

in the normalized coordinates. Undoing the isotropic width normalization multiplies both sides by the square of the width, because area/perimeter has degree one under scaling, proving Theorem A for arbitrary norm F. This direct proof is the normed analogue of Shen v4 §3's Euclidean splitting and does not require any smoothness or a zonoid assumption.

There is also a quantitative asymmetric remainder: in the normalized width-one coordinates the right side can be increased by

`(1−A)² z²/[12 A(A+2)],`

where z=(ET−ES)/2 is computed from the two endpoint laws (10). The equivalent expression z=2EW_q−1 uses the projected boundary mean EW_q in normalized coordinates. In unnormalized coordinates multiply this remainder by the square of the projection width.

## 3. Complete equality characterization for arbitrary F

Assume equality in Theorem A in a fixed direction and use the width-one coordinates. Lemma B says that T=S=m=1−A. The case m=0 is impossible, since q has a strictly positive interior density r/P (the norm of each graph tangent is positive), not just endpoint atoms. The case m=1 is also impossible since A>0. Thus 0<m<1, the two endpoint laws are uniform on [0,m] and [1−m,1], and they have no atoms. In particular W(0)=W(1)=0.

If m<1/2, their densities both vanish on (m,1−m), contradicting r>0 there. Thus m≥1/2. On the left interval (0,1−m), (10) implies

a−b=D:=P/(2cm)>0,   h(a)+h(b)=cD.                      (11)

On the central interval (1−m,m), if it has positive length, a=b and h(a)+h(b)=2cD. On the right interval (m,1) we obtain b−a=D and h(a)+h(b)=cD. Since a is nonincreasing and b nondecreasing, constancy of a−b on any of these intervals forces both a,b to be constant there (each difference of values has fixed opposite sign, so their difference cannot remain zero unless both do). Consequently f,g are affine on these intervals.

If m>1/2 denote the left slopes by a_L,b_L and the common central slope by s. Monotonicity gives b_L≤s≤a_L. Convexity of h yields h(s)≤max(h(a_L),h(b_L))<cD by (11) and positivity of each h-value. But the central interval requires h(s)=cD, impossible. Therefore m=1/2 exactly.

We have proved the following necessary and sufficient geometric equality criterion, written in width-one coordinates:

- W(0)=W(1)=0 and f,g are affine on each of [0,1/2] and [1/2,1].
- With their left/right slopes a_L,b_L,a_R,b_R, there is D>0 for which

a_L−b_L=D=b_R−a_R,
F(1,a_L)+F(1,b_L)=cD=F(1,a_R)+F(1,b_R).                 (12)

Necessity was just proved. Conversely these conditions make W the tent of slopes D and −D and height D/2. Here ℳ=D/4, P=cD, A=1/2; the interior q density is one and the split endpoint laws are uniform on the two halves. Lemma B gives equality. Equivalently, direct calculation gives Var(q)=1/12 and Var(p)=1/24.

For a genuine planar norm the equality body is actually a quadrilateral with four nondegenerate edges. Indeed, equality in the left triangle inequality F(1,a_L)+F(−1,−b_L)=F(0,D) implies a common supporting linear functional λ of F on both summands, supporting vertical e_y with λ(e_y)=c. Every supporting functional λ' at e_y must satisfy λ'(1,a_L)≤λ(1,a_L) and λ'(−1,−b_L)≤λ(−1,−b_L). Their vertical coefficients coincide; the two inequalities force the horizontal coefficients to coincide as well. Thus λ is unique. The right triangle equality, written with (1,b_R) and (−1,−a_R) summing to (0,D), uses the same λ. It follows that if a_L=a_R, both λ(1,a_L)=F(1,a_L) and −λ(1,a_L)=F(1,a_L) would hold, impossible since the norm is positive. Hence a_L>a_R; similarly b_R>b_L. Both middle vertices are genuine and distinct, with W(1/2)>0, so there are exactly four sides. This also shows that F must be differentiable at e_y in the sense of a unique supporting covector. If F is strictly convex, the noncollinear (1,a_L),(−1,−b_L) cannot have equality in its triangle inequality, so every direction is strict. In particular the Euclidean matrix inequality has positive definite residual beyond its stated scalar lower bound.

Moreover, for a fixed norm F and fixed direction u, a full-dimensional equality body exists **if and only if** e_y/F(e_y) is in the relative interior of a nondegenerate line segment contained in the boundary of the F-unit ball. Necessity follows from (12): the sum of the noncollinear vectors (1,a_L) and (−1,−b_L) is D e_y and equality in the triangle inequality writes e_y/F(e_y) as a strict convex combination of their distinct norm-normalized boundary points on a common supporting line. Conversely, such a segment gives a supporting linearity cone for F containing the ray e_y in its angular interior. For sufficiently large D, both (1,D/2) and (−1,D/2) belong to that cone. Taking the diamond with left slopes a_L=D/2,b_L=−D/2 and right slopes a_R=−D/2,b_R=D/2 satisfies (12), since F(1,D/2)+F(−1,D/2)=F(0,D)=cD. Hence the direction admits equality exactly under the stated flat-segment condition.

Equality is not merely formal. For F(x,y)=max(|x|,|y|), take x∈[0,1], f(x)=min(x,1−x), g=−f. Then a_L=1,b_L=−1,a_R=−1,b_R=1, D=2,c=1, and (12) holds. Thus a nondegenerate anisotropic equality example exists.

## 4. Sharpness

For any fixed norm F and unit direction u=e_x, take rectangles [0,h]×[0,L] with L/h→∞. Write q for the projected F-boundary law on [0,h]. The two vertical sides carry the total probability

`ρ=2L F(e_y)/[2L F(e_y)+2hF(e_x)].`

They give the equal endpoint atoms at 0 and h; the horizontal sides give the uniform distribution on [0,h] with the remaining probability. Both component means are h/2 and the area marginal is uniform. Consequently

`Var(q)−Var(p)=ρ h²/6.`

Also |K|=Lh, so

`F(e_y)^2(|K|/P_F)^2 = ρ² h²/4.`

The ratio between the two sides without the coefficient is 2/(3ρ), tending to 2/3. This proves sharpness over full-dimensional convex bodies for every fixed norm and fixed direction.

## 5. Arbitrary and independent norm choices for first moments

The same splitting gives the strict two-norm first-moment theorem. We recall the precise quantitative inequality in the proof of Shen v4 Theorem 2.4 (HTML lines 243–262): for the monotone endpoint construction of Section 1, with D(ρ)=E|X−X'| for iid law ρ,

`D(q)−D(p)≥ (1−2EU)(2EV−1)/6 + (∫_0^1 H²−A²)/2`
`          = (A²−z²)/6 + (∫_0^1 H²−A²)/2.`             (13)

The first expression is the source's exact bound. The second uses ET=1−A+z and ES=1−A−z. It holds also with endpoint atoms: approximate T,S by (1−ε)T+ε/2 and (1−ε)S+ε/2. The resulting endpoint laws have monotone densities, converge weakly, and their CDF differences converge at almost every x. Dominated convergence for the H integrals and bounded iid moments, with A_ε→A>0, proves (13) in the limit.

Both terms on the right are nonnegative. For the geometric splitting (10), H=2cW/P, so the second is strictly positive unless W is constant on [0,1] (W is continuous). If W is constant, it is positive, and both endpoint laws have positive endpoint atoms. Then T,S each have positive probabilities at 0 and hence ET<1 and ES<1. This yields A−z=1−ET>0 and A+z=1−ES>0, so the first term in (13) is strictly positive. Thus for every Euclidean direction u, the projected Gini gap for normalized F-perimeter versus area is strictly positive.

To pass from directional first moments to a possibly different norm G, use the elementary planar zonoid fact: every origin-symmetric planar polygon is the Minkowski sum of centered segments. Indeed, take the segments with edge vectors from one half of the boundary; their sum has precisely the same cyclic edge-vector list, hence is the same centered polygon. Approximate the origin-symmetric dual unit ball of G by such polygons with nonempty interior. Their support functions G_j are finite sums Σ_i d_i |v·s_i|, d_i>0, |s_i|=1, and converge uniformly to G on the Euclidean unit circle. The directional first-moment gap δ(u)>0 is continuous in u by dominated convergence and compactness of K; its minimum δ_* over the unit circle is strictly positive. Thus the gap for G_j is at least δ_*Σ_i d_i. This sum is bounded below away from zero since G_j converges uniformly to a positive norm (indeed G_j(u)≤Σ_i d_i at every u). The bounded pairwise distances on K allow passage to the limit, proving the strict G-distance inequality for F-arclength. This proves Theorem C, with no symmetry or centroid assumption on K.

## 6. Relation to the literature and exact claimed scope

- A. S. Lotnikov, *Mean distance between points inside and on the boundary of a convex body*, arXiv:2608.14848v1 (14 Aug 2026), Conjecture 2 is the all-moments question. The centrally symmetric planar case and higher-dimensional counterexamples are treated there; no arbitrary all-moments claim is made here.
- E. Shen, *The Zaporozhets–Tarasov Conjecture on Mean Distances*, arXiv:2608.06470v1 (6 Aug 2026), latest **v4** (9 Nov 2026). We explicitly credit the latest Theorem 2.4 and Corollary 2.9 proof (HTML lines 243–276), absolute-slope or direct Euclidean decomposition in §3 (v4 lines 279–330), and Corollaries 3.10–3.11 (v4 lines 341–387). In particular Shen already proves both first and second moments for all Euclidean planar convex bodies. His Corollary 2.9 proof contains the precise variance lower bound A²/6, and his Section 3 identity A=2Area/Perimeter yields the Euclidean coefficient 2/3 directly. None of these are claimed here as new. The source's exact first-moment lower expression (13) is used with full credit. The new claims are arbitrary independent norm choices, calibrated directional equality in the sharp anisotropic variance bound, and the asymmetry remainder (9) with self-contained proof. We use endpoint atoms directly to cover every direction without approximation of K.
- M. Kukushkin, *The Zaporozhets-Tarasov Inequality for an Arbitrary Planar Convex Body*, arXiv:2608.14833, independently treats the planar Euclidean first-moment inequality.
- A. S. Tokmachev, *Inequalities for convex functions of random points inside and on the boundary of convex bodies*, arXiv:2607.08869, convex order under equal area and boundary centroids, in particular all moments in that class. The present theorem neither assumes equal centroids nor claims general convex order or all moments.
- *A Sharp Perimeter Inequality for Mean Distances on Convex Curves*, arXiv:2611.21661, treats the separate sharp Euclidean first-moment lower perimeter bound. That result is not reproduced here.

Prior/repository and independent verification receipts to be appended before any release.

## Final independent and source verification receipt
Director, discovery, combinatorics and prior lanes independently reconstructed the complete 18,656-byte revised proof (HARD, all algebra and arbitrary norm/equality/two-norm scope); director and discovery also checked the final equality-existence flat-segment paragraph in the 19,573-byte mathematical version. Current primary Shen v4 (Corollary 2.9 and Corollary 3.11) was directly checked and its precise Euclidean coefficient and qualitative results expressly credited. Fresh targeted current queries and WRS 14,045 / AIRR 5,340 registry search found no exact arbitrary F/G or calibrated equality result; unrelated boundary variance record excluded. Director's current main tree 723c2dead3f1cf2ca2b9cffb8871a0d58c83ef0d broad Tarasov/Zaporozhets/PlanarSharpCovariance/NormPerimeter aliases no exact own prior. Scope is the anisotropic two-norm extension, sharp directional equality and refined monotone-endpoint asymmetry remainder only; no first Euclidean coefficient or planar p=1/p=2 claim.
