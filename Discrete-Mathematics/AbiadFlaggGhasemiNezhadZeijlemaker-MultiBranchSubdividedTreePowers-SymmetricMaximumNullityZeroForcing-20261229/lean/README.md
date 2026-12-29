# Lean verification: Jacobi bidiagonal factor chains and exact support

Eleven declarations compiled and independently imported with pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 22 axiom reports standard only. No admissions or added axioms.

The actual finite matrix statements prove lower-band positivity for arbitrary chains of positive rectangular bidiagonal factors, exact Gram support and positive semidefinite quadratic identity, full column rank, exact Gram nullity, and one-step shift/intertwining polynomial deflation. The PSD statement concerns the local Gram, not the global tree matrix.

Jacobi inverse-spectrum and Cholesky construction, branch-diagonal polynomial perturbation, global support and postorder graph forcing remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled packages at the exact pins.
