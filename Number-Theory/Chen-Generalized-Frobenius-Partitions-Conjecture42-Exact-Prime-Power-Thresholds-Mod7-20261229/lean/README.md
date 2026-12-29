# Lean-checked structural threshold and certified seed arithmetic

**Actual kernel verification, not end-to-end formalization of Chen's Conjecture 4.2.** The source and independent importer each compile under Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. A fresh independent replay returned 25 + 25 standard-or-fewer axiom reports, no warnings, admissions or new axioms.

- Doubled-charge discriminant transfer and exact finite projected-product identity for arbitrary finite supports; weighted variance; mod-seven nonresidue-square obstruction and finite projected coefficient vanishing under the source support premise.
- Euler generalized pentagonal coefficient recurrences through 94, verified using exact tables, recurrence uniqueness by strong induction, and the coefficient bridge. All four nonzero extraction seed values are checked.
- All positive odd/even Laurent extraction powers are nonzero **conditional on** the source extraction identity U³=U.

The full 51,747-coefficient Sturm certificate, eta/Hecke/Serre identities, formal infinite-series projection and original combinatorial generating function remain independently audited prose and exact executable certificates, not Lean. The result does not claim full theorem formalization or independent external peer review.

Build: install the specified Lean toolchain and prepare Mathlib and its pinned dependencies with compiled libraries in one directory. Run `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. The script checks all dependency commits and compiles Full.lean and the standalone Check.lean into a fresh temporary object directory. Replay receipt below is from this pinned local environment; no CI or clean public-repo dependency-fetch claim.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Axiom replay](verification.txt).

Full source SHA-256 `14b7afc8bc8cc43ab743d1fbdaac1574dfeb699e1b40b04e1194b96fab49dbf4`.
