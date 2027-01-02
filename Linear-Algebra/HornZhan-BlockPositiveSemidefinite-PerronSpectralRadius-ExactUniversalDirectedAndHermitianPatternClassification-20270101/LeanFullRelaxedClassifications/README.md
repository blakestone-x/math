# Full relaxed PSD support classifications

Parent: [Horn–Zhan universal PSD block spectral-radius pattern classification](https://github.com/blakestone-x/math/blob/f3996246662108031f954624f698d320aff7b683/Linear-Algebra/HornZhan-BlockPositiveSemidefinite-PerronSpectralRadius-ExactUniversalDirectedAndHermitianPatternClassification-20270101/paper.pdf).

Exact source dependencies: LeanDirectedObstructionsAndBipartite (72 reports, immutable a7823c0a2c603f823e78f3275efa5cdce67cca91, manifest SHA256 61a80ef599e02ac34419cfbb593f5972edadf7ac75117bdec7787bc461891ea9) and LeanOddSafeSCCEmbedding (86 reports, immutable e667fe6ff618405b51603a6f2e1dd64b7e917bd0, manifest SHA256 5213cb3620cafac390a0c7c2ddae1912defba90da15928b443bb4f4314ba5b64).

* `full_relaxed_directed`: for any nonempty finite vertex and block-coordinate types V,W with an injection Fin 2 ↪ W, every complex block matrix with each block PSD and all forbidden arcs zero has a nonnegative real eigenvalue dominating all eigenvalue moduli iff each SCC is a singleton or loopless bidirected pair. All local obstructions are embedded into the actual graph; the converse repeatedly removes an actual sink SCC and applies triangular spectral union.
* `full_relaxed_hermitian`: for symmetric off-diagonal allowed support, the corresponding universal Hermitian PSD-block property holds iff the allowed off-diagonal graph admits a bipartition. A graph without a two-coloring has an odd closed walk; a shortest odd closed walk is injective before its return, and the explicit odd-cycle counterexample is embedded into the original graph.

This is the complete relaxed-support formulation of Theorems A and B, with all combinatorial and spectral implications actual Lean statements. Exact positive-definite support perturbation and rationality of strict witnesses are not asserted by this package.

Build: Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN, then bash build.sh. Sibling dependencies can be overridden with HORN_BASE and HORN_COMP. All dependency and new source manifests are checked and 72+86+37 source reports compared with fresh-import reports.
