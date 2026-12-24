# Counterexamples to both Sachs–Stiebitz 1982 conjectures on simple eigenvalues

**Status:** internally independently audited full negative answers to both original conjectures, with a general lifting theorem. Priority remains provisional; no external peer review or Lean verification is claimed.

Sachs and Stiebitz (1982), pp. 84 and 90, conjectured two related thresholds for attaining the largest possible number of simple adjacency eigenvalues in vertex-transitive graphs. A weighted 16-vertex Cayley graph with maximum multiplicity seven and distinct Walsh spectrum violates the proposed threshold of eight. A connected simple 112-vertex Cayley graph obtained by an exact lifting construction has sixteen simple eigenvalues, violating the original simple-graph necessity threshold. The lift yields infinitely many exceptions and a precise reduction to bounded Walsh weights, while proving the original sufficiency direction. It does not determine the optimal minimum multiplicity or order.

- [Manuscript (PDF)](paper.pdf) · [Exact LaTeX source](paper.tex)
- [Independent cold audit 1](AUDIT-1.md) · [Independent cold audit 2](AUDIT-2.md)
- [Prior-art gate and explicit source scope](PRIOR-ART.md)

The original quotient direction is credited to Sachs–Stiebitz Theorem 20. The exact computation and independently reconstructed spectral proof are recorded in the manuscript and audits. Run `sha256sum -c SHA256SUMS` for packet integrity.
