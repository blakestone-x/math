# The intersection property: exact polyhedral classification and a broad smooth class

[Adams–Bogatyi–Frick et al., arXiv:2607.18447v1 Problem 4.6](https://arxiv.org/html/2607.18447v1) asks which normed spaces satisfy eventual contractibility (or emptiness) of intersections of bounded-radius open balls outside a large closed ball. We classify **every finite-dimensional polyhedral norm**: exactly linear Cartesian products of centrally symmetric polygons and intervals. Necessity uses Radon nerve and a facet-basis pivot; sufficiency is uniform coordinatewise maxima. The same classical geometric class was characterized by [Moreno–Schneider 2007 Thm3.2](https://home.mathematik.uni-freiburg.de/rschnei/Inters.prop.pol.5.pdf) for a different property, Minkowski-sum stability of closed-ball intersections. New equivalence candidate is the topological property, not a new class. A separate theorem gives a broad smooth sufficient class: globally strongly convex squared norm with C¹,¹ unit sphere, including all everywhere positively curved C² norms. No general all-norm classification. Source known Euclidean, planes and one plane×cube credited. He WRS-P005649-v1 already establishes the corresponding GH Jung bound independently of IP, no new GH application claim.

[Polyhedral theorem](Polyhedral.md) · [Smooth theorem](Smooth.md) · [Independent audits: polyhedral](Audit-Polyhedral-Proof.md), [analysis](Audit-Polyhedral-Analysis.md), [director](Audit-Polyhedral-Director.md); [smooth](Audit-Smooth-Science.md), [prior](Audit-Smooth-Prior.md), [director](Audit-Smooth-Director.md). Direct registry gates no exact topological equivalence, priority provisional; no external review.


### Complete classical ℓp classification
[Exact ℓp dichotomy](Lp-Dichotomy.md): in dimensions ≥3 only p=2 or ∞ satisfy the intersection property; in dimension≤2 all p qualify, as already known. For 1<p<2 and 2<p<∞ explicit two open unit balls fail for every sufficiently large dilation, with full ambient separator. p=1 uses the polyhedral classification. Three cold checks and topical direct prior gates; arbitrary norms remain open.


### General necessary C² obstruction
[Uniform directional curvature balance](C2-Curvature-Balance.md): for any C² norm satisfying the property, curvature in a common tangent at a supporting normal is uniformly controlled by curvature of every positive decomposition into supporting normals annihilating that tangent. Explicit disconnected exterior from violating configuration, at most 3(d−1) unit balls. Strictly convex case yields homogeneous curvature profile comparable to subadditive envelope. Necessary only; no all-C² sufficiency claim. [Three audits](Audit-Curvature-Analysis.md), [proof](Audit-Curvature-Proof.md), [director](Audit-Curvature-Director.md).


### Curvature-balance converse under nondegenerate multicontact
[Equivalence in a stated smooth class](Curvature-Balance-ND-Converse.md): for strictly convex C² norms where two independent support normals sharing a tangent cannot both be flat there, uniform curvature balance is necessary and sufficient. Projected ascent and minimax argument yield contractibility. No assertion CB alone suffices or full smooth classification; no example outside positive curvature currently asserted. Three cold checks and direct prior gate.


### Exact criterion and decidability for all semialgebraic strictly convex C² norms
[Semialgebraic CB equivalence](Semialgebraic-CB-Characterization.md) removes the previous nondegenerate-multicontact assumption: curvature balance forces ND by a quotient and semialgebraic growth/rotation argument. Therefore IP iff CB in all semialgebraic strictly convex norms C² off the origin, in any dimension. For explicit rational/algebraic semialgebraic descriptions, finite quantifier elimination decides the exact property. Three cold audits; no simple list, runtime bound, or assertion for arbitrary nonsemialgebraic/nonsmooth norms.


### Actual polyhedral mixed-normal algebra in Lean
[Finite algebraic classification](Lean-Mixed-Pivot/README.md): 84 declarations and 168 axiom reports independently replayed, no admissions. Derives row shape from true extreme points, constructs actual pivot, proves matching and block product, verifies coordinatewise max criterion. Topological nerve and geometric sign-rule steps remain prose; no full norm theorem formalization claim.


[Consolidated 13-page manuscript and editable LaTeX](../../Papers/Adams-Intersection-Property-Classification-20261228/README.md), containing the complete verified geometry program with attribution and limits, prepared for human review, not submitted.
