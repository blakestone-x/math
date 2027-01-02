# A volume identity and universal comparison for the self-polar outer-billiard hypersurface

January 2, 2027. A partial answer to Berezovik–Bialy Question 6.2, with the exact planar identity recovered. No claim of sharpness in higher dimensions.

## Statements

Let X⊂R^{2n} be any symplectically self-polar convex body. As in Berezovik–Bialy (arXiv:2501.12165v2, Section 6), set

    Y_X={x+y:x,y∈∂X, ω(x,y)=1}.

Let Z_X be the compact star-shaped region bounded by Y_X. This region is well-defined by the independently established nonsmooth contact-sum sphere theorem for every self-polar X (companion manuscript, Theorem D); in the smooth case it is the region in the source's Theorem 4.2.

**Theorem.** For every symplectically self-polar convex body in dimension 2n,

    2 vol(X) ≤ vol(Z_X) < 2^{2n} vol(X).                     (1)

For n=1, the lower comparison is equality. For n≥2 and X with smooth boundary and positive curvature, the lower comparison is strict. More precisely, for a C² positive-curvature X, putting φ=||·||_X²/2 and H(x)=D²φ(x) away from 0, we have the exact identity

    vol(Z_X) = ∫_X det(I+JH(x)) dx
             = ∫_X ∏_{i=1}^n (1+λ_i(x)²) dx,               (2)

where ±iλ_i(x), λ_i(x)>0, are the eigenvalues of the real skew-symmetric matrix H(x)^{1/2} J H(x)^{1/2}. In the smooth case this gives an explicit volume excess above the lower comparison:

    vol(Z_X) − 2 vol(X)
      = ∫_X Σ_{k=1}^{n−1} e_k(λ_1(x)²,...,λ_n(x)²) dx.    (3)

Here e_k is the elementary symmetric polynomial of degree k. The sum is empty in dimension two.

This addresses the volume-comparison part of Question 6.2, not a determination of either volume by the other nor the sharp constant for n>1. The source already states the planar factor two.

## Proof of the identity in the C² positive-curvature case

Use ω(x,y)=〈Jx,y〉, J orthogonal, J²=−I. For self-polar X, φ*(Jx)=φ(x) and the smooth subgradient relation show that the normalized characteristic map on ∂X is

    f(x)=J∇φ(x).

Indeed ω(x,J∇φ(x))=〈x,∇φ(x)〉=2φ(x)=1 on ∂X. Since φ*(p)=||p||_{X°}²/2, Fenchel equality gives φ*(∇φ(x))=φ(x), and then self-polarity gives φ(J∇φ(x))=φ(x). Consequently f maps X onto X, preserving each gauge level: the inverse map is −f by the same conjugacy relation. The map extends homogeneously over all E and is C¹ away from 0. The Hessian H is positive definite and bounded on the unit sphere by positive curvature, and 0-homogeneity extends these bounds away from 0. In particular both ∇φ and f are globally Lipschitz (integrate along line segments, dividing at the origin if necessary).

The map Φ(x)=x+f(x) is also positively 1-homogeneous and Lipschitz. On ∂X it is a bijection onto Y_X= {x+f(x):x∈∂X}: differentiability of the gauge yields uniqueness of each contact, and the smooth source Lemma 4.1 and Theorem 4.2 give injectivity and exactly one boundary point of Y_X on each radial ray. Thus Φ maps X bijectively onto Z_X. For completeness, write any nonzero x∈X uniquely as r u with 0<r≤1, u∈∂X; then Φ(ru)=rΦ(u), and the image contains every radial segment of Z_X. If Φ(ru)=Φ(sv)≠0, the ray property of Y_X yields Φ(u)=Φ(v), whence u=v by the source injectivity and r=s. Also Φ(x)=0 only at x=0, because at nonzero x, ω(x,f(x))=2φ(x)>0.

The Lipschitz change-of-variables/area formula for an injective map now gives

    vol(Z_X)=∫_X |det DΦ(x)| dx
            =∫_X |det(I+JH(x))| dx.

The matrix JH is similar to the skew-symmetric matrix H^{1/2}JH^{1/2}, since H^{1/2}(JH)H^{-1/2}=H^{1/2}JH^{1/2}. The latter is invertible and admits paired eigenvalues ±iλ_i with λ_i>0. Therefore det(I+JH)=∏(1+λ_i²)>0 and det(H)=det(JH)=∏λ_i², proving (2) with the positive determinant. Here det J=1.

Applying the same area formula to the Lipschitz bijection f:X→X gives

    ∫_X det H(x) dx=vol(X),

since Df=JH. Expanding the product in (2) proves (3) and the lower comparison (1), with strictness for n≥2 in the positive-curvature case because all intermediate elementary symmetric polynomials are positive at every x≠0. For n=1 the sum is empty and the planar identity follows.

