# Simultaneously critical limited-service polling: positive switch times

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

For arbitrary fixed number of queues with positive mean switch cycle, independent Poisson arrivals and strictly positive finite-second-moment service laws (finite second moment switch times), equal-ratio stationary heavy-traffic limit is an explicit orthant SRBM, with convergence of first moments and explicit weighted stationary mean. Jointly complements the zero-switch paper for the stated two-queue Poisson case of Boon–Winands Problem 2. General renewal-input extension remains open. Related prior 2023 Kapodistria–Saxena–Boxma–Kella DOI10.1017/jpr.2022.108 fluid polling SRBM/stationary interchange has different service rule (empty queue timer, zero switching), and prior single-critical/GPS methods are credited.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry/line-breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
