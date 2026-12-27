# Exact independent spanning trees in two broad random-regular degree regimes

**Status:** Candidate theorem; two independent internal mathematical audits passed. External peer review and priority remain unconfirmed. No Lean verification claimed.

Exact every-root depth≤3 ISTs for d≥3n/4−1 or 20√(n log n)≤d≤n/100, with deterministic d=n−3 exception d−1. Combining distinct audited fixed-density companion covers all d≥20√(n log n), not full conjecture. Prior Draganić per-target Hall relay argument credited; regular switching estimates are the distinct contribution.

- [Manuscript](paper.pdf) · [Publication TeX](paper.tex) · [Exact audited Markdown](AUDITED-SOURCE.md) · [Typeset source](paper-layout.tex)
- [Audit 1](AUDIT-1.md) · [Audit 2](AUDIT-2.md) · [Typesetting/combined proof note](TYPESETTING-AUDIT.md) · [Checksums](SHA256SUMS)
- [Fixed-density companion](../Hollom-et-al-Conjecture52-Fixed-Density-Sandwich-Exact-IST-20261224/README.md).

## Exact exceptional rootwise counts for complements of two-regular graphs

[Pointwise classification](complement-two-regular-rootwise.md): for n≥8, G=K_n−H, H simple 2-regular, max rooted IST count is d−1 precisely at roots in C4 components, d elsewhere; five-cycle repair gives depth≤4. Known connectivity obstruction and prior d−1 lower credited. [Audit A](complement-two-regular-audit-a.md) · [Audit B](complement-two-regular-audit-b.md). Same program, not additional named resolution.

**Formal pointwise exact count:** [actual arbitrary-depth independent rooted parent trees, attaining families and upper bound in Lean](Formal-TwoRegularCount/README.md), 67 declarations independently replayed twice; theorem for n≥5. Stochastic deficit law remains prose.
