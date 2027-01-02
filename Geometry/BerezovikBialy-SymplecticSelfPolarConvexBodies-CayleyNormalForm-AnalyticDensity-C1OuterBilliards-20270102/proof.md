# A convex Cayley model of symplectically self-polar bodies and three outer-billiard questions

January 2, 2027. Complete answers to Questions 6.3, 6.4 and 6.5 of Berezovik and Bialy, via an exact normal form for arbitrary symplectically self-polar convex bodies and a separate envelope observation for the C¹ converse.

## 1. Statements and exact scope

Source: M. Berezovik and M. Bialy, “Outer billiards of symplectically self-polar convex bodies,” Mathematische Annalen 394 (2026), article 5, DOI 10.1007/s00208-026-03400-0, arXiv:2501.12165v2, https://arxiv.org/html/2501.12165v2. The actual source Section 6 asks:

* Question 6.3: extend their Theorem 3.2 to the C¹ setting. The theorem's hypothesis is central symmetry, strict convexity, and existence through every boundary point of the contact of a centrally symmetric 4-periodic outer-billiard trajectory. The stated conclusion is self-polarity up to positive scaling.
* Question 6.4: existence of analytic symplectically self-polar bodies in higher dimensions, in context beyond Euclidean balls.
* Question 6.5: for arbitrary nonsmooth symplectically self-polar bodies, study the set of sums of two contacts of symplectic product one; specifically whether it remains a topological sphere.

We prove the following.

**Theorem A (Cayley normal form).** Let E=R^{2n}, n≥1, with its Euclidean inner product and a standard orthogonal complex structure J, J²=−I. Every symplectically self-polar convex body X corresponds bijectively to a function η:E→R satisfying:

1. η is C¹ and positively 2-homogeneous;
2. η(Ju)=−η(u);
3. ∇η is globally 1-Lipschitz;
4. |η(u)|≤q|u|²/2 for every u, for some q<1.

The parameter class is convex. With Q(u)=|u|²/2, the inverse formulas are

    η = Q − ((φ+Q)/2)*,
    φ = 2(Q−η)* − Q,                                      (1)

where φ(x)=||x||_X²/2, and the star means the ordinary Legendre–Fenchel conjugate. The correspondence is a homeomorphism for Hausdorff distance on bodies and uniform convergence on the unit sphere on parameters. In the positive-curvature smooth or analytic categories, it becomes precisely the Cayley transformation

    x=u−∇η(u), p=u+∇η(u), p=∇φ(x),
    D²φ(x)=(I+D²η(u))(I−D²η(u))^{-1}.                    (2)

These categories correspond to parameters smooth or analytic off the origin with sup_{|u|=1}||D²η(u)||<1.

**Theorem B (analytic density and examples, Q6.4).** In every even dimension, real-analytic positive-curvature symplectically self-polar convex bodies are dense in the entire self-polar class. The analytic examples include genuinely nonellipsoidal bodies arbitrarily close to the ball, given explicitly by (1) with

    η(u)=ε Re(z_1^6)/|u|⁴, u≠0, η(0)=0,                 (3)

where z_1 is the first complex coordinate and 0<|ε| is sufficiently small. In fact any analytic, positively 2-homogeneous anti-J potential can be used after sufficiently small scaling.

**Theorem C (Q6.3).** In Theorem 3.2 of Berezovik–Bialy, replace C² smooth boundary by C¹ smooth boundary, retaining central symmetry and strict convexity. The conclusion is unchanged.

**Theorem D (Q6.5).** If X is any symplectically self-polar convex body, including polytopes, then

    Y_X={x+y : x,y∈∂X, ω(x,y)=1}

is the boundary of a compact star-shaped body and is homeomorphic to S^{2n−1}. Every ray from 0 meets Y_X at exactly one point. No smoothness or strict convexity is needed.

The convex normal form gives in particular a different direct contraction of the class and connects arbitrary pairs by convex interpolation of η. Contractibility itself was already proved by Berezovik in arXiv:2608.13280v1, Theorem 1.1, by an ℓ₂-sum and symplectic reduction construction; we explicitly credit that result. The new normal form and analytic density are not consequences asserted in that paper. Questions 6.1, 6.2 and 6.6 are not claimed here.

## 2. Convex conjugacy and graph symmetry

