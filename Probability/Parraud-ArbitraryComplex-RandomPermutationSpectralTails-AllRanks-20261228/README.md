# Random permutation polynomial tails: signed and complex coefficients, all ranks

This is an internally audited candidate complete answer to the coefficient-extension question posed by Félix Parraud in [arXiv:2612.40313v1, lines 106–114](https://arxiv.org/html/2612.40313v1). It generalizes the tail hierarchy from nonnegative coefficients to **arbitrary complex scalar or fixed-matrix coefficients**, every rank m≥1, and obtains the projected spectral exclusion and matching local lower windows for selfadjoint polynomials. No positivity or commutativity assumption.

For the model norm thresholds R_m(P), whenever R_m(P)<x<R_{m+1}(P), the probability of norm ≥x is bounded above and below by positive constants times N^(−m). The proof uses a polynomial spectral filter with a common adjacency gap to remove the isolated trivial representation in low-rank models. At rank ≥d the trivial representation is itself already included in the allowed finite models. Finite connected tangle embeddings give the lower bounds. The matrix extension uses entrywise powers, and the singular-value windows follow from P*P. This leaves the large-deviation principle for probability of a small norm neighborhood, including boundary thresholds, unresolved.

[Full mathematical proof](Proof.md) · [Cold audit 1](Audit-1.md) · [Cold audit 2](Audit-2.md) · [Director audit](Audit-Director.md). Parraud's Theorem 1.1 and embedding idea, classical expansion/second moment and power-entry method are credited; direct source and current literature/own-repository gates found no exact result. External priority remains provisional. No external peer review or Lean proof.

## Standalone manuscript

[Seven-page PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Integrity](SHA256SUMS). Two clean compile passes, no final warnings; all pages visually inspected. The manuscript additionally proves exact norm-neighborhood exponent N^(−m) at a strict staircase jump R_(m+1)>R_m by the tail sandwich and higher-tail subtraction; still no complete LDP at arbitrary x. AI assistance disclosed.
