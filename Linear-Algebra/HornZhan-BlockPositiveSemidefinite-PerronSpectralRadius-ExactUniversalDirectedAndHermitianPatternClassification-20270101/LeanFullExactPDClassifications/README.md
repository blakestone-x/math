# Full exact positive-definite support equivalences

Parent: [Horn–Zhan universal PSD block spectral-radius pattern classification](https://github.com/blakestone-x/math/blob/f3996246662108031f954624f698d320aff7b683/Linear-Algebra/HornZhan-BlockPositiveSemidefinite-PerronSpectralRadius-ExactUniversalDirectedAndHermitianPatternClassification-20270101/paper.pdf).

Exact source dependencies: LeanDirectedObstructionsAndBipartite (72), LeanOddSafeSCCEmbedding (86), LeanFullRelaxedClassifications (37). Their source manifests are pinned and checked by build.sh.

* `perron_closed`: the actual set of finite complex matrices possessing a nonnegative real eigenvalue dominating all eigenvalue moduli is closed. This proof uses boundedness of eigenvalues, extraction of a convergent subsequence, continuity of the determinant, and a quantitative product-of-roots lower bound to ensure the limit eigenvalue still dominates every limit eigenvalue. It does not assume spectral-radius continuity.
* `exactPD_perturbation_exists`: every supported PSD-block non-Perron matrix can be perturbed by a positive rational epsilon times the identity on each allowed block to give positive definite blocks exactly on the allowed arcs and zero blocks elsewhere, while remaining non-Perron.
* `full_exactPD_directed` and `full_exactPD_hermitian`: the exact-support positive definite formulations of Theorems A and B, with the same SCC and bipartite classifications as the relaxed PSD formulations. The perturbation preserves global Hermiticity when the pattern is symmetric off the diagonal.

Together with the checked relaxed-support classification, this proves both exact support equivalences, not just the local counterexamples. The assertion that all matrix entries may be chosen real rational is separate and is not claimed here merely from the rational perturbation size.

Build: Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; bash build.sh verifies exact source manifests and compiles all dependency and new modules in a fresh temporary directory, then compares all 72+86+37+22 source reports with fresh import reports.
