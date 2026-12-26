# Actual matrix/product and projective polynomial VC encodings in Lean

**Status:** actual fresh Lean 4.30.0-rc1 pinned triple proof build and standalone importer, and independent exact scope review and importer. No additional axioms or placeholders in the 12 checked matrix declarations.

Formalizes the matrix equality and projective proportionality polynomial blocks in Section 3 of the matrix-target reconstruction manuscript at commit 66188856. All degree bounds and equivalences, arbitrary repeated triple label indices, field including characteristic 2, nonzero matrix products and unit-matrix bridge, arbitrary assignment domain. The resulting degree-three shattering bound is t<6nd². The named subgroup embeddings, Mathlib quotient PGL identification, stochastic sampling and group-reconstruction query complexity are not claimed formally verified. Prior binomial and numeric VC sources included for dependency reproducibility.

Use `bash build.sh` with Lean 4.30.0-rc1 and the nine pinned built Mathlib dependency directories, setting BIST_MATRIX_VC_DEPS if needed. This rebuilds fresh local proof objects and runs Check.lean; not a dependency bootstrap.

[Matrix proof](BISTMatrixVC.lean) · [Build](build.sh) · [Importer](Check.lean) · [Scope audit](scope-audit.md).
