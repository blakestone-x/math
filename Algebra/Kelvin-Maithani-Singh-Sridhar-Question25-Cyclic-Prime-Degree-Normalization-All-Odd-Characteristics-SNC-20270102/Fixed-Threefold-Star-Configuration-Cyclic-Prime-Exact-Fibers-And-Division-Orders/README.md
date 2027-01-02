# Exact cyclic prime-degree normalization and division-order fibers over a fixed regular threefold

**Threshold-free strengthening.** For every odd prime p=2h+1, infinite field of characteristic p, and integer s≥3, the base is the same regular local polynomial ring k[X,Y,Z] at its homogeneous maximal ideal. The cyclic degree-p normalization has exact depth two, minimal Betti numbers β₀=1+sh²+h and β₁=sh²−h, and its entire special fiber is k plus a square-zero ideal V of dimension sh²+h. Thus fiber width is unbounded at fixed prime degree and fixed base dimension.

The top coefficient quotient in every degree is an exact symbolic star ideal. Explicit lifted symbolic syzygies prove full Betti additivity even at s=3, and a Taylor derivative identity proves the residue Galois action is trivial at every s≥3. These remove both size thresholds of the preceding version.

**Same smooth affine center, division orders.** For every odd p and s≥3, the associated cyclic division order is a finite affine prime PI domain of degree p over the same smooth affine center k[X,Y,Z]. Its central fiber is (k⊕V)⊗k[u]/(u^p). The radical layers have dimensions 1, p−1 copies of 1+dim V, and final dim V. Its reduced characteristic law is (T−λ)^p for scalar residue λ, and actual and trace centers agree. Width is unbounded; Loewy length is p+1, not unbounded. For a fixed cyclic normalization, varying the linear cyclic parameter gives arbitrarily large independent families of ramified p-torsion Brauer classes with identical exact fibers; every nonzero class in each finite span has a degree-p division-order realization over this same center.

- [Complete fifteen-page proof](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- [General exact diagnostics](check.py) | [output](check.log)
- [Independent quadratic-lift solver and factor identities](check_quadratic.py) | [output](check_quadratic.log)

Preceding thresholded version: [immutable revision e85c3d36](https://github.com/blakestone-x/math/tree/e85c3d362578f8f180a724f652a110f4bb11a3fd/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102/Fixed-Threefold-Star-Configuration-Cyclic-Prime-Exact-Fibers-And-Division-Orders). This integrated revision of the same paper extends [MSS Question 2.5](https://arxiv.org/html/2511.19800v3), [the all-odd negative answer](https://github.com/blakestone-x/math/tree/80cb198821644e996c2cd2f147e0f202b26404fb/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102), and the exact growing-dimensional disjoint-block theorem. Classical star theory credited. Internally audited; external priority and expert review provisional.

