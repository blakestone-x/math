# Verification

Full.lean 17386 bytes SHA-256 582f607a4ab5693bc0f8460d8080ca94419caaa8d5769a9bb8bfd8fe8800ba20. Check.lean 1700 bytes SHA-256 bb475316a9b0058135db1d904cdc4234bece59be07c77e1f03876fe9c28e25a1.

Lean 4.30.0-rc1 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Full compiled cleanly, exit 0, all 38 standard-or-fewer axiom reports (20 all three, 16 propext+Quot.sound, one propext only, one none). No warnings, errors, admissions, new axioms or native_decide. Standalone importer and pinned fresh-build validator provided.

Scope: generic full finite-difference recurrence/divisibility theorem, factorial gap, Newton integral coefficient/residue construction conditional on exact unit/difference premises, F5 derivative polynomial cycle, two-root factorization and residue nonvanishing. Source-specific Hurwitz/asymptotic/cumulant/localization identifications remain prose; no full valuation theorem claimed as Lean-verified.

Root independently reconstructed the frozen exact source in a fresh directory and ran the pinned portable wrapper: EXIT 0, 38 source and 38 importer reports matched. Log omits only the temporary build directory. This is local reproducibility, not public CI.
