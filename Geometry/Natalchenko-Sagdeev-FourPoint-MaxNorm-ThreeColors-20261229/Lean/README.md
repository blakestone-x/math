# Four-point max-norm Ramsey theorem: exact formal reduction and row construction

**Kernel-checked scope:** literal max norm and all six distances, the coordinate-squeeze and degenerate metric shape reduction preventing every realization by one three-coloring conditional on the reflection-polychromatic real four-point hypothesis. Equal-offset AP branch unconditional via real floor-mod-3. Exact cyclic shape and parallelogram symmetry reflection lift. `FourPoint.actual_large_odd_row_coloring` for every odd e≥19, d≥5 and arbitrary twist τ: explicit periodic row palette, all neighbor quartets cover every color and final shifted seam. Nondegenerate triangle source theorem, real subgroup lift, other source row cases and 1,650,177 C++ exhaustive cases remain prose/computer verification, not covered by this formal base.

**Reproduction:** Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and nine dependency pins in `build.sh`. Supply built libs `CLONECHAIN_DEPS=/path/to/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`. Nine exact modules fresh isolated objects plus separate importer, independently replayed with matching source hashes: 37 theorem declarations /74 standard-only axiom reports (46 standard triple, 16 propext & Quot.sound, 12 propext only). Exit zero, no warnings/errors/admissions/new axioms. This is pinned independent local replay, not clean installation via GitHub Actions.

[Degenerate metric reduction](CompleteReduction.lean) · [Balanced odd rows](BalancedRows.lean) · [Verification summary](verification.txt).


## Additional actual row cases

`FourPoint.all_source_row_cases (e d τ : ℕ) (hd : 2 ≤ d) (h : e % 2 = 0 ∨ e % 3 = 0 ∨ 19 ≤ e ∧ 5 ≤ d) : ∃ row, FourPoint.RowCoverage e d τ row` folds explicit even palette, short divisible-by-three phase and large odd row constructions into one theorem. Every neighbor-row adjacent-pair quartet covers all three colors, final shifted seam covered, and column period e. Cumulative 12 modules / 49 theorems / 98 standard-or-fewer axiom reports and separate CheckRows importer replayed independently, no warnings/errors/admissions. Use `build-rows.sh` with the same pins and environment as base. The actual cyclic group coset-coordinate representation, generating-step schemes, real subgroup lift and exhaustive C++ still outside formal scope.

[Unified row theorem](RowCases.lean) · [Fresh replay summary](rows-verification.txt).