Use the convention ω(x,y)=〈Jx,y〉, so J is +90 degrees on each positively oriented symplectic plane. If X is origin-symmetric, its symplectic polar X^ω=JX° where X° is its Euclidean polar. Indeed ω(x,y)=〈x,−Jy〉, and y=Jz with z∈X°. If X=X^ω, central symmetry follows from taking the symplectic polar twice: (X^ω)^ω=−X. We can therefore use the genuine norm ||·||_X.

Let φ(x)=||x||_X²/2. The standard norm conjugacy identity φ*(p)=||p||_{X°}²/2 follows by maximizing in the radial parameter of x and then taking the support function h_X(p)=||p||_{X°}. Thus X=X^ω is equivalent to

    φ*(Jx)=φ(x)  for every x∈E.                            (4)

Since X is symmetric, φ is even. For finite continuous convex φ, the Legendre subgradient reciprocity says p∈∂φ(x) if and only if x∈∂φ*(p). Differentiating or using the linear subgradient chain rule in (4) shows that the graph of ∂φ is invariant under

    (x,p) ↦ (Jp,Jx).                                     (5)

For detail, x∈∂φ*(p) implies Jx∈∂φ(Jp), because φ(Jp)=φ*(p) by (4) and evenness. Conversely, graph invariance under (5) implies ∂φ*(p)=−J ∂φ(Jp), which is exactly the subgradient of p↦φ(Jp) (J^T=−J). The two finite convex functions then differ by a constant, which is zero at 0 because the functions are positively 2-homogeneous, positive quadratic away from 0, and have minimum zero there. This proves (4). One can avoid the constant argument entirely: for 2-homogeneous differentiable or nondifferentiable convex functions, every p∈∂φ(x) has 〈x,p〉=2φ(x) by restricting the subgradient inequality to the ray through x, and the same identity applies to φ*.

## 3. Deriving the normal form, including nonsmooth bodies

Suppose first that X is self-polar, with φ as above. There are positive constants A,B with

    A Q ≤ φ ≤ B Q.

Put ψ=(φ+Q)/2 and f=ψ*. Since ψ is 1/2-strongly convex in the Euclidean norm, f is everywhere C¹ with ∇f 2-Lipschitz. These are standard Fenchel duality facts; alternatively, for each u the maximizer of 〈u,x〉−ψ(x) exists uniquely by strong convexity and coercivity, and the strong monotonicity of ∂ψ, paired at two such maximizers, gives their 2-Lipschitz dependence. The envelope formula for the unique maximizer gives ∇f(u)=x. The conjugate is positively 2-homogeneous by scaling in the supremum.

Let η=Q−f and g=∇η=u−∇f(u). With

    x=∇f(u), p=2u−x,

the subgradient identity u∈∂ψ(x) is precisely p∈∂φ(x). Therefore the graph of ∂φ is parametrized one-to-one by

    (x,p)=(u−g(u),u+g(u)),  u=(x+p)/2.                  (6)

In particular, no differentiability of φ is required for the graph parametrization. Given two parameters u,v, subgradient monotonicity gives

    0≤〈x(u)−x(v),p(u)−p(v)〉
      =|u−v|²−|g(u)−g(v)|².

So g is globally 1-Lipschitz. By (5), replacing u by Ju changes (x,p) to (Jp,Jx), and hence

    g(Ju)=−Jg(u).

It follows from the chain rule and homogeneity that η(Ju)=−η(u). More directly the gradient of the sum η(Ju)+η(u) equals J^Tg(Ju)+g(u)=0, and the sum vanishes at 0. This also shows η is even, as J²=−I. Finally quadratic comparison and order reversal under conjugacy yield

    2Q/(B+1) ≤ f ≤ 2Q/(A+1).

Both constants are strictly between 0 and 2, so |η|≤qQ for some q<1. Thus η satisfies all four conditions.

Conversely, suppose η satisfies the four conditions. The function f=Q−η is convex: for each u,v,

    〈∇f(u)−∇f(v), u−v〉
     =|u−v|²−〈∇η(u)−∇η(v),u−v〉≥0.

It is C¹ with ∇f globally 2-Lipschitz, positively 2-homogeneous, and (1−q)Q≤f≤(1+q)Q. Its conjugate is finite continuous everywhere. The conjugate is 1/2-strongly convex by the duality between smoothness and strong convexity. To recall a proof of the relevant implication: a convex differentiable function f with L-Lipschitz gradient satisfies the descent inequality f(u+w)≤f(u)+〈∇f(u),w〉+L|w|²/2. If x=∇f(u), maximizing the lower bound for 〈y,u+w〉−f(u+w) over w gives f*(y)≥f*(x)+〈u,y−x〉+|y−x|²/(2L). The finite convex function f* has a subgradient at every x, each such u has x=∇f(u), and subtracting |y|²/(2L) gives the global convexity of f*−Q/L. Take L=2.

