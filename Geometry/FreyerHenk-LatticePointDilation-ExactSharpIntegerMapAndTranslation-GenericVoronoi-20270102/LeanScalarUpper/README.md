# Exact scalar lattice-point dilation upper bound

This verifies the scalar finite-quotient argument of Section 2 in the [parent manuscript](https://github.com/blakestone-x/math/tree/ffe51a37fa4f2fdc7106af9a93d9dada3aac20c2/Geometry/FreyerHenk-LatticePointDilation-ExactSharpIntegerMapAndTranslation-GenericVoronoi-20270102). For any positive integer m, arbitrary dimension n, any origin-symmetric convex subset K of real coordinate space, and any finite set S and T enumerating exactly the integer points of K and mK+t respectively, `translation_upper` proves `T.card ≤ (2*m)^n*S.card`. At t=0, `centered_upper` proves the sharper `T.card ≤ ((2*m)^n-2^n+1)*S.card`. 

The proof works on the actual integer vectors, actual residues in (ZMod(2m))^n, midpoint-difference injection into S on each fiber, exactly 2^n exceptional binary residue classes, and explicit bijection of their aggregated points to S. It assumes the two enumerating finsets have the stated exact membership predicates; the compactness-to-finite-enumeration wrapper, general matrix index and generic attainment are separate. 

Pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` for 12 source reports and matching fresh-import reports.
