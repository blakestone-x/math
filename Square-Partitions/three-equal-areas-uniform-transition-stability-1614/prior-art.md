# Sources and reproducibility

Literature check: 2026-12-12.

* The [three-area theorem](../three-equal-areas-all-rectangles-1593/theorem.md)
  is the mathematical dependency. In particular, this note uses its
  §1 crossing and lens estimates, §§2–3 core repair and topological
  reduction, §4 exact field identity, §5 slicing, and §7 exact-area
  density bridge. The [review manuscript](../three-equal-areas-all-rectangles-manuscript-1604/README.md)
  includes numerical predecessors and a diagram. The earlier bound
  was for fixed data and did not assert uniformity across the change
  of minimizing type.
* For the approximation input, see A. Braides, S. Conti and A. Garroni,
  [Density of polyhedral partitions](https://arxiv.org/abs/2105.14530),
  Theorem 2.1 and Corollaries 2.4–2.5. Exact areas and vertex
  corrections use the separate argument in the repository.
* B. Deng, J. Li and Y. Liu, [Relative isoperimetry in the three-dimensional
  cube: classification and quantitative stability, v2](https://arxiv.org/abs/2610.08644v2),
  [§8.5, Theorem 8.4, (8.37), Corollary 8.5](https://arxiv.org/html/2610.08644v2#S8.SS5),
  is a particularly relevant antecedent. Their local estimate keeps
  the full gap. The present addendum does not claim priority for the
  two-family method, and does not use their cube theorem in the proof.
  Use the cited version, as the [later abstract](https://arxiv.org/abs/2610.08644)
  focuses on the three-dimensional box profile.
* The three-region disk problem of A. Cañete and M. Ritoré,
  [Least-perimeter partitions of the disk into three regions of given areas](https://arxiv.org/abs/math/0307207),
  has different boundary geometry. The [square relative profile](https://doi.org/10.5802/crmath.243)
  of H. Brezis and A. Bruckstein is for one enclosed set and its
  complement.

Searches included competing isoperimetric model families, quantitative
cluster stability, three equal-area regions in rectangles, the specific
transition aspect ratio, perimeter-minimizing planar partitions, and
geometric optimization discussions. No independent derivation of this
specific Y–strip coefficient was identified in this pass. This is not
a priority claim, a proof-assistant verification, or external peer review.

## Checking the constants

Run `python3 check.py` with Python 3.9 or newer and compare to
[replay.txt](replay.txt). It uses integer square roots, exact rational
arithmetic and alternating arctangent series. The angle in the overlap
formula is evaluated by
$$
I=\tfrac12\left(\arctan\left(\frac{\sqrt{1-C^2}}{C}\right)
-C\sqrt{1-C^2}\right).
$$
The arguments of all arctangents lie in $[0,1)$, so partial sums with
an even number of terms bound from below, and odd from above. Machin's
identity gives the enclosure of $\pi$. Square roots are rounded
outwards at grid spacing $10^{-32}$. All eight guard functions have
their minima at corners in the sense that some corner attains each
minimum, by concavity; no gridded minimization over partitions is used.
The script separately checks the scalar error allowances and all six
strip assignments. The geometric and measure arguments are analytic,
not inferred from these tests.

The constant $10^{-6}$ is a sufficient uniform value only. Formula
(2) of the [theorem](theorem.md) gives a bounded remainder for the
best one-family constant; it does not claim this remainder converges
or is best possible.
