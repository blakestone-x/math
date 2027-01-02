# Explicit real-symmetric forms of the Horn–Zhan classifications

Parent: [Horn–Zhan universal PSD block spectral-radius pattern classification](https://github.com/blakestone-x/math/blob/f3996246662108031f954624f698d320aff7b683/Linear-Algebra/HornZhan-BlockPositiveSemidefinite-PerronSpectralRadius-ExactUniversalDirectedAndHermitianPatternClassification-20270101/paper.pdf).

The earlier exact complex, strict-support, and rational-witness classifications are independently pinned by their source manifests (72+86+37+22+31 reports). This final wrapper explicitly restricts matrix entries to the image of real numbers in the complex matrix model, proves global Hermitian symmetry iff ordinary transpose symmetry for real entries, and proves every real PSD block is symmetric. 

* `full_real_relaxed_directed` and `full_real_exactPD_directed` are the actual universal real-entry formulations of Theorem A.
* `full_real_symmetric_relaxed` and `full_real_symmetric_exactPD` are the actual universal real symmetric formulations of Theorem B (the global condition is ordinary transpose symmetry).
* `rational_witness_directed_real_blocks` and `rational_witness_hermitian_real_symmetric` explicitly state block symmetry and, for Theorem B, global transpose symmetry of the strict-support real-rational counterexamples.

The literal nonnegative spectral Perron property is still the complex eigenvalue formulation of Definition (1), which is appropriate for real matrices as well. All blocks are complex PSD/PD with real entries. The classical m=1 Perron–Frobenius observation in the paper is not a new theorem of this package.

Build: Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; bash build.sh verifies all exact dependency manifests and reproduces 72+86+37+22+31+14 source and matching fresh-import reports, standard axioms only.
