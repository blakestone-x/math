# Sharp logarithmic mesh-ratio behavior of a single random matrix scramble

For every digital (t,d)-sequence in a prime-power base, one infinite triangular random matrix scramble destroys quasi-uniformity almost surely simultaneously for every digital shift (including a shift chosen from the matrices). The actual matrix-scrambled mesh ratio is Ω in probability at logarithmic order without a coincidence hypothesis; almost surely it is ≥c log N/loglog N eventually and ≥c(log N)^(1+1/d) infinitely often. Combined with Suzuki's established upper bounds under the binary uniform-coincidence hypotheses, this yields sharp order in probability and exact a.s. limsup exponent in that scope. No arbitrary-prime matching upper or eventual exact logarithmic order claim.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

**Status:** three independent hard mathematical audits of both strongest proofs; novelty provisional, not externally peer reviewed.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/FinitePrefix/README.md). Actual finite-field prefix independence, one/pair evaluation fibers, normalized second moment and affine rank-bad count. 17 declarations; no full random all-shifts asymptotic formalization.
