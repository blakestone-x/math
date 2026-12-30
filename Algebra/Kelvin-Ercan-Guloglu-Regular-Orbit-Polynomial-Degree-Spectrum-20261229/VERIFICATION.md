# Verification

Two independent internal analytic reviews reconstructed the theorem, including all empty-locus and small-field cases.

1. Averaging over the prime-to-p factor gives a common affine origin (also fixed by the unique order-p subgroup if it has fixed points). The semisimple abelian isotypic decomposition, refined by that subgroup's fixed space, yields a common coordinate-zero model for the nonempty prime-order fixed loci. This does not require a splitting field, and does not extend to arbitrary modular Sylow subgroups.
2. Coordinate-zero indicators and the common tensor basis of reduced polynomial functions give the degree filtration and inclusion–exclusion series. A second reconstruction checked the triangular leading monomials, minimum-degree basis, affine invariance, and the binary odd-order cyclic condition, including the unique irreducible degree-two type and rank-two polar form.

## Exact supplementary checks

Run `node checker.js` with Node.js. The retained author diagnostic was replayed on December 30, 2026, with the following output:

```
{ fixtures: 1962, degreeChecks: 9356, modular: 1020,
  emptyFixed: 688, allRegular: 378, lowDegree: 879 }
```

It computes the actual affine permutation cycles, regular points, finite-field evaluation ranks and projected degree-series dimensions. These are prime-field cyclic checks; the proof, not the program, establishes the full theorem. The calculation of the intersection codimension uses a logarithm followed by an exact integer-power size assertion; evaluation ranks are finite-field arithmetic.

Primary source [Ercan–Güloğlu, arXiv:2612.43996v1](https://arxiv.org/abs/2612.43996v1), Lemma 2.1: cyclic regular-orbit existence and odd-prime coprime quadratic classification are prior. Classical finite-field normal forms and arrangement counts are also prior. No Fitting-height theorem, external referee acceptance or proof-assistant certification is claimed.
PDF SHA-256: 0c585cab73fecfcfb1c97d9992b72ce1eb7cb748e94a5d83202a8b432900cd39
TeX SHA-256: 372f933ab1f7482073f699cbe837bf4bae6c0f02f4e421793d5430960a4ac6ae
