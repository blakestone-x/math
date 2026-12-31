# Exponential illumination labels on sufficiently high-dimensional simplex faces

This companion establishes a cardinality-free, universal random-label volume comparison for every subset of a fixed sparse coordinate face of a probability simplex (or every subset whose compatibility components each use at most (r) coordinates).

For ambient dimension (d\ge\lceil2000r^2\log(2r)\rceil), the expected number of distinct labels of the common exponential coupling is at most the normalized volume of the union of the simplex translates. Equality holds exactly for pairwise disjoint supports. Sharper explicit sufficient inequalities appear in the theorem. The argument does not seek an optimal dimension threshold.

The proof combines an elementary total-coordinate-range estimate on groups, a geometric net of at most (r) centers, a beta-distribution estimate on an entire cross-group translate-union intersection, and pointwise accounting of repeated exponential labels. The cross-group estimate does not depend on target cardinalities. This gives an additional hereditary factor condition for products, including arbitrary target sets and the usual pairwise-antipodal equality characterization for simplex dimensions at least two. It does not settle the unrestricted product conjecture.

## Prior and scope
- Dave Goel, [Products of Triangles Satisfy Hadwiger's (1957) Illumination Bound in Volume Form for Every Set of Points](https://github.com/david44hello/paper_illumination_volume_bound_simplices/tree/v1), Dec. 28, 2026, Hexagon 2612.12948v1, Zenodo 25725086. The original deterministic one-simplex theorem, restricted random-label cases, and product slice argument are prior.
- Angel–Spinka, [Pairwise optimal coupling of multiple random variables](https://arxiv.org/abs/1903.00632), credited for the exponential coupling and agreement inequality.
- Related companion: [Local clusters, weighted overlap forests and hybrid criteria](https://github.com/blakestone-x/math/tree/c7efb3595e29eac95eb84c3365cfa252305d2d6c/Convex-Geometry/Kelvin-Goel-Simplex-Illumination-Local-Cluster-Weighted-Forest-Hybrid-20261231).
- The genuinely new regime here is (r\ge4), unrestricted cardinality and geometry within the sparse coordinate face or components, with explicit ambient dimension dependence. No claim of first deterministic single-simplex result or unrestricted product theorem.

The manuscript is an analytic proof, not a numerical or proof-assistant certificate. See VERIFICATION.md for independent review scope.

[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
