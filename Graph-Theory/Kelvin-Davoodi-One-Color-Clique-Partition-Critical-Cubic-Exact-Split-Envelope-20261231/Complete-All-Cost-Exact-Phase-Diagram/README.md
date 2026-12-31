# Complete one-color clique-partition penalty curve

This work resolves the one-color scalar dual optimization for **every nonnegative missing-edge penalty** \(c\). It completes the previously unresolved intermediate costs in [Davoodi's Appendix A](https://arxiv.org/abs/2612.47431v1) and our [critical cubic and near-critical split result](https://github.com/blakestone-x/math/tree/7b53b5b4836faae4d8fc16a6a55a9a24dad2b82d/Graph-Theory/Kelvin-Davoodi-One-Color-Clique-Partition-Critical-Cubic-Exact-Split-Envelope-20261231), including the [first transition companion](https://github.com/blakestone-x/math/tree/14b8622d130a535656deabb388b981a2cfac4ccb/Graph-Theory/Kelvin-Davoodi-One-Color-Clique-Partition-Critical-Cubic-Exact-Split-Envelope-20261231/Exact-First-Transition-Diffuse-Extremizers-Spherical-Simplex).

The exact supremum is:
- \((1-c)/2\) for \(0\le c\le\sqrt7/3\);
- \(\max_{k\ge1}\phi_k(c)\) for \(\sqrt7/3\le c<2\), where
\[
 \phi_k(c)=\frac{2}{k(k+1)}
 \frac{2-c-2/(k+1)}{c+(4k+2)/(k(k+1))};
\]
- zero for \(c\ge2\).

The integer phases occur in exact consecutive order, with explicit radical transition thresholds, one active index between thresholds, and two adjacent indices tying at a threshold. The dual supremum is attained by a finite triple **if and only if** \(c\le\sqrt7/3\). The exact limiting penalized integral clique-partition value at every fixed cost is half the displayed supremum.

The proof combines an improved arbitrary-size collision estimate, 47 exact rational occupancy certificates, and a fully closed two-dimensional cost/mass coverage. The primary exact certificate closes 75 rectangles with 49,817 nodes. An independent implementation using different fixed-point precision and subdivision rules also closes every rectangle.

Files:
- `paper.tex` / `paper.pdf`: complete statement, proof and scope.
- `certificate.js` / `certificate-output.json`: standalone exact primary checker and terminal.
- `independent-certificate.py` / `occupancy-certificates.json` / `independent-certificate-output.txt`: independent exact checker, its data and terminal.
- `check-patterns.py`: independent individual-edge expansion check.

**Scope:** the one-color scalar problem is complete. The complementary two-color sum and product conjectures in Davoodi's paper remain unresolved here. No exact finite-order graph optimizer, simultaneous cost/density limit, graph edit stability, or external peer review is claimed. Source companion papers stated to be in preparation were not available, so absolute priority remains provisional.

