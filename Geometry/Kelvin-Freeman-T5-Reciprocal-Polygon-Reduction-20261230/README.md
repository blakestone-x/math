# Seven-vertex inscribed surface-area problem

**Completed proposed theorem (30 December 2026):** the [full computer-assisted proof of Freeman et al. Conjecture 1.2](Global-Seven-Vertex-Theorem/README.md) establishes the unrestricted maximum $5/4\sqrt{50-6\sqrt5}$ and uniqueness of the regular pentagonal bipyramid, up to orthogonal transformation. Both final branches and all prior dependency cases passed multiple independent internal reviews; external expert review remains pending. [Read the nine-page proof](Global-Seven-Vertex-Theorem/paper.pdf).

## Original reciprocal-polygon reduction

**Scope:** All strict combinatorial pentagonal bipyramids, including nonplanar belts and nonantipodal apices. This original reduction manuscript was partial progress toward [Freeman et al. Conjecture 1.2](https://arxiv.org/html/2212.12778v2).

## Results
1. An exact global parametrization: normalize the distinct poles by a projective ball automorphism. The two stereographic belt polygons must both be strictly convex, with reciprocal radial lengths. Their joint convexity is equivalent to two explicit local inequalities per belt vertex. The original area is computed exactly by a homogeneous-coordinate triangle-area formula for the inverse boost; no assumption that normalization improves area.
2. For every origin-containing strict T5 with area at least the conjectured value 7.560546…, the normalized azimuth gaps have a uniform positive separation from both 0 and π. All such configurations have normalized radii between 1/20000 and 20000 and boost bounded away from 1. This excludes all angular-endpoint degeneration, including nonantipodal competitors; no numerical angular radius claimed.
3. Nonsimplicial boundaries that could still attain the candidate reduce to one quadrilateral, or two quadrilaterals at adjacent belt indices and opposite poles. Other patterns reduce to previously excluded graph types or face counts. Neither pattern was ruled out by this initial manuscript; subsequent certificates below exclude both.

## Proof and verification
- [Standalone manuscript](manuscript.tex) / [PDF](manuscript.pdf)
- [Verification and primary sources](VERIFICATION.md)
- Two independent internal analytic audits passed, including the nonsimplicial classification. Classical stereographic and projective geometry, prior graph exclusions, the six-vertex maximum and planar-bipyramid results are credited.
- At the original reduction stage these cases remained open; the subsequent certificates below exclude all nonsimplicial cases and strict T4. No external review or first-priority claim.

Compile with `pdflatex manuscript.tex` twice.


## Exact two-quadrilateral boundary exclusion
[Certified remaining double-quad case](Double-Quad-Hyperbolic-Cycle-Certificate/README.md): upper bound 7.5603, below the conjectured optimum. Two independent reviewers replayed the exact 12,764-node interval certificate. Subsequent certificates exclude one-quadrilateral and strict T4 cases as well.


## Subsequent graph exclusions and stability work
- [One-quadrilateral boundary exclusion](One-Quad-Conditional-Height-Certificate/README.md): all nonsimplicial origin-containing candidates excluded at area ≤ 7.5605.
- [Strict T4 exclusion](Strict-T4-Mixed-Edge-Face-Certificate/README.md): with all preceding graph exclusions, only the strict pentagonal-bipyramid graph can maximize area.
- [Single-point area increment](Single-Point-Increment-Localization/README.md): stronger exact geometric localization.
- [Original-coordinate roof slopes and unrestricted-latitude stability](Original-Roof-Slope-Explicit-Stability/README.md): exact parameterization, explicit area deficit for apex midpoint ≤ 1/50 and centered azimuth cosines ≤ 1/3, and a rational obstruction to same-sign flattening.
- [Two explicit local radii](Explicit-Local-Radii/README.md): vertex radius 1/400 and separate face-coordinate radius 1/75, with exact Hessian replay. No quantitative bridge between gauges or global high-area localization is asserted.

The [final unrestricted theorem](Global-Seven-Vertex-Theorem/README.md) now closes the strict T5 case, with exact small-spoke exclusion and anchored global equality certificate. All listed results are internally independently audited, with external review pending.
