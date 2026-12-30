# Explicit Treewidth Bounds for Steiner Orientation

The two constructive bounds are:

- For augmented underlying treewidth \(w\), deterministic \(2^{O((w+1)^2)}\operatorname{poly}(|I|)\) time for signed reachability demands, exact orientation counts and minimum additive orientation cost.
- For \(k\) positive demands and original underlying treewidth \(t\), deterministic \(2^{O(k(t+1))}\operatorname{poly}(|I|)\) time for feasibility and minimum-cost orientation with path witnesses.

The algorithms make explicit the parameter dependence left open in [Hanaka et al., ISAAC 2025.38, Section 8](https://doi.org/10.4230/LIPIcs.ISAAC.2025.38). They use two-sided reachability matrices (with the reachability arrangements of Blažej et al. credited as an antecedent) and standard local unit-path degree certificates. No optimal-dependence or feedback-vertex-number-one classification is claimed.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification evidence](VERIFICATION.md)
