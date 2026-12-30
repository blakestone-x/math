# Exact layered graph distances in Lean

The explicit finite layered graph has diameter N+2 and maximum antipodal distance 4 for N≥2. The 58 declarations establish admissible walks, distance bounds, attainment, and the antipodal involution and isometry. The convex-polytope realization and higher-dimensional cube product are proved separately in the paper.

[Proof](HubardLayer.lean) · [Independent import check](CheckHubard.lean)

Run `MATHLIB_ROOT=/path/to/mathlib bash build.sh` with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Source and import reports match, with only standard Lean axioms.
