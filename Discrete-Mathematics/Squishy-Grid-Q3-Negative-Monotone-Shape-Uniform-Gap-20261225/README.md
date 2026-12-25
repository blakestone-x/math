# Squishy Grid Q3: uniform distortion gap for monotone stochastic embeddings

**Status:** Candidate result: independent internal mathematical audits passed. External peer review and research priority unconfirmed.

Candidate negative answer to the explicit SoCG 2026 monotone Q3, with distribution-independent positive distortion gap at least 1/38400. Restricted to iid monotone paths, not unrestricted FPP or Q2. Actual Lean checks finite disjoint paths, Bernoulli differences, moments and finite expected saving, not all asymptotic shape theory. Seppäläinen stationary LPP and earlier deterministic results credited.

The two audits cover the mathematical v2 source; v3 adds classical stationary geometric LPP attribution only, not a mathematical change. The Lean 4 source independently compiles against official Lean 4.19.0 and pinned Mathlib; exact scope and standard axioms in its receipt. It does not formalize the entire shape theorem.

[Paper PDF](paper.pdf) · [LaTeX](paper.tex) · [Audit 1](AUDIT-1.md) · [Audit 2](AUDIT-2.md) · [Lean finite component](SquishyGridFinite.lean) · [Lean receipt](LEAN-RECEIPT.md)

## Reproduction

Compile the paper using pdflatex twice (paper-layout.tex is a layout-only copy); verify SHA256SUMS. For Lean, use official Lean 4.19.0 and Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b; in that Mathlib project run lake env lean on the exact source. This is internal verification, not human peer review.
