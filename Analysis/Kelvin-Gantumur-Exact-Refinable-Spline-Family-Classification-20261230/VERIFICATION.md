# Verification

Two independent full analytic reviews passed both the continuous piecewise-affine criterion and the stronger all-degree C^r companion, including the minimum-degree theorem.

Reviewed: finite translated facet covering and periodicity; rational-normal quotient argument with expanding patches; rational offsets and primitive integer eigenvalue; spanning of genuine normals; periodic rational polyhedral arrangement; finite Laurent module and exact rational coefficient constraints for degree and smoothness; same-family refinement and forcing absorption; mixed derivative lower bound across the eigenspace groups; compact general-position box spline constructions for the sharp upper bound.

The author’s exact standalone Node.js checker was run successfully. It checks:
- all 13,808 nonsingular 2×2 integer matrices with entries from −5 through 5, comparing exact powers through six against the trace/determinant classification;
- 1,576 scalar-power positives, with least-order counts 1:10, 2:1282, 3:104, 4:124, 6:56;
- 89,232 exact primitive-normal orbit steps, including cumulative integer scaling;
- 16,709 exact rational-grid evaluations of a two-dimensional nodal hex-hat refinement formula for scalar factors 2 through 8.

These are corroborative diagnostics, not a finite proof of the general theorem or a Gröbner implementation. The independent reviews were analytic; the root independently reran the provided Node.js checker and reproduced all stated counts. The cyclotomic-order bound is on individual factors, not necessarily their least common multiple.

The source version and older scalar and vector spline literature were checked. The source’s scalar-power obstruction; Dai–Wang’s scalar admissible-dilation theorem; Goodman’s bivariate rational lattice-mesh generators; and standard box-spline degree and regularity are explicitly credited. Exact all-dimensional prescribed-profile embedding and the vector-family degree lower bound are the scoped contributions; priority remains provisional. No external peer review or formal-proof compilation claimed.