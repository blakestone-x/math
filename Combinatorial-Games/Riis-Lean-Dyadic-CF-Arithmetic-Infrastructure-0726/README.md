# Exact integer dyadic and continued-fraction residue certificates

**Scope:** standalone arithmetic certificate infrastructure for the one-sixteenth independent-pattern race problem. These sources are not an unconditional formalization of Riis Question 2 and do not yet prove that the checked dyadic values bound real logarithms. The quantitative real-log correspondence, the remaining practical gates, the 85-bit residual search, and the remaining root-window and large-tail dependencies are still separate formalization obligations. Internal mathematical proof and Python checks do not upgrade this scope.

## Actual checked Lean statements

- `RiisDyadicNumeric.logBeta_exact` and `logTwo_exact` prove equality of two explicit outward-rounded integer series recurrences to their literal 768-bit endpoint pairs, axiom-free. These are arithmetic equalities, not yet actual real-log enclosures.
- `RiisDyadicNumeric.cfHom0_exact` through `cfHom4_exact` are the five exact integer homogeneous continued-fraction approximation certificates for the practical cutoffs; each uses only `propext`. The statements check integer rational endpoint approximation, gcd, and thresholds.
- `RiisDyadicNumeric.row_coverage` proves ordinary exact coverage from a natural-number bitmask equality plus checked tag bounds, using `[propext, Quot.sound]`.
- `RiisCFResidueT28.certificate` is the 897-type one-coefficient CF residue certificate at B=20879 and exponent 45.
- `RiisCFResidueT57Grouped.certificate` is the 4,053-type two-coefficient CF residue certificate at B=20879 and exponent 72. Eleven independently checked groups and the final cross-group mask/adjacency assembly compile under Lean 4.19. Both final structures have only `[propext, Quot.sound]`.

The `CFResidueCertificate` proposition explicitly includes exact integer approximation, spacing, validity of every row, ranges away from zero, required adjacent gaps, and exact catalog bitmask coverage. The group boundary is checked against the first row of the next group. The ordinary kernel checks every proof. No `sorry`, `admit`, `native_decide`, or custom axiom is used in the accepted source files.

## Reproduce

Use official Lean 4.19.0; exact local executable version is in `toolchain-verification.txt`. This packet imports only `Std` and its own modules, no Mathlib or external source dependency. Run `bash build.sh` in a clean writable copy with `lean` on PATH. Each file is built with `-j1` and exact SHA256 checks in topological order. Actual author machine output is preserved in the three Lean logs. A fresh independent clean-checkout run of this packet has not yet been performed.

The accompanying Python files are **untrusted data proposers** and independent arithmetic experiments; Lean does not rely on their correctness. The new one-pass integer series algorithm reproduced all five practical stage values in the separate proposer log. The two huge initial CF catalogs (42,507 and 66,130 mixed periods) and the three direct inhomogeneous residue stages are not claimed checked in Lean here. No external peer review is asserted.

Additional actual generic Std-kernel proofs: `RiisDirectCrossGap.crossFuel_sound` and `directShiftCheck_sound` verify the complete linear merge-based residue cross-pair checker, including equal-head handling and both next-head distances, with standard axioms. `RiisDyadicNumeric.fast_period_coverage` verifies compact coverage of the exact mixed-period catalog from monotone per-one-count endpoint bounds and natural-number bitsets. The generic checkers have compiled; the actual larger input datasets and direct stage evaluations remain pending. See `riis-direct-fastmask-0725.log`.

`RiisDyadicNumeric.CFResidueCertificate.toWitness` additionally recasts a checked complete catalog mask certificate into a direct existential witness for each exact catalog type (`[propext, Quot.sound]`, local compiler PASS). This abstract coverage interface allows future larger independently checked endpoint bitmask certificates without changing the mathematical statement. No larger input certificate is claimed.

## Download and build

[Complete Lean source, build script, proposers and compilation transcripts](lean-source-and-receipts.zip). Extract this archive into a fresh directory, then run its build.sh as above. The selected core modules below are provided separately for browsing; the archive includes every data dependency and all 19 source modules. [Independent scope audit](AUDIT.md) and [source hashes](SOURCE-SHA256SUMS).
