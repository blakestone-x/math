# Rational exact-support counterexamples and full equivalences

Parent: [Horn–Zhan universal PSD block spectral-radius pattern classification](https://github.com/blakestone-x/math/blob/f3996246662108031f954624f698d320aff7b683/Linear-Algebra/HornZhan-BlockPositiveSemidefinite-PerronSpectralRadius-ExactUniversalDirectedAndHermitianPatternClassification-20270101/paper.pdf).

Exact dependencies: LeanDirectedObstructionsAndBipartite (72), LeanOddSafeSCCEmbedding (86), LeanFullRelaxedClassifications (37), LeanFullExactPDClassifications (22). All source manifests are pinned in build.sh.

* `RationalEntries A` literally means each complex matrix entry is the image of a real rational number.
* The directed forbidden-pattern witnesses are actual rational matrices. For the odd-cycle Hermitian witness, the rank-one vector family is continuous in arbitrary real vector parameters, PSD on every block and Hermitian for every such choice. Coordinatewise rational vectors are dense, and the set of non-Perron matrices is open by the earlier determinant compactness proof. This gives an actual rational PSD-block odd-cycle witness, retaining all constraints; zero extension preserves rationality.
* `full_rational_exactPD_directed` and `full_rational_exactPD_hermitian` prove the exact positive-definite support universal classifications restricted all the way to real rational entries. Positive rational perturbation size and identity mask preserve rational entries.
* The explicit existence corollaries state that every directed pattern failing the safe SCC condition and every symmetric off-diagonal pattern failing bipartiteness has an actual real-rational exact-support positive-definite-block non-Perron witness (globally Hermitian in the second case).

Together with the earlier complete relaxed and exact-support classifications, this establishes the full mathematical statements of both universal Theorems A and B, including real-rational strict-support witnesses. Block dimension is expressed by a given injection Fin 2 ↪ W; vertex and block types are nonempty finite types. No individual-matrix Perron criterion is claimed.

Build: Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; bash build.sh checks all dependency manifests and compiles 72+86+37+22+31 declarations, comparing source and fresh import axiom reports.
