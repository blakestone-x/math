
# Finite exceptional parameters for three singleton rank-two eight-chord masks

Consider the following exponent masks, where (i,j) denotes the unit angular point t^i u^j:

    (0,0),(1,0),(0,1),(1,1),(2,1),(3,1)
    (0,0),(0,1),(1,1),(2,1),(1,2),(2,2)
    (1,0),(0,1),(1,1),(2,1),(3,1),(2,2).

For each mask, suppose its six anchors realize exactly eight chord distances. A noncentral point off the circle whose distances to these anchors use only the eight old colors can be attached only at finitely many pairs (t,u). This is a finite reduction, not an exclusion of the exceptional pairs. In particular it does not imply an off-circle capacity across those pairs.

Normalize the anchor circle to unit radius. Conjugates of angular monomials on the unit torus are the inverse monomials. The eight old squared chord formulas are 2−t^i u^j−t^(−i)u^(−j) for nonzero difference exponents up to sign. Fix the first three distinct anchors and any ordered triple of old radii. Cramer's rule over Q(t,u) expresses the complex coordinate and its conjugate as P/Q and R/Q by subtracting the first two squared radius equations from the others. The first absolute squared radius and each of the three remaining radius conditions become polynomial after multiplication by a monomial and Q². The determinant Q is nonzero at every physical parameter because three distinct circle points are noncollinear. A formal unit attachment or central attachment is not part of the desired noncentral outside classification.

For each of the 512 pins, factor the first absolute residual G if nonzero. If G is identically zero, choose one of the remaining radius conditions in which no old comparison is an identity, and factor its alternatives. Such a condition always exists for a nontrivial pin; the generic exact sample checker verifies that no complete formal identity profile exists. Any actual parameter therefore lies on at least one of the considered irreducible factors f. Remove factors forcing degeneracy, old-color equality, or unit norm.

If f is not associate to its reversed polynomial (f^*(t,u)=t^{deg_t f}u^{deg_u f}f(t^{-1},u^{-1})), then unit parameters must satisfy both f and f*, since the rational coefficients are real. The nonzero monomials were removed before factoring, so f* is irreducible as well and this intersection is finite. If f is self-reciprocal, test each remaining anchor: that anchor's radius condition holds identically along f precisely when one of its old comparisons vanishes modulo f. In every retained self-reciprocal case at least one anchor had no identity. The parameter then lies on the intersection of f and one of that anchor's eight nonzero comparisons, none divisible by f. Again this is finite. Distinct irreducible rational curves having no common factor remain without a common component for this Bézout bound; equivalently their univariate resultant in a suitable projection is nonzero over Q and remains so over C.

The checker accumulates a coarse sum of degree products as an explicit upper bound on the number of complex intersection points across the selected pairs, before physical tests, duplicates, or the other unused guards. Since these are zero-dimensional systems over Q, both parameters at any actual exception are algebraic numbers. The center can attach independently and is not subject to this assertion.

All three exact runs passed. They have no continuous noncentral curve, and their respective coarse complex-intersection bounds are 1,173,738; 1,152,331; and 1,287,302. The bounds overcount many physical degeneracies and duplicates and are not counts of actual viable parameters. Replay with standard SymPy as:

    python verify_six_circle_rank_two_singleton_old_eight_finite.py

The optional zero-based selectors 0, 1, 2 run the corresponding mask only. The main verifier directly asserts that a nontrivial radius guard exists whenever the first residual vanishes identically. No capacity or complete specialized-geometry claim is made for these three families.
