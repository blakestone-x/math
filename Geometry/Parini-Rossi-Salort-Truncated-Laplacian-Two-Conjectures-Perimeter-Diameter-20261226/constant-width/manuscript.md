# All planar constant-width nonballs have strict largest-Hessian eigenvalue bound

Companion to the rigorous answers to Parini–Rossi–Salort Conjectures 4.1 and 4.2. 26 December 2026. Independent internal mathematical audits passed; priority provisional.

Primary source Enea Parini, Julio D. Rossi and Ariel Salort, *Reverse Faber-Krahn inequality for a truncated Laplacian operator*, arXiv:2003.12107v1, [primary PDF](https://arxiv.org/pdf/2003.12107), Publicacions Matemàtiques 66 (2022) 441–455. Source Proposition 3.6 proves that the ball maximizes the first generalized eigenvalue μ₁ of −λ_max(D²·) at fixed perimeter, but proves uniqueness only for N≥3. In the plane the geometric inequality P≤π diam has equality for every constant-width body, so the source argument did not establish uniqueness there. Source Proposition 3.3 also proves strictness on the Reuleaux triangle only conditional on C² eigenfunction regularity (removed in our main companion).

**Theorem.** Every planar compact convex body K of constant width d>0 that is not a disk satisfies

    μ₁(int K)<π²/d².

Consequently, the disk is the unique maximizer up to translation of μ₁ over bounded open convex planar domains of prescribed perimeter P>0, and the maximum is π⁴/P². No assertion is made about uniqueness of maximizers under diameter alone, or about the identity of the fixed-diameter minimizer in Conjecture 4.3.

We use the elementary directional viscosity restriction and critical-chord sine equality lemmas from the main companion, rescaled to diameter d. They show that if μ₁(int K)=π²/d² and a positive continuous boundary-zero eigenfunction exists, its restriction to each full diameter chord with interior inside int K is a positive multiple of sin(πt/d). Below we give a complete argument that does not assume smoothness of the body or the eigenfunction.

## 1. Geometry and eigenfunction existence on constant-width bodies

Let Ω=int K. In standard planar notation e(θ)=(cosθ,sinθ), e_⊥(θ)=(-sinθ,cosθ), and h(θ)=h_K(e(θ)) is the support function. Constant width means

    h(θ)+h(θ+π)=d.

It implies diam K=d: for any x≠y in K, their difference in the direction (x−y)/|x−y| is at most the width d, and opposite supporting lines in every direction are separated by d.

Each supporting line has a unique contact point p(θ). Otherwise there are two distinct contacts on one line and a point on the opposite supporting line; at least one of the two distances from it to the contacts is strictly greater than the line separation d, impossible. Thus K is strictly convex, h is differentiable with h'=p·e_⊥ and p=h e+h'e_⊥, with p continuous. Opposite contacts differ by

    p(θ+π)=p(θ)−d e(θ),

because their projected separation is d while their Euclidean distance is at most d. Their connecting open segment lies in Ω by strict convexity; its endpoints are on the boundary.

We also have the exact open-ball intersection

    Ω=∩_{q∈K} B_d(q),

where B_d denotes the open radius-d Euclidean ball. For x∈Ω, all distances |x−q| are strictly less than d: if equality held, a small extension from x away from q inside K would exceed the diameter. A boundary point is a contact in some support direction and is distance d from its opposite contact. An exterior point x has, by separation, (x−q)·e>d for an opposite contact q, so it lies in no such intersection. Thus Ω is a hula-hoop domain of the class C_d in Birindelli–Galise–Ishii arXiv:1612.01700, Eq(2.4). Their Theorem 5.3 with H=0, after sign-changing the negative λ_min eigenfunction, supplies a continuous positive boundary-zero eigenfunction for μ₁ of −λ_max. This applies to nonsmooth constant-width bodies.

Suppose for contradiction μ₁(Ω)=π²/d²=:λ. The upper inequality is already the source Proposition 3.1. Let u be the positive boundary-zero eigenfunction. From the viscosity inequality −λ_max(D²u)≥λu, the directional restriction lemma implies concavity and the distributional inequalities D²u+λu I≤0. Positivity, boundary data, and the critical one-dimensional equality lemma along each diameter chord yield

    u(p(θ)−t e(θ)) = a(θ) sin(πt/d),     0≤t≤d,

where a(θ)>0. No differentiability of a is assumed.

## 2. Lipschitz parameterization of all diameters and regular multiple coverage

The support-function curvature distribution h''+h is a nonnegative finite measure on the circle. For completeness, convolution of h with a nonnegative smooth circular approximate identity is the support function of a Minkowski average of rotations of K; the smooth support Hessian h_ε''+h_ε is nonnegative, and distributional convergence gives the claim. Equivalently, this is the usual planar curvature-radius measure of a convex body's support function.

Adding the shifted equations from constant width gives

    (h''+h)(θ)+(h''+h)(θ+π)=d dθ.

Since both measures are nonnegative, each is absolutely continuous with density bounded between 0 and d. Write ρ=h''+h∈L∞, so h∈C^{1,1} (integrate h''=ρ−h on the circle). Hence p(θ)=h e+h'e_⊥ is Lipschitz, and at a.e. angle p'(θ)=ρ(θ)e_⊥(θ).

Parameterize unoriented full diameter chords by the Lipschitz map

    F:(0,π)×(0,d)→Ω,     F(θ,t)=p(θ)−t e(θ).

Restricting to (0,π) omits only the seam diameter (a line of area zero) and counts each unoriented direction once. The Jacobian absolute value is |ρ(θ)−t| a.e. The two-dimensional area formula for Lipschitz maps gives

    ∫_Ω #F^{-1}(x) dx
     = ∫_0^π∫_0^d |ρ(θ)−t| dt dθ
     = πd²/4 + ∫_0^π (ρ(θ)−d/2)² dθ
     ≥ πd²/4.                                                (1)

The image is contained in Ω because all open diameter chords are interior. The planar perimeter of K is πd by the classical Cauchy perimeter formula (Barbier's theorem). Hence the isoperimetric inequality gives |K|≤πd²/4, with strict inequality when K is not a disk. In that case (1) implies a positive-measure set of points has at least two distinct parameter preimages.

We can choose such an interior x with two preimages at which F is differentiable and its derivative is invertible. Indeed a Lipschitz map sends Lebesgue null sets in its two-dimensional domain to null sets; the nondifferentiability set is null by Rademacher. Its differentiable singular-derivative set has image measure zero by the area formula applied to that measurable set (or to a countable Borel exhaustion). Thus excluding the images of the exceptional sets loses only an area-zero set. For any fixed direction θ, F is injective in t, so the two preimages have distinct θ in (0,π), yielding independent unit directions.

A differentiable map with invertible derivative at a point need not be locally injective here, but it is locally surjective onto a neighborhood of its value. We give the exact fact needed. Write at a chosen preimage z

    F(z+h)=x+A h+r(h),    r(h)=o(|h|),    A invertible.

Let σ>0 be the smallest singular value of A. For sufficiently small radius s, the closed parameter ball |h|≤s lies in the domain and |r(h)|≤σs/4 on it. For every y with |y−x|<σs/4, the continuous map h↦A^{-1}(y−x−r(h)) sends this closed ball into itself, in fact into its radius-s/2 subball. Brouwer's fixed point theorem produces h with F(z+h)=y. Apply this argument to the two chosen preimages, with disjoint sufficiently small angle neighborhoods. We obtain an open Euclidean ball U about x, contained in Ω, such that every y∈U lies on two full diameter chords with direction separation bounded uniformly away from both zero and π, and its parameter t on both chords bounded away from 0 and d. These uniform bounds follow by choosing the two closed parameter neighborhoods small enough around the distinct interior preimages; then intersect the two image-neighborhood balls.

This step deliberately requires no C¹ inverse function theorem and no smoothness of ρ, which may be merely measurable or vanish on intervals.

## 3. Two saturated directions force interior C^{1,1} regularity on U

Shrink U to a small convex ball if needed. For each x∈U choose the two diameter directions e₁(x), e₂(x) from §2. No measurability of the choice is needed. Their bases have uniformly bounded inverse matrices, so any vector h can be decomposed h=αe₁+βe₂ with L:=|α|+|β|≤C|h|. Both chords through x have a uniform length margin around x.

Because u is concave, its superdifferential at every x∈U is nonempty. On either chosen chord the sine formula gives an ordinary two-sided directional derivative. Every supergradient p at x must have p·e_i equal to that derivative, by applying the supergradient inequality in both signs of e_i and taking the one-sided quotients. Since e₁,e₂ are independent, this forces the supergradient to be unique. A concave function is differentiable at an inside point with unique supergradient: equivalently its one-sided directional derivatives are extrema over the superdifferential. Thus p=∇u(x).

On each chord the exact sine equation gives second derivative −λu and hence ordinary absolute second derivative ≤λ||u||∞, uniformly. Along a signed step s within the chord margin,

    u(x+s e_i) ≥ u(x)+s ∇u(x)·e_i − (λ||u||∞/2)s².

Given h with |h| sufficiently small uniformly on U, express x+h (when L>0) as the convex combination with weights |α|/L,|β|/L of the two points x+sign(α)L e₁ and x+sign(β)L e₂ (zero weights may simply be omitted). Both chord steps lie in the interior because L≤C|h| and the margin is uniform. Concavity and the preceding lower quadratic support inequalities give

    u(x+h) ≥ u(x)+∇u(x)·h−C'|h|².                             (2)

Choose U's diameter small enough that (2) applies to every pair x,x+h∈U. It follows that u(x)+C'|x|² is convex on U: for every x∈U its tangent plane with vector ∇u(x)+2C'x supports it from below throughout U, and it equals the supremum of these affine support planes. The function u is already concave, so it is both semiconvex and semiconcave there. In particular u∈C^{1,1}_loc(U). One direct justification is to mollify within U: the mollified Hessians satisfy −2C'I≤D²u_δ≤0 everywhere on smaller balls by convexity/concavity, so their gradients have uniform Lipschitz bounds and local sup bounds from the bounded oscillation of u. Arzelà–Ascoli and uniform convergence u_δ→u give a Lipschitz gradient locally through integration along segments. The distributional Hessian is therefore absolutely continuous on U; at a.e. point it is the Hessian obtained by differentiating the Lipschitz gradient, and the corresponding second-order expansion of u follows by integrating that gradient along line segments.

We stress why this regularity step is useful: knowing that an Alexandrov Hessian vanishes in some directions almost everywhere is not by itself enough to eliminate singular distributional Hessian components. The uniform two-direction chord support estimate (2) provides the missing local semiconvexity.

## 4. Contradiction and perimeter uniqueness

At a.e. x∈U the Hessian exists as just described. The directional inequality from the eigenfunction gives D²u(x)≤−λu(x)I a.e. (it holds in distributions and the Hessian is absolutely continuous here). For each of the two diameter directions at this x, the sine restriction equality and the second-order expansion imply e_iᵀD²u(x)e_i=−λu(x). Thus the PSD matrix −D²u(x)−λu(x)I vanishes quadratically on two independent vectors, so it is the zero matrix. Consequently

    ∂₁₁u=−λu,   ∂₂₂u=−λu,   ∂₁₂u=0

almost everywhere and therefore in distributions on U. Exactly as in the main Reuleaux proof, differentiate the first identity in x₂ and the second in x₁; commutativity of distributional mixed derivatives gives ∂₂u=∂₁u=0 because λ>0. A constant function satisfying the diagonal identity is zero. This contradicts u>0 on U. Therefore μ₁(Ω)<π²/d² for every noncircular planar constant-width body.

Now let Ω be any bounded open convex planar body of perimeter P and diameter d. Cauchy's perimeter formula yields P≤πd, with equality iff every directional width equals d, by continuity of the width function. The source's general diameter bound gives

    μ₁(Ω)≤π²/d²≤π⁴/P².

The disk of perimeter P has radius P/(2π) and eigenvalue π⁴/P² by the ball formula. If Ω is not of constant width, the second inequality is strict. If Ω is of constant width but not a disk, the first inequality is strict by the theorem just proved. Hence only disks (up to translation) attain the fixed-perimeter maximum. This closes the planar uniqueness gap in the source Proposition 3.6, not only for smooth domains.

The proof uses the primary facts and lemmas explicitly justified in the main companion. The area formula, Brouwer fixed point theorem, basic support curvature measure, and planar isoperimetric inequality are classical, not claimed new. Priority remains provisional. This is a further substantive consequence within the same research program, not an additional named conjecture count.
