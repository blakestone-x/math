# Deterministic fullerene rank limits and exact cylindrical rank defects

The previously verified planar rank theorem covers sequences whose balanced-cycle length diverges. The present same-source companion covers the exceptional bounded-circumference nanotubes and thereby classifies arbitrary deterministic rank limits.

If $\tau=gv$, with $v$ primitive, the exact cylinder rank density in any field is

$$
\rho_\tau=\frac r6-\frac1{6g}\sum_{i=1}^r\deg\gcd(d_i,u^g-1),
$$

where $r$ is the generic planar Laurent rank and $d_i$ are the nonzero Laurent Smith factors over $K(t)[u^{\pm1}]$. This includes positive characteristic dividing $g$, without discarding multiple roots. Only finitely many primitive circumference directions can give a rank deficit, bounded by a constant times $1/g$. For fixed chirality, finite capped nanotube ranks equal $3N\rho_\tau+O(1)$ uniformly over fields and coefficients of fixed dimensions and word-length support. Consequently the full possible limiting rank set is countable and closed with the plane rank as its maximum and only possible accumulation point.

An explicit example: $1-(LR)^5$ has normalized rank limit $2/3$ in the source's infinite family of $(5,0)$ capped nanotubes, versus $1$ along planar-limit sequences, in every field.

[Manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Author checker](checker.py) · [Independent checker](independent-checker.js).

Sources: [Buchstaber arXiv:2612.47007v1](https://arxiv.org/abs/2612.47007v1), [Liu–Xiang–Zou arXiv:2612.14591v1](https://arxiv.org/abs/2612.14591v1) and [earlier same-source planar rank theorem](../README.md). The prior geometry and classical algebra are credited. This classifies rank limits, not all possible capped geometries, spectra, determinants, or fixed-size optimizers. Two independent internal analytic audits passed, with two separately authored exact algebra diagnostics. No external review or exhaustive priority claim.