Consequently φ=2f*−Q is convex and finite. Quadratic comparison gives

    [(1−q)/(1+q)] Q ≤ φ ≤ [(1+q)/(1−q)] Q.              (7)

The function is even (anti-J gives even η) and positively 2-homogeneous. The set X={φ≤1/2} is origin-symmetric, compact, with interior containing 0; its gauge satisfies φ=||x||_X²/2. Formula (6) now follows in reverse from f*=(φ+Q)/2, so the graph has the same anti-J relation under (5), because η(Ju)=−η(u) gives g(Ju)=−Jg(u). Applying the graph criterion (4) proves self-polarity. This establishes both directions and the exact mutually inverse formulas (1).

The parameter set is convex: all conditions are preserved under convex interpolation, with a common q<1 for any fixed two parameters. In particular tη, 0≤t≤1, yields a continuous contraction to η=0, corresponding to the Euclidean ball. This is an alternative to, not a priority claim over, the already published contractibility result.

### 3.1 Continuity

For origin-centered convex bodies, Hausdorff convergence to a full-dimensional origin-centered limit X gives inclusions (1−ε_j)X⊂X_j⊂(1+ε_j)X with ε_j→0. Hence the associated φ_j converge uniformly on the unit sphere and are trapped between uniform positive multiples of Q. Conversely such uniform sphere convergence of φ_j, with positive limit, gives multiplicative inclusions and Hausdorff convergence of their unit bodies.

If a sequence of continuous positively 2-homogeneous convex functions h_j converges uniformly on the unit sphere to h and h_j≥aQ globally for fixed a>0, then h_j*→h* uniformly on the unit sphere. Indeed if |p|≤1, any maximizer in the conjugate lies in the fixed ball |x|≤2/a since 〈p,x〉−aQ(x)<0 outside that ball and 0 is a feasible value. On this ball the homogeneous convergence is uniform, so the suprema converge uniformly. The same proof works for all bounded p. Apply this fact to the two formulas (1), using (7) or the corresponding bounds on f. Near a fixed admissible η, uniform sphere convergence makes the constants q uniformly less than 1; thus all relevant coercivity constants can be chosen uniformly. The two maps are homeomorphisms.

## 4. Smooth and analytic parametrizations

For a smooth positive-curvature X, its gauge-squared potential φ has positive definite Hessian on E\{0}. To see this, the Hessian on tangent vectors to a level set is positive definite by the second fundamental form of that level. Euler's identity D²φ(x)x=∇φ(x) shows that the mixed Hessian terms between the radial direction and any tangent vector vanish, while x^T D²φ(x)x=2φ(x)>0. Every nonzero direction splits into these radial and tangential components, proving positivity. By continuity and 0-homogeneity on the sphere, the eigenvalues are uniformly bounded above and away from 0.

The same argument applies in the real-analytic category because the gauge is analytic away from 0 for an analytic boundary of positive curvature: the radial derivative of a local boundary defining function at a ray intersection is nonzero (the inner supporting normal has positive radial dot product), and the analytic implicit function theorem gives the radial gauge. Conversely a positive-definite analytic 2-homogeneous potential has an analytic regular level, since Euler's identity makes its nonzero level gradients nonzero, and the Hessian positivity gives positive curvature.

In the forward smooth direction, u=(x+∇φ(x))/2 is globally bijective, by the graph argument already established; it is a local diffeomorphism off the origin by the positive Hessian, and has global smooth or analytic inverse off the origin. Set H=D²φ(x). Differentiating g(u)=(∇φ(x)−x)/2 gives

    Dg(u)=(H−I)(H+I)^{-1}.

These are symmetric matrices of eigenvalues (λ−1)/(λ+1) strictly inside (−1,1), uniformly so by compactness. Thus η is smooth or analytic off 0, with sup||D²η||<1.

