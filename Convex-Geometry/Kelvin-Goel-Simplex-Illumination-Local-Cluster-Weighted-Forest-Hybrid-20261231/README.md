# Local and weighted-forest criteria for simplex illumination in volume form

This paper gives new analytic sufficient conditions for the illumination-volume comparison for target sets in simplices and products of simplices:

1. **Local common-mass condition.** In a d-simplex, d ≥ 3, an arbitrary target set with common-coordinate deficit δ = 1 − Σ inf x_i ≤ 1/(8d²) has expected Angel–Spinka exponential label count at most normalized translate-union volume, strictly for nonsingletons. No bound on support complexity or cardinality is imposed. An effective-dimension coordinate-merging condition follows.
2. **Weighted forest condition.** For a given random compatible-label assignment, the ratio of pair translate overlap to pair agreement probability satisfying graphic forest inequalities implies the expected-label volume comparison on every subset. Weighted-degree tests give strictness. For simplex targets these ratios have explicit total-variation bounds.
3. **Hybrid dense-cluster / weak-cross-overlap condition.** Apply a common coupling within clusters and the weighted forest test between clusters.
4. **Product transfer**, including a direct weighted forest test on entire product target families rather than requiring every individual projection to satisfy a factor condition.

All simplex product dimensions are at least two for the stated equality characterization. These are sufficient criteria, not the unrestricted product-simplex volume conjecture, four-color compatibility case, or general Hadwiger conjecture.

- `paper.tex` — complete analytic proofs.
- `check_local.js` — one independent reproducible exact rational diagnostic for the local estimate.
- `VERIFICATION.md` — independent reviews, diagnostic counts and priority scope.

Primary source: [Goel, Products of Triangles Satisfy Hadwiger's (1957) Illumination Bound in Volume Form for Every Set of Points](https://github.com/david44hello/paper_illumination_volume_bound_simplices/tree/v1), 28 December 2026, and related [random-pairing theorem](https://github.com/david44hello/paper_pair_overlaps_random_illumination/tree/v1).

[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)

**High-ambient sparse-coordinate companion:** [Universal quadratic-log dimension condition](High-Ambient-Sparse-Faces-Quadratic-Log-Dimension/) covers arbitrary target cardinality and geometry within sparse coordinate supports, or disjoint compatibility components each supported on at most r coordinates. This is a further product factor criterion, not an unrestricted product solution.
