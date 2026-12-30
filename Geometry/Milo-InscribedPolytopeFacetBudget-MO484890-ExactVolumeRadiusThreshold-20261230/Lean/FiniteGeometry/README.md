# Finite geometric core of the facet-budget theorem

The 21-declaration Lean module establishes the exact vertex-count bound for an arbitrary finite halfspace intersection, including selection of n independent active normals determining a vertex. It also verifies the scaled block-product halfspace construction, actual Euclidean unit-ball containment, and the annular support-direction implication for finite convex combinations.

Spherical cap probability, volume integration, the net approximation and Stirling asymptotics that yield the full qualitative facet threshold remain separate prose arguments.

[Lean proof](Milo.lean) · [Independent import check](CheckMilo.lean)

Run `MATHLIB_ROOT=/path/to/mathlib bash build.sh` with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All source/import reports match with only standard Lean axioms.
