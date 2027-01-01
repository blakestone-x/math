# Finite-rank median distance kernels

Source: [Kurusa, Open Question 7.4.3 manuscript](https://github.com/blakestone-x/math/blob/538e590e79310721a56b9e812a8cdb4d129b4590/Geometry/Kurusa-OpenQuestion7-4-3-MedianIdentity-ClassicalRigidity-FiniteRankDistanceKernels-20270101/paper.pdf).

Actual formal scope: continuous kernel propagation on every real convex triangle, span equality with the three vertices, finite-dimensional rank at most three (flat centered rank at most two), the literal source hyperbolic/elliptic/flat median formulas implying these bounds, and the evaluation pairing on the actual real function-kernel span: existence, symmetry, uniqueness and nondegeneracy. The normalized curved kernels give projective injectivity, literal hyperbolic/elliptic distance recovery, and the centered kernel gives squared-distance recovery. Open positive-cone and rank hypotheses imply elliptic positive definiteness and hyperbolic rank-three Lorentz signature. Flat open image implies positive definiteness. Topological openness of the image, exact rank from geometry, globalization across charts, projective geometry and the final classical metric classification remain in the manuscript, not in this formal package.

Lean 4.30.0-rc1; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with cached Mathlib dependencies.

The build compiles the nine modules in order, checks 80 source declarations and independently fresh-imports matching reports; allowed axioms are propext, Classical.choice and Quot.sound.
