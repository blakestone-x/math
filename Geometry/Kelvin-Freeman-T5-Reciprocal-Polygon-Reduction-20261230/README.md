# Exact reciprocal-polygon reduction of the seven-vertex surface-area problem

**Scope:** All strict combinatorial pentagonal bipyramids, including nonplanar belts and nonantipodal apices. This is substantial structural progress toward [Freeman et al. Conjecture 1.2](https://arxiv.org/html/2212.12778v2), not a proof of the global conjecture.

## Results
1. An exact global parametrization: normalize the distinct poles by a projective ball automorphism. The two stereographic belt polygons must both be strictly convex, with reciprocal radial lengths. Their joint convexity is equivalent to two explicit local inequalities per belt vertex. The original area is computed exactly by a homogeneous-coordinate triangle-area formula for the inverse boost; no assumption that normalization improves area.
2. For every origin-containing strict T5 with area at least the conjectured value 7.560546…, the normalized azimuth gaps have a uniform positive separation from both 0 and π. All such configurations have normalized radii between 1/20000 and 20000 and boost bounded away from 1. This excludes all angular-endpoint degeneration, including nonantipodal competitors; no numerical angular radius claimed.
3. Nonsimplicial boundaries that could still attain the candidate reduce to one quadrilateral, or two quadrilaterals at adjacent belt indices and opposite poles. Other patterns reduce to previously excluded graph types or face counts. Neither remaining pattern is proved feasible at high area or ruled out.

## Proof and verification
- [Standalone manuscript](manuscript.tex) / [PDF](manuscript.pdf)
- [Verification and primary sources](VERIFICATION.md)
- Two independent internal analytic audits passed, including the nonsimplicial classification. Classical stereographic and projective geometry, prior graph exclusions, the six-vertex maximum and planar-bipyramid results are credited.
- Full unrestricted T5 interior, T4, and the remaining nonsimplicial competitors are open in this work. No external review or first-priority claim.

Compile with `pdflatex manuscript.tex` twice.


## Exact two-quadrilateral boundary exclusion
[Certified remaining double-quad case](Double-Quad-Hyperbolic-Cycle-Certificate/README.md): upper bound 7.5603, below the conjectured optimum. Two independent reviewers replayed the exact 12,764-node interval certificate. One-quadrilateral and strict interior T5 and T4 remain open.
