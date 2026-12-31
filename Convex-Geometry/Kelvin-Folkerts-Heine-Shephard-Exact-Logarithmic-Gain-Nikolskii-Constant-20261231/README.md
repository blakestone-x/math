# Exact logarithmic gain in the Folkerts Heine–Shephard example

Folkerts's [Theorem 4.1](https://arxiv.org/html/2612.47584v1) proves that a certain nonsemialgebraic boundary of the cone of cubic volume polynomials has gain of order `λ² log(1/λ)`, up to constants depending on the rectangle aspect ratio R>1. We identify the exact leading coefficient:

```
lim M(R,λ)/(λ² log(1/λ)) = (R/(R+1))² K/2
```

Here K is the classical sharp Paley–Wiener L²-to-L⁴ norm raised to the fourth power, for Fourier support [-1,1] under the 2π Fourier convention. Equivalently it is the supremum of the squared L² autoconvolution norm of nonnegative unit L² functions supported on that interval. We prove 4/3<K≤8/(3√3). The coefficient is exact as a variational constant. The final section gives a certified finite rational quartic approximation K_N with 0≤K−K_N≤3072/N², so the constant can be computed to arbitrary certified accuracy using real algebraic optimization. No closed-form evaluation or efficiency claim is made.

The main new mechanism transforms convex polygon corner slopes to a logarithmic convolution problem. To obtain the sharp upper constant even for oscillatory or discrete edge distributions, we use a local square-energy envelope, which only increases cross-correlations, followed by smoothing of the positive edge measures and an exact distributional derivative identity. A matching single-corner construction uses near-extremal bandlimited profiles and finite polygon approximation.

- [Manuscript PDF](paper.pdf) · [TeX](paper.tex)
- [Verification and scope](VERIFICATION.md)

This is a precise quantitative refinement of a source construction, not a first solution to the Heine–Shephard problem. The source planar/three-dimensional reduction and corner formulas, classical Paley–Wiener/Nikol'skii constants, Brascamp–Lieb–Luttinger rearrangement, and Beckner sharp Young inequality are credited. Two independent internal analytic reviews passed. No external peer review or formal proof verification is claimed.
