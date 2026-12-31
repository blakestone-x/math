# Source and exact dependencies

This is a theorem for the common compact-variance stretched-Hermite-tail assumptions, rather than a separate claim for the already established tanh/logistic cases. It abstracts these exact companion proofs:

- [Logarithmic bulk spectral law](https://github.com/blakestone-x/math/tree/efcf50f3616c5709907c4f65315b2fdbbba4292b/Probability/PaquetteXiaoZhu-NonpolynomialRandomFeatures-SharpLogarithmicBulkSpectralLaw-20261231), MD SHA256 2c667f2f5427555bf17e9f95e1a45639b3ac80767a3545ce0666b5640982d155.
- Constant-order homogeneous bulk and population trace tail, MD f40bf6c254c788050eb95c0902f474953fc4a9bcbb145cab29207b1aca14f2c4.
- [Smooth tanh/logistic negative bulk result](https://github.com/blakestone-x/math/tree/b70df318c123f203963f4650688012a093958b36/Probability/PaquetteXiaoZhu-TanhLogisticRandomFeatures-BulkExponentFailure-20261231), MD 9c3fcf2431e3d79309a60d0d37b6fae7350dd4e31b46d7ff74362471fcf7bffd.
- Sharp smooth stretched-log bulk, MD 752a96f55b7e5ef7fb0a0d7b22c4108e4a684a923c717dd5ce1e9a447fa8b55a.
- Smooth exponent preservation above two, MD 7cba579f8339033cc8288845e8fdc11b5a46029cf614d323214c696418c6ef11.

Primary source: Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, [Power-Law Spectrum of the Random Feature Model](https://arxiv.org/abs/2603.14578v2), November 19, 2026, §2.1, Open Question 1, and Appendix H; [author's 2026 notes](https://elliotpaquette.github.io/summer-school-2026-notes/modules/01-power-law-covariance.html). Ethan Young, Guido Montúfar and Rishi Sonthalia, [One-Step Feature Learning in Two-Layer Networks: Polynomial Features](https://arxiv.org/abs/2612.15423v1), December 9, 2026 §4.3, explicitly distinguishes the one-gradient-step low-rank correction with shrinking variance from PXY's initialization bulk.

The phase criterion is governed by α γ outside equality; the upper-preservation case uses only an upper Hermite energy tail and a nonvanishing degree-one coefficient. Exact erf and sine applications are included. Classical Hermite coefficient and neural Gram antecedents (Boyd 1984, Wang–Zhu 2024, Panigrahi–Shetty–Goyal 2020) are credited. No origin claim for individual activation Hermite expansions, equality-case exponent, head spectrum, fixed finite input dimension or trained-network scaling is made.
