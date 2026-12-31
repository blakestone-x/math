# Refined real cyclic A=1 quartic Mahler estimate (Lean)

This module formalizes the entire sharp conjugate-product estimate underlying the missing real-cyclic quartic exponent interval up to 1/3. It uses actual Mathlib real square roots and arbitrary integer coefficient tuples.

Let T>0, B≥1 and B²/T≤1/65536. Set ρ=√(T²+BT), σ=√(T²−BT), U=(ρ+σ)/2, V=(ρ−σ)/2. The theorem `literal_conjugate_forms` verifies that the four functions a1,a2,a3,a4 are precisely the four source conjugate expressions for the integer coefficient tuple x=(x1,x2,x3,x4), scaled by 4. Define M=∏ᵢmax(1,|aᵢ|/4) and the source coefficient condition (x3,x4)≠(0,0).

The actual final theorem `real_cyclic_A1_two_sided` proves:

- every tuple satisfying that coefficient condition has M≥TB²/512;
- a tuple satisfying the same condition has M≤72TB², explicitly x=(4⌊T⌋,4,4,4).

The lower bound is not a restatement or assumption of the desired estimate. The proof establishes rotation of the literal four forms and invariance of the product, the exact orthogonality norm identity, a maximal conjugate of magnitude at least T, and upper bounds for the other three magnitudes when M<TB². It then forces 2x2=x3+x4 using the integral slope gap, proves E=x3−x4=0 via the exact identity for the middle-conjugate gap times T+U, and derives the two separated small-conjugate magnitudes and the remaining large-conjugate magnitude. All constants are checked. The square-root identities and inequalities for U,V are proved from T,B, not assumed by the final theorem.

This is the exact analytic-algebraic estimate for the conjugate expressions. The number field integral-basis and primitive-element correspondence, choice of squarefree parameters, discriminants, and asymptotic spectrum conclusion remain the paper's mathematical prose. The Lean module does not instantiate general number fields or claim the entire source classification theorem is formalized.

## Replay

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. With a built checkout including Mathlib.Tactic, set MATHLIB_ROOT and LEAN_BIN and run `bash build.sh`. Compilation can take a few minutes because the E≠0 forcing proof has a larger elaboration heartbeat limit. The script verifies immutable source hashes, compiles the named module in a temporary directory, independently imports it, compares the 31 axiom reports and rejects warnings/errors or nonstandard axioms. No sorry or native_decide.
