# Sharp compact inverse rates for grouped Gaussian mixtures

Identification is only the first step. This theorem quantifies the best possible recovery of arbitrary compactly supported latent Gaussian mixtures at every identifiable group size under affine mean and covariance restrictions.

Let `L = log(1/δ)`, where δ is total variation or Hellinger error in the grouped observation laws.

| Latent parameters | Every fixed finite Wasserstein order | Sub-Gaussian Orlicz–Wasserstein |
|---|---:|---:|
| Means can vary | log L / L | sqrt(log L / L) |
| Covariance only | 1 / L | 1 / sqrt(L) |

These are sharp on parameter neighborhoods, even for smooth alternatives. The corresponding minimax estimation rates replace L by log N for N independent groups. Separated polynomial features have error exp(-c L/log L) or exp(-c L), respectively, so the covariance-only model permits polynomial-rate local recovery.

The proof extracts weighted-degree mixed latent moments from one bounded open observation box via the affine identifiability criterion. Positive polynomial transport kernels and remote moment-matching alternatives give upper and lower bounds.

The known-common-covariance Orlicz and local-feature results of Nguyen–Le–Bariletto–Ho (arXiv:2612.13478v1, December 8) are credited. The extension allows affine covariance variation across the latent distribution.

[Manuscript PDF](manuscript.pdf) · [TeX source](manuscript.tex)
