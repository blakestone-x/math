# General hazard convergence and necessary metric scales for discrete aggregation trees

**Status:** Three theorems passed independent internal mathematical cold audit; proof is not formally Lean-verified or externally peer-reviewed. Priority remains provisional.

This extends the [monotone compactness theorem](https://github.com/blakestone-x/math/tree/934084bb8e376fbbfe6c435e15ee9891565e20b9/Probability/Donderwinkel-van-Haastert-Monotone-Poisson-Compactness-0705) and the [integrated Bernoulli GHP theorem](https://github.com/blakestone-x/math/tree/713acb632b3538050ff4cfd1158eceaeb36e864d/Probability/Donderwinkel-van-Haastert-General-Poisson-GHP-Scaling-0712).

- Local cumulative-hazard convergence and a global lower probability envelope suffice for rooted measured convergence, including the original polynomial and logarithmic models of [Donderwinkel–van Haastert](https://arxiv.org/abs/2609.13066v1). Their two cases are credited, not claimed as new.
- For arbitrary independent predecessor-or-uniform-parent probabilities, two independent late-half vertices are separated by at least a constant times log n with high probability, uniformly over the cut probability array.
- Compact GH tightness therefore requires r_n/log n → ∞. Convergence specifically to the infinite-length compact Poisson aggregation tree also requires n/r_n → ∞. Both mesh conditions in the sufficient theorem are necessary for that limit; the hazard and envelope assumptions are not asserted necessary.

[Paper (PDF)](paper.pdf) · [Exact theorem statements and proof (TeX)](paper.tex) · [Cold audit](AUDIT.md) · [Prior-art gate](PRIOR-ART.md) · [Checksums](SHA256SUMS)

To reproduce the manuscript: run `pdflatex paper.tex` twice with a standard TeX Live installation. The exact reviewed source is unmodified. The Occupancy reference in the manuscript corresponds to the immutable 0712 link above.
