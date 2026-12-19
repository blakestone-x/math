# Independent audit of the three- and eight-pole bounds

I found no defect in the six fixed-design certificates or their stated interpretation. This is a mathematical and numerical audit. It does not validate fabrication tolerances experimentally. The table below records reruns of the original rational checker, rounded here for readability. The inequalities in the release table all have the stated direction.

| Row | Lower bound on net power | Upper bound on loaded heat | Lower bound on gain |
|---:|---:|---:|---:|
| 0 | .3324433156 | 1.517184020 | 5.0882% |
| 1 | .3354565821 | 1.515730491 | 6.0407% |
| 2 | .3362114305 | 1.517887546 | 6.2794% |
| 3 | .3404918719 | 1.517395143 | 7.6324% |
| 4 | .3481636691 | 1.517899130 | 10.0576% |
| 5 | .3550445795 | 1.518409103 | 12.2327% |

## Checks of the proof

* The all-pass branches do realize the two gate matrices. Both signs of each root's imaginary part are handled by folding to the lower half-plane. The disjoint disks before and after folding exclude cancellations across distinct poles. The determinant counts include the repeated first gate. In particular three **distinct** poles do not imply McMillan degree three.
* A branch occurrence in the two directions of the matched stage has the same error. Its angular derivative changes sign if the branch sign changes, but that sign stays fixed over energy and all affected edges. This justifies the absolute value after summing. Independent errors at different energies would not allow this step. The same reservation applies to state-dependent pole locations, which are excluded.
* The gradient bounds for the approximate pole centers and the logarithm-series remainder cover the disk radii and the fabrication offsets separately. For the product term, Cauchy–Schwarz uses the upper bounds on both nonnegative factors. Using twice the base moment errors for differences such as V−T is sufficient. Centered angle noise contributes a second-order bound for each factor separately and another for their product. The final probability envelope is charged on all six edges.
* On each sign cell the two polynomial weights and the Fermi difference or density have constant sign. Thus the absolute value of the signed integral after truncation encloses the variation needed for the spectral derivative estimate. The full and averaged relative-density bounds follow from the term ratios of the exponential series. The averaged thermal derivative bound uses the product of the two endpoint temperatures.
* The 28-node weights reproduce the claimed moments exactly. The analytic disk majorants, Taylor remainder bound, rational scaling and downward rounding of signed quantities fit inside the stated error budgets. For omitted tails the actual probabilities lie in [0,1], so the direct absolute estimate needs no sensitivity expansion. The contraction test subtracts the identity only from the first four adjusted rows, and the stability test uses the four unadjusted rows. The latter includes all eight sign patterns up to reversal. Stability concerns the specified storage dynamics locally. Uniqueness outside the box is not needed.
* The benchmark recomputed independently at 60 digits gives direct power 0.316346711370206054394959 and heat 1.52092506845543428205646. The reference is the ideal direct operating point. The performance guarantee permits lower heat and includes the stated external costs.

## Additional numerical tests

1. The supplied scripts passed with the sibling matched-heat package on the Python path. The checker gave all 192 positive stability pivots. Replay reproduced 2,864 cases on each grid with maximum reported grid change below 9.46e−11. Search reproduced all six designs to their selected rounding. RF export read back 11,722 total points, maximum entrywise unitarity error below 1.94e−14. The screen passed all five self-tests and classified the four synthetic sweeps as stated.
2. **compare_nodes.py** reads the shipped quadrature results and evaluates each channel independently using 48 Gauss–Legendre nodes per original sign cell, trigonometric gate expressions and stable logistic differences. All 446,120 scalar moments agreed to within 1.34e−15 absolute error and less than 2.67e−6 of the claimed individual allowance. The channel comparison is numerical and deliberately uses the same cell cuts to match the certificate.
3. **challenge.py** imports none of the release code. It reconstructs nominal roots at 60 decimal digits, computes phase changes as arguments of complex ratios, chooses adverse pole, angle and conductance corners using signed sensitivities of each adjusted row, and adds a centered **skewed** two-point noise distribution with probabilities 0.02 and 0.98. A further residual perturbation mixes in the best of ten reciprocal permutations separately on each energy cell according to the signed objective. Newton solves use analytic derivatives. The script checks all 16 vertices of the state box for each of 72 perturbed designs, on each of two independent meshes with orders 14 and 28. All tests passed. The largest mesh difference was below 2.56e−12. The largest observed equilibrium displacement was below 0.830 of the permitted radius. The largest sampled contraction norm was below 0.109 and the smallest sampled symmetric-part eigenvalue exceeded 0.358. These sampled values are supporting evidence only.
