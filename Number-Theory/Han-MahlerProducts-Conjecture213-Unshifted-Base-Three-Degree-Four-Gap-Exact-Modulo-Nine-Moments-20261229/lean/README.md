# Lean-verified first-lift residual determinant and valuation

11 actual Lean theorems, 22 standard-only axiom reports across fresh Full and standalone importer, no admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Actual arbitrary finite-block Schur determinant identities over commutative rings with invertible leading block, scaled residual, and corank-one/two modulo-27 consequences. Exact lower-row extraction over arbitrary commutative rings, normalized integer determinant/3^r (mod3) equals product of leading and residual block determinants over F3, for any finite block size r. If both factors nonzero, exact integer valuation r; full basis-change lemma for integral matrices P with det(P) prime to 3, and literal diagonal 2×2 residual with unit entries.

This is the exact algebraic lemma supporting Han Conjecture 2.13. Continued fraction gap and kernel basis, actual moment calculations, concrete all-word Cartier module certificate and full all-index Hankel result remain independently executable/prose, not an end-to-end Lean theorem.

Build with prepared pinned packages/compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script verifies all package pins and builds fresh module/importer. Local replay, not public CI.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full SHA256 `cdd4d381f4fe7499a7e66698f4fb353a2ed0e72669d08c65078f61cb8fd751e1`.
