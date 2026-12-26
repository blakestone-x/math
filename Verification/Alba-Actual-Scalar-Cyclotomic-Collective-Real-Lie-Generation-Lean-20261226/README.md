# Actual scalar cyclotomic resonance and collective real Fourier Lie algebra in Lean

The formal scalar theorem gives prime iff balanced selection, exact pathwise moments, and a composite stationary rank-one witness for the finite momentum model. The actual Lie theorem checks that the source collective Fourier noise matrices generate the full real skew-Hermitian traceless tuple Lie algebra at every distinct momentum for ν≥2, using matrix units, interpolation, and complexification. These are unconditional finite algebraic theorems, not a formal stochastic diffusion, Haar convergence or thermodynamic statement. Those claims remain separately audited prose.

- [Scalar cyclotomic module](AlbaCyclotomic.lean)
- [Actual Fourier real Lie generation](AlbaLie.lean)
- [Standalone importer](Check.lean)
- [Fresh build receipt](build-receipt.txt)
- [Independent importer](independent-importer.md)
- [Independent source-scope audit](scope-audit.md)
- [Full audited prose](../../Mathematical-Physics/Alba-Nu-QSSEP-Finite-Joint-Haar-Cyclotomic-Phase-Selection-20261226/README.md)
- [Primary source](https://arxiv.org/abs/2507.11674v2)

Both exact modules and standalone Check compiled from fresh pinned Lean 4.30.0-rc1 dependencies, with 75 standard axiom reports. No added axioms or proof placeholders. The build validates dependency pins; set ALBA_JOINT_DEPS and LEAN_BIN to the exact built dependencies and matching Lean executable specified in build.sh, then run bash build.sh. A clean public dependency bootstrap is not claimed. No experimental or priority assertion.
