# Weighted Large-Digit Lüroth Sums: Complete Full-Hull and Maximum-Component Classifications

[Manuscript (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)

For arbitrary lower digit bounds k₁,k₂≥2 and positive weights P,Q, the manuscript completely characterizes when the weighted sum of two actual infinite large-digit Lüroth sets is its entire positive hull.

- **Equal bounds k≥3:** precisely when the larger weight divided by the smaller belongs to [max(1,k(k−2)/(k+1)), (k²−1)/(k−2)].
- **Distinct bounds both at least 3:** never. Open gaps accumulate at the upper endpoint, because their top-cylinder contractions have irrational logarithm ratio.
- **One bound 2:** precisely when that interval summand is wide enough to cover the largest gap of the other, with equality included.
- **Both bounds 2:** always.

The exact connected component containing the sum's maximum is also determined in every case. For equal k it is obtained by scaling the larger summand through isolated top cylinders to the full-hull strip, or else collapses to a singleton. This provides an exact interval endpoint, not just an existence result.

The proof uses Lee's recent normalized greedy regions as constructive input and a new arithmetic gap obstruction for unequal top contraction scales. It concerns ordinary full positive hulls, not modulo-one coverage or all interior components.

[Lean formalization of the weighted equal-bound criterion and gap geometry](Lean/WeightedSumsets/README.md).