## Passing to arbitrary nonsmooth X

The companion convex Cayley parametrization proves analytic positive-curvature self-polar bodies are Hausdorff dense in the entire self-polar class. Take X_j→X of this type and denote their contact-sum regions by Z_j and boundaries by Y_j. For each unit v, let r_j(v)v be the unique point of Y_j on that ray, and r(v)v be the unique point of Y_X on the ray, furnished by the nonsmooth contact-sum sphere theorem.

The functions r_j are uniformly bounded since Y_j⊂2X_j and the bodies X_j lie in a common Euclidean ball. We claim r_j(v)→r(v) for every v. For any convergent subsequence of the bounded numbers r_j(v), take corresponding contact pairs x_j,y_j∈∂X_j with symplectic product 1 and sum r_j(v)v. A subsubsequence converges to x,y∈X by uniform boundedness and Hausdorff convergence. Symplectic continuity gives ω(x,y)=1, so both contacts are on ∂X (otherwise slight outward scaling within X contradicts self-polarity). Their sum is nonzero because its vanishing would give symplectic product zero. The limit lies in Y_X on the same ray. By ray uniqueness its value is r(v)v. Every convergent subsequence therefore has the same limit, proving the claim.

The radial volume formula

    vol(Z_j)=1/(2n) ∫_{S^{2n−1}} r_j(v)^{2n} dσ(v)

holds for each continuous positive radial function; here σ is unnormalized surface area measure. Bounded convergence gives vol(Z_j)→vol(Z_X). Standard continuity of convex-body volume under Hausdorff convergence gives vol(X_j)→vol(X). Passing the smooth weak lower bound to the limit proves it for arbitrary nonsmooth X, and also passes equality when n=1. Strictness for n>1 is asserted only under the stated smooth positive-curvature hypothesis.

## Strict upper comparison for every X

Every contact sum x+y belongs to 2X by convexity. Since X is convex and contains 0, every radial segment from 0 to Y_X is contained in 2X, so Z_X⊂2X. Pick any extreme point p of X; it is nonzero because 0 is interior. The point 2p does not belong to Y_X: if x+y=2p with x,y∈X, extremality of p forces x=y=p, inconsistent with ω(x,y)=1. The radial ray through p meets ∂(2X) at 2p. Indeed an extreme nonzero point lies on ∂X and an interior point of a radial segment from the origin to another point of X cannot be a boundary point because the origin is interior. Since Y_X has exactly one point on this ray and Z_X⊂2X, its radial function is strictly below the radius of 2X there. Both radial functions are continuous and the strict inequality therefore holds on a nonempty open patch of the sphere, giving a strict volume deficit by the radial volume formula. This proves the strict upper inequality in (1).

## Attribution and dependencies

* M. Berezovik and M. Bialy, “Outer billiards of symplectically self-polar convex bodies,” Mathematische Annalen 394 (2026), article 5, DOI 10.1007/s00208-026-03400-0, arXiv:2501.12165v2, https://arxiv.org/html/2501.12165v2. Section 6 Question 6.2 asks for relations between the volume bounded by Y and the volume of X and explicitly credits the planar factor 2. The smooth injectivity and radial property are source Lemma 4.1 and Theorem 4.2.
* Companion, “A convex Cayley model of symplectically self-polar bodies and three outer-billiard questions,” Theorems B and D (2027-01-02), immutable https://github.com/blakestone-x/math/blob/dc2fc5d7b5866b135df76c3fc2cfa8c38181499a/Geometry/BerezovikBialy-SymplecticSelfPolarConvexBodies-CayleyNormalForm-AnalyticDensity-C1OuterBilliards-20270102/proof.md, gives the analytic positive-curvature density and nonsmooth contact-sum sphere used in the limiting argument.

The determinant identity and comparison above apply to the same Y in the source. They neither resolve the sharp factor for n>1 nor claim a higher-dimensional exact scalar volume multiple.

## Verification and prior receipt

January 2, 2027. The director and independent discovery, combinatorial and prior reviewers each cold-reconstructed the complete 7,865-byte mathematical proof: the Legendre-derived gauge-preserving map, radial bijection, positive determinant and change of variables, determinant expansion, nonsmooth radial-volume limiting argument, and strict upper bound by an extreme point. Every reviewer found it valid. The companion density and contact-sum sphere theorem is now published at the immutable repository pin cited above. The actual primary Question 6.2 and its already known planar factor two were directly checked in the publisher's article. Current-prior exact and broad WRS (14,045) and AIRR (5,337) searches and the own-result alias check found no matching higher-dimensional comparison. These are scoped screens, not exhaustive priority. No higher-dimensional optimal constant, Lean certification, or peer-review acceptance is claimed.