Conversely let η be smooth or analytic on E\{0}, 2-homogeneous, anti-J, and satisfy sup||D²η||≤r<1. Homogeneity bounds both η and ∇η by quadratic and linear growth near 0, so it extends C¹ with zero gradient at 0. Integrating the Hessian on segments (split a segment at any occurrence of the origin and use continuity) shows ∇η is globally r-Lipschitz and |η|≤rQ. The map x=u−g(u) has a unique inverse for every x, because u=x+g(u) is a contraction equation. Nonzero points correspond to nonzero points since x(0)=0 and the map is injective. Its Jacobian is I−D²η positive definite, so the inverse is smooth or analytic off 0. The subgradient graph (6) is the graph of a single-valued smooth or analytic ∇φ there, and differentiating gives (2). The Cayley matrix has eigenvalues (1+a)/(1−a)>0 for |a|<1. Finally the identity 〈x,p〉=2φ(x) gives the explicit formula

    φ(u−g(u))=(|u|²−|g(u)|²)/2.                          (8)

It proves analyticity of the potential itself as well as of its gradient, and positivity away from zero. This establishes the stated smooth/analytic bijections.

### 4.1 Nonellipsoidal analytic examples (Q6.4)

For E identified with C^n, set R(u)=Re(z_1^6)/|u|⁴ for u≠0. It is a real-analytic rational expression away from 0 and positively 2-homogeneous. Since z_1↦iz_1 under J, it satisfies R(Ju)=−R(u). Its Hessian is bounded on the unit sphere; choose ε≠0 with |ε| sup||D²R||<1. The preceding construction produces an analytic positive-curvature self-polar X.

This X is not an ellipsoid: if it were an origin-centered ellipsoid then φ would be a positive definite quadratic, implying by (1) or the Hessian formula that η would be quadratic. Restrict η to the unit circle in the first complex coordinate, other coordinates zero. Its restriction equals ε cos(6θ), whereas any quadratic restricts to a linear combination of 1, cos(2θ), sin(2θ). These harmonics are orthogonal, and ε≠0, a contradiction. As ε→0, η→0 uniformly on the sphere, hence X→B. This answers Q6.4 in every even dimension, including all dimensions above two.

### 4.2 Analytic self-polar bodies dense among all self-polar bodies

Let η be an arbitrary admissible parameter. Use the compact group SO(d), d=2n, with normalized Haar measure. For integers m≥1 define

    k_m(R)=Z_m^{-1} [(1+tr(R)/d)/2]^m,

with Z_m the integral of the nonnegative polynomial bracket power. This is a conjugation-invariant probability density. Its mass concentrates at the identity as m→∞: the continuous bracket lies in [0,1], reaches 1 only at the identity, and any neighborhood of identity contains a smaller neighborhood of positive Haar measure where the bracket is closer to 1 than its maximum on the complement of the larger neighborhood. The ratio of these bracket powers tends to zero geometrically. In particular it is an approximate identity.

Put

    η_m(u)=∫_{SO(d)} k_m(R) η(Ru) dR.

It is positively 2-homogeneous, C¹ everywhere (differentiate under the compact integral using continuity of ∇η), and satisfies |η_m|≤qQ and Lip(∇η_m)≤1; these inequalities follow from orthogonal invariance and averaging. Since J∈SO(d) and k_m is invariant under conjugation, the substitution R=J S J^{-1} inside the integral yields η_m(Ju)=−η_m(u). Uniform continuity on the sphere and concentration at the identity prove η_m→η uniformly on the sphere, and the same is true of its gradients by their continuity and the chain rule under rotations.

Each η_m is real analytic off the origin despite η itself being only C¹. Here is a direct justification, requiring no assertion about analytic heat kernels. Given a point w_0 of the unit sphere, there is a real-analytic local choice S(w)∈SO(d) with S(w)w_0=w. For instance, in a fixed orthonormal basis whose first vector is w_0, apply Gram–Schmidt to the list w followed by the remaining fixed basis vectors for w near w_0; the independent vectors remain independent and the square-root denominators positive, giving analytic dependence and determinant +1 by continuity from the identity. Substitute T=R S(w) to write

    η_m(w)=∫ k_m(T S(w)^{-1}) η(Tw_0) dT.

The kernel is polynomial of degree m in matrix entries (with constant normalizing factor). Expanding it gives a finite polynomial in the entries of S(w)^{-1}, with scalar coefficients obtained by integrating bounded functions of T. Therefore η_m is analytic on each such sphere chart and hence, by 2-homogeneous extension, analytic on E\{0}.

