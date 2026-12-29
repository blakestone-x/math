# Exact lattice extremes in microclustering Ewens–Pitman partitions

[Five-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md).

For fixed discount 0≤α<1 and strength θ_n=λ_n n with λ_n→λ>0, the largest Ewens–Pitman block grows logarithmically. Its exact centering has a negative (1+α)log log n correction, explicit constant, and bounded lattice fluctuations. Along subsequences of the fractional centering phase, the entire extreme process converges to independent Poisson lattice counts with geometric intensities, and all fixed finite vectors of ordered largest blocks converge in distribution and moments. No deterministic normalization produces a nondegenerate Gaussian limit.

This answers the growth and Gaussian-fluctuation question explicitly raised in [Bercu–Favaro–Laulin arXiv:2612.29671v1](https://arxiv.org/abs/2612.29671), §5 for microclustering. Beraha–Favaro established the vanishing largest relative block size and fixed-size counts; classical Ewens–Pitman sampling, factorial moments and Poisson methods are prior. The new scope is exact proportional-strength lattice extremes and ranked moments. No fixed-strength, growing-discount or pathwise claim. Two independent cold mathematical audits and exact finite identity checks, priority provisional.

[Lean-checked finite factorial-moment identity and logarithmic centering](lean/README.md): 13 actual declarations with separate importer, explicitly conditional on classical residual EPPF normalization; asymptotic process and moments still prose.
