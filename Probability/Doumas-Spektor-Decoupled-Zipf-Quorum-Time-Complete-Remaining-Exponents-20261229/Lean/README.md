# Lean verification of the deterministic atomic quorum limit

31 theorem declarations and 62 standard-axiom reports across actual fresh pinned proof and standalone importer, no admissions or new axioms. The theorem `summable_coupon_closed_limit` formalizes finite strict coupon crossing converging to infinite closed hitting for arbitrary positive summable weights and positive clock times, under the rational-time tail condition `usedTail/remainingTotal → 0`. It derives full mass/total tail splits, positivity, finite prefix bound, interpolation and tie handling. Stochastic proof of that tail condition (Borel–Cantelli), Zipf specialization, moments and Gaussian limits remain prose; not the entire fluctuation theorem formalized.

Run `CLONECHAIN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh` with pinned built/cached Mathlib. Dependency pins checked. [Build receipt](receipt.txt). Source SHA-256 b2efd50cd3bd68f1372a1f127de5cdc49a6b88c3a80de2edef3ae618fe238f41.