Now choose r_m∈(0,1) tending to 1, and replace η_m by r_m η_m. Its gradient Lipschitz constant is strictly less than 1, so at every nonzero point its Hessian operator norm is at most r_m. Formula (8) gives analytic positive-curvature self-polar bodies, and the continuity proved in Section 3.1 shows they converge to X. This proves density.

## 5. The C¹ converse for outer billiards (Q6.3)

Let X be centrally symmetric and strictly convex, with C¹ boundary; translate the symmetry center to 0. Assume every boundary point is the midpoint of a side of a centrally symmetric 4-periodic outer-billiard orbit of X, in the exact sense of source Theorem 3.2. If central symmetry of the trajectory is initially specified without a center, its center must also be 0: opposite sides have opposite oriented characteristic vectors, hence opposite supporting covectors, so strict convexity and central symmetry of X make their contact midpoints antipodal; their average is the trajectory center. At each x∈∂X define f(x) by the positive normalized characteristic direction ω(x,f(x))=1, as in source Section 2. It exists and is continuous because the supporting tangent plane to X is unique. If z,Tz are the side endpoints whose midpoint is x, the next contact y=(Tz+T² z)/2 belongs to ∂X and is positively proportional to f(x). This is the same elementary parallelogram and tangent argument as the first paragraph of the proof of source Theorem 3.2: central symmetry of the 4-cycle gives T²z=−z, so y=(Tz−z)/2 is its characteristic direction at x; the next side's direction is −x, making x the opposite characteristic direction at y. Thus

    y=y(x)=f(x)/||f(x)||_X, ω(x,y)>0,
    T_x∂X={ξ:ω(ξ,y)=0}, T_y∂X={ζ:ω(x,ζ)=0}.            (9)

The supporting plane at y has equation ω(x,w)=ω(x,y). Since 0 is strictly interior and ω(x,y)>0, the support inequality is ω(x,w)≤ω(x,y) for all w∈X. Strict convexity ensures that y is its unique maximizer.

Define the global value function

    A(x)=max_{w∈X} ω(x,w), x∈E\{0}.

The maximizer w(x) is unique for each x≠0 by strict convexity. It is continuous: for x_j→x, compactness gives a subsequential limit of any sequence of maximizers, and the limiting maximum condition forces that limit to be the unique maximizer at x. Accordingly A is C¹ away from 0 and

    DA(x)[ξ]=ω(ξ,w(x)).

This familiar support-function differentiability formula follows directly by bounding the increment A(x+h)−A(x) between ω(h,w(x)) and ω(h,w(x+h)); continuity of w implies the error from the linear expression is o(|h|). At x∈∂X equation (9) gives w(x)=y(x) and DA(x) vanishes on T_x∂X. The connected C¹ hypersurface ∂X is path-connected by piecewise C¹ paths (it is a connected compact manifold, or use its C¹ radial parametrization). The chain rule along the paths proves A=α constant on ∂X for some α>0.

The function A is positively 1-homogeneous and, by the definition of symplectic polarity and symmetry, its unit sublevel is X^ω: ω(x,w)≤1 for every w∈X is equivalent to ω(w,x)≤1 for every w∈X. Therefore A(x)=α||x||_X globally and X=α X^ω. The rescaled body α^{-1/2}X is self-polar.

