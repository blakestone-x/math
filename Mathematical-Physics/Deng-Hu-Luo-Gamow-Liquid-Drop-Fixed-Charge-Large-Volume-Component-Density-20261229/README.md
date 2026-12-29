# Fixed-charge Gamow liquid drop: large-volume component density

**Status:** Complete proof of the scoped fixed-charge large-volume question; two independent internal mathematical audits. Not externally peer-reviewed or fully Lean-formalized. Novelty remains provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Internal audit](AUDIT.md)

This answers the explicit fixed-charge component-count question in Deng–Hu–Luo arXiv:2612.39197v1, §5.2. For every fixed Z>0 and attraction exponent 0<s<1, all minimizers in the source model satisfy N(V)/V→2/5 as volume V→∞. The proof gives N(V)=(2/5)V+O(V^(1−s/6)), uniform bounds on component mass and diameter, quantitative squared mass deviations from optimal volume 5/2, and typical (not uniform) convergence in shape to optimal balls and separation from other components. The source previously takes the weak-charge limit before large volume; the fixed-charge limit was explicitly left open.

The proof depends on the recent free generalized minimizer classifications of Chodosh–Gianocca and Luo–Shi (not reproved here). Source regularity, existence and cutting antecedents are credited. No claim of sharp error exponent, arbitrary s, experimental droplets, or real-world physical validation.

Direct source and live WRS plus rolling 90-day, 24-month/historical equivalent-term and internal repository checks on December 29, 2026 found no exact prior fixed-charge answer. No absolute priority claim.

Compile twice with pdfLaTeX. Source SHA-256 8a3bec1836d361c546244d472004224ed23806ff79fb512eedfc9f79b64cad17; PDF SHA-256 d39da607092af1c663ca35a6eb029504296b3f63f6a377fc146ffd716d9aace1. Six pages visually inspected.

## Companion theorem

[Proof and audit](All-Excess-Energy-Phases/README.md). Companion all three fixed-charge excess-energy regimes, including explicit subcritical radial macro profile and critical logarithmic coefficient.
