# Frozen (Δ+1)-colourings: sharp dependence on Δ

Every connected noncomplete graph with maximum degree Δ≥2 has a fraction of frozen proper (Δ+1)-colourings at most exp(−n log(Δ+1)/(64(Δ+1))). This matches the scale of the construction in [Bonamy–Bousquet–Perarnau (2018)](https://arxiv.org/pdf/1811.12650) and closes the stated logarithmic factor in the degree dependence, not the leading coefficient or mixing time. Bichromatic swap orbits and true-twin class ordering supply the proof. Existing polynomial bound and true-twin swap criterion credited. 

[Proof](paper.md) · [Independent audit A](audit-a.md) · [Independent audit B](audit-b.md). Both mathematical/source audits passed, priority provisional.

[Asymptotic coefficient strengthening](coefficient-half.md): uniformly as Δ→∞ the exponent coefficient is at least 1/2−o(1) on the n log(Δ+1)/(Δ+1) scale. The existing construction even gives asymptotic coefficient 2 (prior-derived from source Prop10), so the precise leading constant remains open. [Independent audit](half-audit-a.md) · [Complementary audit by base author](half-audit-b.md). Same program, no additional named result.
