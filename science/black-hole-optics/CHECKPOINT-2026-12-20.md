# Black hole optics · 20 December 2026

[Paper](v1/What-light-cannot-tell-us.pdf) · [Rebuild instructions](v1/source/README.md) · [Bibliography and checks](v1/source/notes.tex)

## Claims under review

In four-dimensional general relativity, take any positive total mass and any finite area factor greater than one. Theorem 1.1 proposes two static spherical exteriors with equal mass and equal positive surface gravity, identical free electromagnetic response at all sources and receivers outside the shell, and an area ratio at least that factor. The first version places prescribed stress inside the photon sphere. The second uses the same neutral collisionless particle equations, with a measure in momentum space. The two versions impose different restrictions.

The construction holds the optical geometry fixed. Changing the radial scale accumulates a difference in the logarithm of the area while the local stress inequalities stay strict on the changed region. The kinetic version supplements circular particles with a population that has radial pressure and solves for a consistent metric by contraction.

The inverse result in Sections 5–6 uses the coefficient of the first relative low-frequency correction to recognize the mass. A logarithm in the far-field response separates two real analytic functions coming from the horizon. Half-line spectral uniqueness then recovers the potential. Exact measurements on two sequences of frequencies tending to zero determine the exterior metric in the stated class with an exact Schwarzschild end. Reconstruction with noise is open.

## Reproduced checks

The source archive was extracted to a clean folder. All three Python programs passed and reproduced their saved outputs. Two pdfLaTeX passes regenerated matching text on all 40 pages.

| Test | Evidence | Scope |
| --- | --- | --- |
| [Shell](v1/source/example-output.txt) | Computed area ratio 999999.9999990972 | Exact value follows by convolution. |
| [Collisionless matter](v1/source/kinetic-output.txt) | Angular residual fell from 5.19 × 10⁻⁵ to 7.68 × 10⁻⁹ | Short shells only. The large separation uses Appendix B. |
| [Scattering](v1/source/wave-output.txt) | Three unit-mass scalar slope estimates lie between 6.28340 and 6.28343 at frequency 10⁻⁶ | Independent integration on known backgrounds. Naive plane-wave matching was sensitive to the far cutoff for the dipole. The revised check includes the centrifugal tail. |

## Prior work and outstanding tests

[Jacobson and Kang](https://arxiv.org/abs/gr-qc/9307002) established temperature invariance. [Toshmatov et al.](https://arxiv.org/abs/1705.03654) studied conformally related geometries with coincident electromagnetic potentials. [Das, Gibbons and Mathur](https://arxiv.org/abs/hep-th/9609052) gave the low-energy scalar area law. The proposed contributions concern the allowed matter constructions and the inverse data requirements. Priority has not been established.

The original finite-sample argument gives only a local interval of indistinguishable areas. The separate uniform approximation argument allows arbitrary contrast, with surface gravity tending to zero along the examples. Can exact matching at arbitrarily many preselected positive frequencies and arbitrarily large contrast be achieved simultaneously? Other targets include a smooth particle distribution, a rotating horizon, and removal of the exact far-region assumption. Independent specialist review of the transport measure, asymptotic expansions and analytic uniqueness argument remains outstanding.

## Original release checksums

SHA-256 of the committed files

```text
26fad504b1c799a98a4c8e612ac91850b0e5ae5699c874d08f3171c13bc25593  v1/What-light-cannot-tell-us.pdf
09e69a9c3519753abfd9cfe4bcde3c0e07dd2bb694f5f5dee3c4d0721a507403  v1/Black-hole-proof-and-checks.zip
```
