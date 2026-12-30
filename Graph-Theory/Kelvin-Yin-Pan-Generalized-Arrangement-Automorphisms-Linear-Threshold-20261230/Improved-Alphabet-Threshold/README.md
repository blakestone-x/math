# Improved alphabet threshold for generalized arrangement graphs

For injective k-tuples with edges at Hamming distance r, this companion proves that distance-one pairs uniquely maximize common-neighbor count when

**n ≥ k−r+min(k,2r)+3**, k≥3, 2≤r<k.

The ordinary arrangement graph is then reconstructed, so the automorphism group is the direct product of symbol and position permutation groups. All intermediate r are covered simultaneously by n≥floor(3k/2)+3, and r=k−1 by n≥k+4.

This improves the [pinned parent theorem](https://github.com/blakestone-x/math/blob/fdb112719c179bce91015c1c6da881f52d16a811/Graph-Theory/Kelvin-Yin-Pan-Generalized-Arrangement-Automorphisms-Linear-Threshold-20261230/manuscript.tex), which established n≥2k+1. Both are parts of the same source problem: [Yin et al. Question 5.1](https://doi.org/10.1002/jgt.22690), restated as [Pan Question 1.1](https://doi.org/10.1016/j.disc.2026.115370). Endpoints were known. The improved estimate came from a Dreamer proof handoff and passed two independent analytic audits.

The maximum-common-neighbor criterion fails or ties at (4,3,2) and (5,4,3). These facts do not disprove the expected automorphism group. No full small-alphabet classification is claimed.

- manuscript.tex: standalone proof
- manuscript.pdf: compiled manuscript
- VERIFICATION.md: audit and exact diagnostic details
- independent_checker.py: standard-library exact diagnostics (run `python3 independent_checker.py`)
