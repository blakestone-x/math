# Technical audit and literature record

The full finite-horizon signed-measure proof was frozen on December 31, 2026, and independently reconstructed by the geometry and literature-review lanes, as well as the research coordinator. The exact 14,202-byte frozen argument includes the tangent-space derivative, total-variation Taylor expansion of the one-leaf path law, geometric orbit bound, compatibility of horizon limits, switch counts, spectral persistence representation, uniform covariance estimate, and application of the existing exit-time inequality. No formal Lean certificate is claimed.

The manuscript compiles in two pdflatex passes without warnings or overfull boxes; all six pages were visually inspected.

## Scope and checked sources

- Alves, Baldasso, Moreira, Teixeira, arXiv:2606.11503v1, actual Theorem 4.1 and Section 12 Problem 7 (pages 39–40): first asks continuous-time persistence limit, then asks its large-time behavior. The theorem here answers the first and gives bounds, not an asymptotic equivalent/order, for the second.
- Physics Commons #15868 was accepted as PC-91627 on December 31. The actual issue comments describe acceptance of an open problem and contain no proof.
- Hammond–Mossel–Pete, arXiv:1111.6618v3, actual Theorem 1.1 equation (1.3): credit this for the exit-time bound from normalized pairwise decorrelation.
- Jonasson–Steif, arXiv:1504.04190, actual Theorem 1.25, deals with iterated-majority volatility at unscaled times and varying densities, not the finite-window critical path-TV limit.
- Current searches and historical exact-query searches (December 31, including rolling 90 days), own repository source ID, Kelvin index, raw WRS and AIRR index were screened. The actual WRS-P013830 concerns triangular Liouville dynamical-percolation path scaling; WRS-P013790 concerns infinite-tree survival time components and pivotal switches. Neither is the recursively composed arbitrary Boolean seed path law proved here. Searches found no matching finite-window path-TV result.

The claim is a path law in total variation on every fixed finite horizon; no infinite-horizon total-variation convergence or optimal convergence rate is asserted. The known two-time scaling theorem is credited. The classical exit-time inequality is not presented as a new general theorem.
