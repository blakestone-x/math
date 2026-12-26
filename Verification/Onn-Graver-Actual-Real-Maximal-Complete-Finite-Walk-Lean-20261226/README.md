# Actual maximal Graver walks to an integer optimum in Lean

This package formalizes the integer matrix, objective, conformal kernel order, actual bounded auxiliary integer-density IP formulation, and maximal Graver steps of [Onn's open question](https://arxiv.org/abs/2410.00656). The complete finite theorem constructs a walk to an optimum in at most 2*n*k augmentation steps when the initial integer objective gap is below 2^k. The real-multiplier companion proves maximality even with respect to arbitrary real multipliers having integer feasible endpoints. The same-original-matrix minimal-witness characterization is included. The finite walk is constructed by noncomputable existence; algorithm implementation, oracle call complexity and binary encoding bounds remain in the audited prose proof.

- [Core](OnnGraver.lean)
- [Real multiplier maximality](OnnRealMax.lean)
- [Standalone importer](Check.lean)
- [Fresh build receipt](build-receipt.txt)
- [Independent importer](independent-importer.md)
- [Scope audit](scope-audit.md)
- [Original prose proof and same-matrix companion](../../Optimization/Onn-Graver-Walks-Binary-Input-Determinant-Free-IP-Oracle-20261226/README.md).

Both exact modules and the standalone Check compiled in fresh pinned Lean 4.30.0-rc1, 110 standard axiom reports across proof and importer (no added axioms or proof placeholders). To reproduce, set ONN_GRAVER_DEPS to the built pinned dependencies listed by [build.sh](build.sh) and LEAN_BIN to the matching Lean binary, then run bash build.sh. The script checks exact git pins and rebuilds into a temporary object directory. A clean public dependency bootstrap is not claimed.
