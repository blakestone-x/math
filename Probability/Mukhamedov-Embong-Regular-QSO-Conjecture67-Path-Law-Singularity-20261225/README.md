# Mukhamedov–Embong Conjecture 6.7: regular quadratic stochastic operators can have singular path laws

**Status:** Candidate result; independent internal mathematical reviews passed. External peer review and priority unconfirmed.

Candidate counterexamples to the stated conjecture, including strictly positive two-state regular example with common interior attractor, complete positive two-state classification, and b-bistochastic counterexample family. Deterministic regularity, phase asymptotics and rare-coordinate dynamics have actual Lean formal components; stochastic KL martingale and infinite path-law arguments are not formalized.

[PDF](paper.pdf) · [LaTeX source](paper.tex) · [Audit 1](AUDIT-1.md) · [Audit 2](AUDIT-2.md) · [Lean deterministic component](QSOPhase.lean) · [Lean receipt](LEAN-RECEIPT.md)

Reproduce: compile paper-layout.tex twice using pdflatex (typesetting-only fixes and b-bistochastic title clarification; exact audited source retained). Verify SHA256SUMS. Lean source requires Lean 4.19.0 with the pinned Mathlib commit and cached dependencies described in the receipt. Path-law equivalence and singularity are mathematical proofs, not machine-formalized.
