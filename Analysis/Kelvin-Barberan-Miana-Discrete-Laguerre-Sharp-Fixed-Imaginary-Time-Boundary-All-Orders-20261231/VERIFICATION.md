# Verification

## Mathematical review

Two independent nonauthor analytical reconstructions completed December 31, 2026. Both passed the full fixed-imaginary-time theorem, all d>0 and all p∈[1,∞], including the c0 and unbounded boundary conclusions.

- **Root independent review:** reconstructed the weighted Laguerre kernel, exact denominator-square identity, Fourier derivative bounds and optimized bandwidth, weighted interpolation, localized oscillatory estimate, polynomial-weight cutoff and weighted delta cancellation, finite-support duality and compact-time uniformity. Full PASS.
- **Independent additional reviewer:** independently reconstructed the normalized Gamma spectral transform, endpoint Cauchy–Schwarz estimate, compact arc phase derivative and curvature localization, repeated integration by parts and nonzero Fourier mass, cutoff transfer by weighted Young, normalized delta test, endpoint duality and c0. Full PASS.

The proof is analytical. No numerical grid, external execution, formal proof kernel, publication acceptance or external referee report is claimed.

## Source/overlap and prior credit

Exact source: [arXiv:2612.48219v1](https://arxiv.org/html/2612.48219v1), Proposition 3.2(ii), Lemma 3.4, Theorem 3.7, Proposition 3.8 and Remark 3.9. The source's Fourier proof is the antecedent to the upper method.

Immutable canonical overlap check: main commit d0f5ff4925312d43eafed1ad309c45616a6a70d3, [Fathom Gaussian Weyl paper](https://github.com/blakestone-x/math/tree/d0f5ff4925312d43eafed1ad309c45616a6a70d3/Analysis/BarberanMiana-DiscreteLaguerre-SharpComplexTimeWeylBounds-20261231), directly reviewed README and TeX. Its sharp endpoint global ray supremum is distinct from the present fixed-time local estimate, which has a smaller exponent than the previous general bound for d≥1 and applies to every d>0.

Older primary sources: Kostenko (2021) generalized kernel and spectral transform; Kostenko–Teschl (2016) and Koornwinder–Kostenko–Teschl (2018) dispersive estimates, a different operator norm; Szehr–Zarouf arXiv:1701.02358 fixed Blaschke-power Fourier coefficient rates; Borichev–Fouchet–Zarouf arXiv:2107.00405 stationary phase; Lebedev arXiv:1112.5677 quantitative Beurling–Helson estimates. Ordinary boundary unboundedness is credited as a direct classical transfer, not new by itself.

Focused recent (rolling 90-day) and earlier searches located no exact competing local damped all-order same-space result; priority remains provisional. No claim of resolving Remark 3.9 a second time.
