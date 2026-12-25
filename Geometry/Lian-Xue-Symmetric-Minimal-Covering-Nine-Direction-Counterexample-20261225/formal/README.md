# Lean 4.30: full ordinary-minimal symmetric covering counterexample

**Machine-checked theorem: the complete ordinary-minimality counterexample, with independently replayed exact new modules.** The original 13 modules and standalone import independently rebuilt from immutable GitHub commit 64eff7f09a4f4bef5d237d33f9b751fe60d27c35. The four additional exact modules and final importer independently compiled using those independently rebuilt predecessor proof objects. Independent full public rebuild of all 17 modules from immutable GitHub commit e6d19d5704b14db62050fe9b0d2d8affc5bcb0d6 passed, with fresh proof objects and the nine pinned compiled dependency revisions; no fresh dependency installation claim.

The theorem `LX9.symmetric_minimal_no_Kuhn_counterexample` states that there exists a compact convex origin-symmetric set P of real triples, with nonempty interior, which covers all of ℝ³ by integer translates, is inclusion-minimal among **all closed convex covering subsets** (not just symmetric ones), and fails simultaneous containment of all six translated Kuhn simplices for every integer determinant ±1 basis.

This establishes the geometric counterexamples for Lian–Xue original v1 Conjectures 1.4, 6.1 and 6.3. Their revised v3 Problem 1.4 remains a broader classification problem. Exact short-direction count for the extracted P and equality of halfspace body with the original convex hull are not asserted formally.

The real covering is proved for the explicit predecessor K by a closed-unit-cube Farkas certificate (79 leaves, 78 splits, 3,476 exact implications); Zorn, exposed point and paired-cap trimming prove existence of the ordinary-minimal symmetric P within K, inheriting the no-Kuhn property.

- [Full minimality theorem](LX9OrdinaryMinimality.lean)
- [Original explicit K theorem](LX9Counterexample.lean)
- [Independent full 17-module public rebuild](full-public-source-replay.md)
- [Four-module author manifest](minimality-author-manifest.md)
- [Independent four-module exact replay](minimality-independent-replay.md)
- [Earlier 13-module public source replay](public-source-replay.md)
- [Original author manifest](author-manifest.md)
- [Full 17-module build script](build.sh) and [standalone importer](Check.lean)
- [Exact source checksums](SHA256SUMS)

With exact dependency revisions and compiled Mathlib cache, run:

    LX9_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh

All 108 public replay axiom reports use standard `propext`, `Classical.choice`, `Quot.sound` only; no sorry, admit, native_decide or extra axioms. No external peer review or settled historical priority claimed.
