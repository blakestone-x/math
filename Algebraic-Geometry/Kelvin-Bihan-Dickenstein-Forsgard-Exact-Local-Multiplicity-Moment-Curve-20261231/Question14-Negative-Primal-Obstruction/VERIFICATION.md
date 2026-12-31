# Verification

Two independent mathematical reviews passed the explicit counterexample, its exact support and rank conditions, both coordinate cases, and the optional local length calculation. The proof is analytic; numerical experiments are not needed.

Reproducible verification steps:
1. Expand the two equations in ordinary monomials (x^iy^j); compare the exact coefficient table in the paper. It yields 17 support points, augmented exponent rank three, coefficient rank two.
2. Divide the two equalities at a common zero with (X\ne0) to obtain (s=X^2), then (X=-1), proving isolation at the unit point.
3. Check the general allowed affine exponent change using local logarithms and the two tangent-line cases. Each case specifies a positive weight and common torus zero, irrespective of the constant row change.
4. Compute the determinant of the rank-two multiplication matrix: (X^{10}(X^4+X^5)=X^{14}(1+X)). Its valuation is the local length.
5. Compare the exact text of [Question 1.4 and Definition 2.4](https://arxiv.org/pdf/2402.08410v2) and the source's Example 5.3, which has a successful alternative Gale basis.

The authors' 2025 paper and standard Newton and discrete valuation algebra are prior work. An exact-title/author/question literature check did not locate the same counterexample, but priority is provisional and this is not external peer review.