The original C² proof differentiates a map into the set of critical pairs; it need not be differentiable at C¹ regularity (the source's Remark 3.3 explicitly acknowledges this). The value function above is differentiable independently of the parameterized contact pair and fixes exactly that issue. Only the stated symmetry and strict convexity assumptions are used.

## 6. The contact-sum sphere for nonsmooth bodies (Q6.5)

Let X be an arbitrary symplectically self-polar convex body. The compact contact-sum set is

    Y=Y_X={x+y:x,y∈∂X, ω(x,y)=1}.

Every contact sum is nonzero, since y=−x implies ω(x,y)=0. A contact pair spans a two-dimensional symplectic plane V, with direct-sum splitting E=V⊕V^ω. We first show that no ray contains two distinct sums. Suppose another pair x',y' gives x'+y'=t(x+y), where t≥1 (rename the pairs if necessary). Decompose over V with basis x,y:

    x'=a_1 x+b_1 y+x'_⊥,
    y'=a_2 x+b_2 y+y'_⊥,
    x'_⊥+y'_⊥=0.

The four coefficients are (up to signs) symplectic products of elements of X with x or y, using ω(x,y)=1. Thus their absolute values are at most 1, by X=X^ω. The sums of the a coefficients and of the b coefficients both equal t≥1, so all four belong to [0,1]. Orthogonality of the splitting and y'_⊥=−x'_⊥ give

    1=ω(x',y')=a_1 b_2−a_2 b_1.

It follows that a_1=b_2=1 and a_2 b_1=0. The sum conditions then force a_2=b_1=t−1, hence t=1. Consequently the sums coincide, even though the two contact pairs need not coincide. This is exactly the algebraic part of the source's Theorem 4.2, and it does not require either smoothness or uniqueness of the normalized characteristic direction.

For existence of a sum in every direction, take analytic positive-curvature self-polar X_j→X by Theorem B. For each fixed unit v, the smooth source Theorem 4.2 guarantees a contact pair x_j,y_j∈∂X_j with ω(x_j,y_j)=1 and x_j+y_j=t_j v, t_j>0. These pairs lie in a common compact Euclidean ball by Hausdorff convergence. Pass to a subsequence with x_j→x, y_j→y, t_j→t≥0. The sets X_j converge in Hausdorff distance, so x,y∈X, and ω(x,y)=1 by continuity. In fact x,y∈∂X: if x were interior, its small outward dilation would remain in X while its symplectic product with y exceeded 1, contradicting self-polarity, and likewise y. Finally t>0 since x+y=0 would contradict ω(x,y)=1. Thus t v belongs to Y.

Compactness follows from the compact closed contact-pair set, and the previous nonvanishing shows Y is separated from 0. The continuous radial projection Y→S^{2n−1}, z↦z/|z|, is therefore a continuous bijection from a compact set to a Hausdorff space, hence a homeomorphism. Its inverse has the form v↦r(v)v for a continuous positive function r. The set {t v: v∈S^{2n−1}, 0≤t≤r(v)} is a compact star-shaped body (not asserted convex) whose boundary is exactly Y, since r is continuous, positive and bounded above and below. This proves Theorem D.

## References

* M. Berezovik and M. Bialy, “Outer billiards of symplectically self-polar convex bodies,” Mathematische Annalen 394 (2026), article 5, DOI 10.1007/s00208-026-03400-0; actual arXiv:2501.12165v2, https://arxiv.org/html/2501.12165v2. Sections 2–3, Theorems 3.1–3.2, Remark 3.3, Theorem 4.2, Questions 6.3–6.5.
* M. Berezovik, “Contractibility of space of symplectically self-polar convex bodies,” arXiv:2608.13280v1, https://arxiv.org/html/2608.13280v1. Actual Theorem 1.1 and its proof by symplectic reduction of doubled ℓ₂-sums are distinct and credited.
* Standard convex conjugacy and monotone-subgradient representation are used in (1), with explicit derivations of the required norm bounds and smoothness/strong-convexity relation above.

The Cayley/Moreau mechanism is standard convex duality, not a claim of new generic Legendre calculus. The application is the exact constrained convex parameter model for this geometric self-polar class, analytic approximation and explicit examples, and the three stated outer-billiard answers. No unrestricted Viterbo, arbitrary reconstruction from Y, global volume relation, or boundedness of all outer-billiard trajectories is claimed.

## Final verification and current-prior receipt

January 2, 2027, 03:49 UTC. The director, independent combinatorial/analytic reviewer, and independent prior-art reviewer each reconstructed the entire frozen 23,854-byte mathematical proof. Their separate audits covered Fenchel conjugacy and the anti-J graph sign; both directions of the Cayley parameter class including all nonsmooth bodies; Hessian and quadratic bounds; topological continuity; explicit nonellipsoid analytic example; central polynomial group averaging and analytic density; the C¹ differentiable support-value argument; and the nonsmooth contact-sum radial uniqueness/existence proof. All found the mathematics valid. This final version makes only source citation, wording and central-symmetry-center clarifications and retains those arguments unchanged.

Actual published/source Theorem 3.2, Remark 3.3, Theorem 4.2 and Questions 6.3–6.5 were read directly. The recent same-author arXiv:2608.13280v1 Theorem 1.1 contractibility proof by symplectic reduction was also read and is expressly credited. Fresh exact prior searches over direct current literature and complete WRS (14,045 records), AIRR (5,337 records) found no matching prior analytic/Cayley/density or exact outer-billiard answers. The repository's own broad path gate against a54a7050, including all nearby question and author aliases, found no exact existing manuscript. This is a scoped screen, not a claim of exhaustive priority. No Lean or external peer review claimed.
