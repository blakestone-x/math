# Independent prescription of all intrinsic-volume maximizing section and projection directions

For any $n\ge3$, independently prescribe the $n-1$ unoriented normal lines at which the respective intrinsic volumes $V_1,\ldots,V_{n-1}$ attain their unique maxima.

- One centrally symmetric, real-analytic, positively curved convex body realizes **every prescribed section normal**, with unique maximizing affine offsets at the center.
- A separate body realizes **every prescribed orthogonal projection normal**.
- Both bodies can be arbitrarily close to the unit ball in the smooth topology.
- The analogous independent minimum-normal prescription holds for central sections and for projections (separate bodies).

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

The proof uses a two-radius base ellipsoid with a degenerate normal maximum set, independent elementary curvature polynomial weights on its meridional ellipsoids, even Funk inversion and exact finite-parameter adjustment.

### Scope and credit

The original 3D area/perimeter angle questions [MO 511000](https://mathoverflow.net/questions/511000) and [MO 511069](https://mathoverflow.net/questions/511069) already have prior accepted formal proofs in Left to Solve. The section construction is credited to [catyeo18, PR 224421](https://github.com/lefttosolve2/open-math-agents/pull/224421) (December 8, 2026); the projection construction is a cubic support function in the [existing Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/mo-511069.lean). The present theorem is the stronger centrally symmetric, arbitrary-dimensional, all-intrinsic-volume simultaneous prescription within each separate body.

A further exact antecedent is Zixuan He, [Unique brightest and longest shadows at any prescribed angle](https://worldresearchstate.com/research/papers/WRS-P001953/v/1/paper.pdf), WRS-P001953-v1 (December 3, 2026), which proves arbitrary angles between unique maximal projected area and perimeter normals in ℝ³. The arbitrary-dimensional centrally symmetric all-intrinsic-volume theorem and the [joint max/min companion under orthogonal spans](../Nandakumar-AllIntrinsicVolumes-SimultaneousMaxMinOrthogonalSpanPrescription-20261230/README.md) have the stated stronger scope.
