# Audit of the 17 December probe-budget draft

Blake Stone's draft *How many floating probes are needed?* gives the following finite bounds. The independent script audit_inherited.py recomputes every table inequality using integer and rational enclosures. Run it alongside verify_counts.py under Python 3.11 or later. The arithmetic below uses the draft's scaling by $10^{11}$.

| p | L lower | Entropy lower at equal temperatures | Entropy upper | Loss upper | Bound range |
|---:|---:|---:|---:|---:|---:|
| 0.69 | 17,249,566,978 | 895,729,096 | 895,729,097 | 748,141,299 | 19–180 |
| 0.699 | 20,602,437,380 | 87,781,657 | 87,781,658 | 84,492,644 | 234–1,600 |
| 0.6999 | 21,827,907,254 | 6,802,038 | 6,802,039 | 6,762,110 | 3,209–20,000 |

The inherited analytic steps check out under finite channel counts. A return to a lead cannot be a zero-temperature threshold because every finite input is strictly between zero and one. The moment identity fixes the sum of squared lead temperatures and its entropy bound gives the stated ceiling. Both Pinsker and the square-root distance bounds on binary divergence hold with the constants used. Repeated visits can be removed from a directed path because the two corresponding probe occupations agree. This permits the stated Cauchy bound even if the same probe serves both paths. No measurable selection of a permutation decomposition is required for this pointwise inequality. The integer counts follow because each nonintegral lower ratio bounds m+1. The interval tests independently verify all three temperature radii, both entropy directions, every cell sum and both chain loss bounds.

For sufficiency, the original linear interpolation in chemical potential and temperature gives the displayed step divergence, and the convex secant majorizes the average reciprocal temperature. Distinct probe parameters lie on two lines with different slopes in natural coordinates. The span lemma follows from parallel rigidity of a noncollinear triangle and all pairs to its vertices. A nonvertical ray fixes its slope energy uniquely, and all rays in the open half-plane can be bracketed by two small disjoint intervals. Finite positive coefficients split into finitely many reciprocal channel blocks. This argument lacks a quantitative bound on the extra channels, as the inherited draft explicitly says.

The separate paper counts.md improves both directions. It uses affine interpolation of natural parameters and a different path construction.
