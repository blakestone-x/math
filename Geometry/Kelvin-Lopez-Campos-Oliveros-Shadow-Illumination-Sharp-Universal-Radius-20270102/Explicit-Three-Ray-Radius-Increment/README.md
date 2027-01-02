# Explicit three-ray shadow-illumination radius increment

For every three-dimensional width-one convex body of squared circumradius R²≤5/16+10^−6, and every prescribed shadow direction, some equally spaced triple of horizontal rays illuminates the shadow. Hence its unrestricted illumination number is exactly three.

This quantitative supplement to the prescribed-plane sharp-threshold paper replaces an unquantified positive existence extension by a concrete, conservative increment. The previous sharp threshold 5/16 for **every orientation** is unchanged. The proof uses near-endpoint model contacts, four-cluster azimuth localization, and forbidden-phase measure ≤1.920128<2π/3. It does not assert an optimal existence radius or settle the general remaining source characterization.

Primary source: López-Campos–Oliveros, arXiv:2612.00866v1 §6 Question1. Zhang–Wu arXiv:2612.18165v2 already settles unrestricted four-direction whole-body illumination; Bezdek–Lángi–Naszódi–Papez arXiv:1110.4329v1 Theorem11.3/Cor11.4 supplies orthogonal whole-body illumination with one prescribed X-ray line. These are prior results, not our novelty.

- paper.tex: full quantitative proof.
- check.py: exact 27 rational estimate checks, no floating-point arithmetic.

Immutable prior companion: [published PDF](https://github.com/blakestone-x/math/blob/22ee3cff3a2c68f5f9e20742800a63f36f5228b7/Geometry/Kelvin-Lopez-Campos-Oliveros-Shadow-Illumination-Sharp-Universal-Radius-20270102/paper.pdf), exact main commit 22ee3cff3a2c68f5f9e20742800a63f36f5228b7.
