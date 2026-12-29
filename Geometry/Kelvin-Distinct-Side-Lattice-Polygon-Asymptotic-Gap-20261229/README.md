# Quantitative area gap for convex lattice polygons with distinct side lengths

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

Let A(n) be the minimum area of a strict convex lattice n-gon and B(n) the corresponding minimum when all side lengths are distinct. We prove, unconditionally,

```
liminf B(n)/A(n) ≥ 16/15 > 1.
```

Thus the distinct-side condition imposes a positive asymptotic area gap even without assuming the existence of the constrained limit. A finite lower bound in terms of the number of doubled unoriented edge directions is also given.

For every fixed 0<t≤1, an explicit all-sufficiently-large-n primitive-vector package construction gives limiting area coefficient

```
C(t) = [(1+2t³)² − (2√3/π−1)(1−2t³)²] / [27(1+t²)³].
```

Choosing t=3/7 gives limsup B(n)/n³≤C(3/7), where exact rational enclosures certify 0.0282904782947<C(3/7)<0.0282904783049. The lower bound uses Minkowski difference bodies, direction multiplicities and Rogers–Shephard; the upper uses closed primitive triplets, differently doubled opposites, equidistribution and the full Fourier area formula.

This makes quantitative progress on [MathOverflow 519868 (December 20)](https://mathoverflow.net/questions/519868), crediting the source's unimodular shear equivalence and Fedor Petrov's differently-scaled opposite idea. The exact classical constant is not known from its conjectural numerical estimate, so we do not assert an unconditional upper bound B/A<2, an optimal t, or convergence of B(n)/n³.

Independent exact checkers: [base construction](verify_base.py), [Fourier constant inequalities](verify_fourier_constant.py), [variable cutoff](verify_cutoff.py), [actual executed output](exact-output.txt). Two independent audits of original and full harmonic extension passed scoped checks. No external review or priority claim.
