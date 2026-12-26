# Machine-checked actual 19-element Frobenius monoid counterexample

The actual finite witness answers existential Open Problem 3.10 in [Shahzamanian's source](https://arxiv.org/abs/2612.27017v1). It has a commutative group of four units, nilpotent nonunit ideal of degree four, central idempotents, a well-defined orbit quotient, nontrivial character with Iχ failing left closure, and an actual associative unital bilinear contracted complex algebra with a nondegenerate multiplication functional. Exact finite assertions use kernel-checked decide and the pairing is certified by an exact integer inverse. No unsupported hypotheses. The general all-noncyclic construction and quotient-preserving cyclic necessity are proved separately in prose; the numeric determinant is not the formal theorem.

- [Complete actual source counterexample](ShahFrobenius.lean)
- [Standalone importer](Check.lean)
- [Fresh build receipt](build-receipt.txt)
- [Independent imported verification](independent-importer.md)
- [Mathematical source-scope audit](scope-audit.md)
- [Full audited prose proof](../../Algebra/Shahzamanian-Frobenius-Monoids-Stabilizer-Ideal-Open-Problem3-10-20261226/README.md)

Actual fresh pinned Lean 4.30.0-rc1 build passed, 96 standard axiom reports and 2 axiom-free reports. No added axioms or proof placeholders. To reproduce set SHAH_FROBENIUS_DEPS and LEAN_BIN to the exact built dependencies and matching Lean executable specified in [build.sh](build.sh), then run bash build.sh. The build checks all dependency pins and compiles into a fresh temporary directory; a clean public dependency bootstrap is not claimed. External expert review and priority remain provisional.
