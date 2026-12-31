# Smooth projections and sections can simultaneously conceal boundary singularities

The [December 30 projection-only theorem](https://github.com/blakestone-x/math/tree/8a923e0cc0e2c2a053ccac333220b6c2187683a3/Geometry/SmoothConvexShadows-MO114540-AllProperProjections-C1Sharp-NoHolderNormal-20261230) showed that every smooth positively curved shadow can coexist with an arbitrarily rough ambient normal map. This companion establishes two stronger, different forms of geometric invisibility.

- **Simultaneous projections and sections:** every proper-dimensional orthogonal projection AND every proper-dimensional affine section meeting the interior can be infinitely smooth, with a common positive lower curvature bound, while the original boundary is C¹ and violates any prescribed modulus of its Gauss map. Examples are origin-symmetric, arbitrarily close to a ball, in every dimension d ≥ 3.
- **Exact finite regularity:** for any integer k ≥ 2, the original can have boundary C^{k−1,1} but not C^k, while retaining both smooth-data properties.
- **Analytic planar data:** an explicit rational support perturbation has that same exact finite regularity, although every planar projection and planar affine section meeting the interior is real analytic with positive curvature. In dimension three these comprise all proper dimensions.
- **Analytic threshold:** by classical Bochnak–Siciak, analytic positive-curvature three-dimensional projections do imply analytic positive-curvature boundary; analytic three-dimensional affine sections imply analytic boundary even without a curvature assumption. These are direct classical corollaries, not a new analytic testing theorem.

The proof uses moment-curve avoidance of affine hyperplanes by *physical* boundary patches, and a signed analytic blow-up for sections through singular points of the rational supports. The earlier projection-only result, smooth maximum mechanism and Hölder criterion are credited rather than claimed again. The [2012 source](https://mathoverflow.net/q/114540) and Kiselman's earlier forward-shadow regularity work are credited.

[Manuscript (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)
