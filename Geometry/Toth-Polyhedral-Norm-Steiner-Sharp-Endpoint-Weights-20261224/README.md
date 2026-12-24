# Sharp Steiner-spanner weights for all centrally symmetric polyhedral norms

**Status:** candidate research, two independent internal mathematical audits passed. Not peer-reviewed or Lean-formalized; research priority provisional.

Candidate sharp finite-size cube weight order Θ(min(n, ε^{-(d−1)/d}n^{(d−1)/d})), exact stretch-one Θ(n), worst and random average, all fixed d. Includes ℓ1 and ℓ∞. Prior planar B-Manhattan exact networks Catusse et al credited; arbitrary segment directions, no graph-worst claim.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)
- [Prior-attribution delta audit](DELTA-AUDIT.md), unchanged mathematical proof.

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.
